-- Happy: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "Happy", DURATION = 3.396}
M.NEEDS = {textures = {"sim:bolt_2x2", "sim:fire_cel_4x4", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:of_clang_2x2", "sim:ring_paint_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle"}, meshes = {"sim:of_gear_a", "sim:of_gear_b"}}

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
  I[1] = Instance.new("Part"); I[1].Name = "Beat0"
  I[1]:SetAttribute("SimPath", "Beat0")
  soft(I[1], "CFrame", CFrame.new(-0.156, 2.866, -1.094, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(0.32, 0.32, 0.32))
  soft(I[1], "Transparency", 1)
  soft(I[1], "Shape", Enum.PartType.Ball)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("Attachment"); I[2].Name = "A"
  I[2]:SetAttribute("SimPath", "Beat0.A")
  soft(I[2], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[2].Parent = I[1]
  I[3] = Instance.new("ParticleEmitter"); I[3].Name = "Flash"
  I[3]:SetAttribute("SimPath", "Beat0.A.Flash")
  soft(I[3], "Brightness", 4)
  soft(I[3], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[3], "Enabled", true)
  soft(I[3], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[3], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[3], "FlipbookStartRandom", true)
  soft(I[3], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[3], "LightEmission", 1)
  soft(I[3], "LightInfluence", 0)
  soft(I[3], "Rate", 0)
  soft(I[3], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(1, 0.9, 0)}))
  soft(I[3], "Speed", NumberRange.new(0, 0))
  I[3].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[3], "ZOffset", 6)
  I[3].Rate = 0
  I[3].Parent = I[2]
  I[4] = Instance.new("ParticleEmitter"); I[4].Name = "Burst"
  I[4]:SetAttribute("SimPath", "Beat0.A.Burst")
  soft(I[4], "Brightness", 8)
  soft(I[4], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[4], "Enabled", true)
  soft(I[4], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[4], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[4], "FlipbookBlendFrames", false)
  soft(I[4], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[4], "LightInfluence", 0)
  soft(I[4], "Rate", 0)
  soft(I[4], "Rotation", NumberRange.new(0, 360))
  soft(I[4], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  soft(I[4], "Speed", NumberRange.new(0, 0))
  I[4].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[4], "ZOffset", 3)
  I[4].Rate = 0
  I[4].Parent = I[2]
  I[5] = Instance.new("ParticleEmitter"); I[5].Name = "Dark"
  I[5]:SetAttribute("SimPath", "Beat0.A.Dark")
  soft(I[5], "Brightness", 3)
  soft(I[5], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[5], "Enabled", true)
  soft(I[5], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[5], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[5], "FlipbookBlendFrames", false)
  soft(I[5], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[5], "LightInfluence", 0)
  soft(I[5], "Rate", 0)
  soft(I[5], "Rotation", NumberRange.new(0, 360))
  soft(I[5], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  soft(I[5], "Speed", NumberRange.new(0, 0))
  I[5].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[5], "ZOffset", 0.5)
  I[5].Rate = 0
  I[5].Parent = I[2]
  I[6] = Instance.new("ParticleEmitter"); I[6].Name = "Bolt"
  I[6]:SetAttribute("SimPath", "Beat0.A.Bolt")
  soft(I[6], "Brightness", 6)
  soft(I[6], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[6], "Enabled", true)
  soft(I[6], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[6], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[6], "FlipbookStartRandom", true)
  soft(I[6], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[6], "LightEmission", 1)
  soft(I[6], "LightInfluence", 0)
  soft(I[6], "Rate", 0)
  soft(I[6], "Rotation", NumberRange.new(0, 360))
  soft(I[6], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7, 0.2), NumberSequenceKeypoint.new(1, 1.2, 0.3)}))
  soft(I[6], "Speed", NumberRange.new(0, 0))
  I[6].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[6], "ZOffset", 4)
  I[6].Rate = 0
  I[6].Parent = I[2]
  I[7] = Instance.new("ParticleEmitter"); I[7].Name = "Clang"
  I[7]:SetAttribute("SimPath", "Beat0.A.Clang")
  soft(I[7], "Brightness", 6)
  soft(I[7], "Enabled", true)
  soft(I[7], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[7], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[7], "FlipbookStartRandom", true)
  soft(I[7], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[7], "LightInfluence", 0)
  soft(I[7], "Rate", 0)
  soft(I[7], "Rotation", NumberRange.new(-25, 25))
  soft(I[7], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0), NumberSequenceKeypoint.new(0.25, 1.1, 0), NumberSequenceKeypoint.new(0.8, 0.95, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[7], "Speed", NumberRange.new(0, 0))
  I[7].Texture = tex(assets, "sim:of_clang_2x2")
  soft(I[7], "ZOffset", 5)
  I[7].Rate = 0
  I[7].Parent = I[2]
  I[8] = Instance.new("ParticleEmitter"); I[8].Name = "Needles"
  I[8]:SetAttribute("SimPath", "Beat0.Needles")
  soft(I[8], "Brightness", 4.5)
  soft(I[8], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[8], "Drag", 3.689)
  soft(I[8], "Enabled", true)
  soft(I[8], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[8], "LightEmission", 0.5)
  soft(I[8], "LightInfluence", 0)
  soft(I[8], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[8], "Rate", 0)
  soft(I[8], "Rotation", NumberRange.new(90, 90))
  soft(I[8], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[8], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.25, 0.09), NumberSequenceKeypoint.new(0.6, 0.17, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[8], "Speed", NumberRange.new(6.1974, 12.0997))
  soft(I[8], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[8].Texture = tex(assets, "sim:spark_needle")
  soft(I[8], "ZOffset", 2)
  I[8].Rate = 0
  I[8].Parent = I[1]
  I[9] = Instance.new("ParticleEmitter"); I[9].Name = "Fire"
  I[9]:SetAttribute("SimPath", "Beat0.Fire")
  soft(I[9], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[9], "Brightness", 7)
  soft(I[9], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[9], "Drag", 2.951)
  soft(I[9], "Enabled", true)
  soft(I[9], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[9], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[9], "FlipbookBlendFrames", false)
  soft(I[9], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[9], "LightInfluence", 0)
  soft(I[9], "Rate", 0)
  soft(I[9], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[9], "Rotation", NumberRange.new(0, 360))
  soft(I[9], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[9], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.16, 0), NumberSequenceKeypoint.new(0.3, 0.5, 0.14), NumberSequenceKeypoint.new(1, 0.12, 0)}))
  soft(I[9], "Speed", NumberRange.new(1.328, 3.5414))
  I[9].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[9], "ZOffset", 1.5)
  I[9].Rate = 0
  I[9].Parent = I[1]
  I[10] = Instance.new("ParticleEmitter"); I[10].Name = "Smoke"
  I[10]:SetAttribute("SimPath", "Beat0.Smoke")
  soft(I[10], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[10], "Brightness", 3)
  soft(I[10], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[10], "Drag", 2.213)
  soft(I[10], "Enabled", true)
  soft(I[10], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[10], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[10], "FlipbookBlendFrames", false)
  soft(I[10], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[10], "LightInfluence", 0.1)
  soft(I[10], "Rate", 0)
  soft(I[10], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[10], "Rotation", NumberRange.new(0, 360))
  soft(I[10], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[10], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2, 0), NumberSequenceKeypoint.new(1, 0.65, 0.15)}))
  soft(I[10], "Speed", NumberRange.new(0.8853, 2.2134))
  I[10].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[10], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[10], "ZOffset", -1)
  I[10].Rate = 0
  I[10].Parent = I[1]
  I[11] = Instance.new("Part"); I[11].Name = "Beat0Sky"
  I[11]:SetAttribute("SimPath", "Beat0Sky")
  soft(I[11], "CFrame", CFrame.new(-0.156, 2.866, -1.094, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[11], "Size", Vector3.new(1, 1, 1))
  soft(I[11], "Transparency", 1)
  I[11].Anchored = true; I[11].CanCollide = false; I[11].CanQuery = false; I[11].CanTouch = false; I[11].CastShadow = false
  I[11].Parent = folder
  I[12] = Instance.new("Attachment"); I[12].Name = "A"
  I[12]:SetAttribute("SimPath", "Beat0Sky.A")
  soft(I[12], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[12].Parent = I[11]
  I[13] = Instance.new("ParticleEmitter"); I[13].Name = "Up"
  I[13]:SetAttribute("SimPath", "Beat0Sky.A.Up")
  soft(I[13], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[13], "Brightness", 4)
  soft(I[13], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[13], "Drag", 1.623)
  soft(I[13], "Enabled", true)
  soft(I[13], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[13], "LightEmission", 1)
  soft(I[13], "LightInfluence", 0)
  soft(I[13], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[13], "Rate", 0)
  soft(I[13], "Rotation", NumberRange.new(90, 90))
  soft(I[13], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.24, 0.4), NumberSequenceKeypoint.new(0.4, 0.15, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[13], "Speed", NumberRange.new(5.017, 10.9193))
  soft(I[13], "SpreadAngle", Vector2.new(40, 40))
  soft(I[13], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[13].Texture = tex(assets, "sim:spark_needle")
  soft(I[13], "ZOffset", 1)
  I[13].Rate = 0
  I[13].Parent = I[12]
  I[14] = Instance.new("ParticleEmitter"); I[14].Name = "Drops"
  I[14]:SetAttribute("SimPath", "Beat0Sky.A.Drops")
  soft(I[14], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[14], "Brightness", 9)
  soft(I[14], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[14], "Drag", 0.738)
  soft(I[14], "Enabled", true)
  soft(I[14], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[14], "LightEmission", 1)
  soft(I[14], "LightInfluence", 0)
  soft(I[14], "Rate", 0)
  soft(I[14], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[14], "Speed", NumberRange.new(2.3609, 6.7876))
  soft(I[14], "SpreadAngle", Vector2.new(65, 65))
  I[14].Texture = tex(assets, "sim:glow_soft")
  I[14].Rate = 0
  I[14].Parent = I[12]
  I[15] = Instance.new("Part"); I[15].Name = "Ring0"
  I[15]:SetAttribute("SimPath", "Ring0")
  soft(I[15], "CFrame", CFrame.new(0, 2.7, -1.1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[15], "Size", Vector3.new(1, 1, 1))
  soft(I[15], "Transparency", 1)
  I[15].Anchored = true; I[15].CanCollide = false; I[15].CanQuery = false; I[15].CanTouch = false; I[15].CastShadow = false
  I[15].Parent = folder
  I[16] = Instance.new("Attachment"); I[16].Name = "A"
  I[16]:SetAttribute("SimPath", "Ring0.A")
  soft(I[16], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[16].Parent = I[15]
  I[17] = Instance.new("ParticleEmitter"); I[17].Name = "Ring0"
  I[17]:SetAttribute("SimPath", "Ring0.A.Ring0")
  soft(I[17], "Brightness", 5)
  soft(I[17], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[17], "EmissionDirection", Enum.NormalId.Front)
  soft(I[17], "Enabled", true)
  soft(I[17], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[17], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[17], "FlipbookBlendFrames", false)
  soft(I[17], "Lifetime", NumberRange.new(0.6, 0.6))
  soft(I[17], "LightEmission", 0.2)
  soft(I[17], "LightInfluence", 0)
  soft(I[17], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[17], "Rate", 0)
  soft(I[17], "Rotation", NumberRange.new(0, 360))
  soft(I[17], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.65, 0), NumberSequenceKeypoint.new(0.5, 2.7625, 0), NumberSequenceKeypoint.new(1, 3.25, 0)}))
  soft(I[17], "Speed", NumberRange.new(0.0074, 0.0074))
  I[17].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[17], "ZOffset", 0.5)
  I[17].Rate = 0
  I[17].Parent = I[16]
  I[18] = Instance.new("ParticleEmitter"); I[18].Name = "Ring1"
  I[18]:SetAttribute("SimPath", "Ring0.A.Ring1")
  soft(I[18], "Brightness", 2.5)
  soft(I[18], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.8, 0.72))}))
  soft(I[18], "EmissionDirection", Enum.NormalId.Front)
  soft(I[18], "Enabled", true)
  soft(I[18], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[18], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[18], "FlipbookBlendFrames", false)
  soft(I[18], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[18], "LightEmission", 0.2)
  soft(I[18], "LightInfluence", 0)
  soft(I[18], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[18], "Rate", 0)
  soft(I[18], "Rotation", NumberRange.new(0, 360))
  soft(I[18], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0), NumberSequenceKeypoint.new(0.5, 3.825, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[18], "Speed", NumberRange.new(0.0074, 0.0074))
  I[18].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[18], "ZOffset", 0.5)
  I[18].Rate = 0
  I[18].Parent = I[16]
  I[19] = Instance.new("ParticleEmitter"); I[19].Name = "Ring2"
  I[19]:SetAttribute("SimPath", "Ring0.A.Ring2")
  soft(I[19], "Brightness", 5)
  soft(I[19], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[19], "EmissionDirection", Enum.NormalId.Front)
  soft(I[19], "Enabled", true)
  soft(I[19], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[19], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[19], "FlipbookBlendFrames", false)
  soft(I[19], "Lifetime", NumberRange.new(0.75, 0.75))
  soft(I[19], "LightEmission", 0.2)
  soft(I[19], "LightInfluence", 0)
  soft(I[19], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[19], "Rate", 0)
  soft(I[19], "Rotation", NumberRange.new(0, 360))
  soft(I[19], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.15, 0), NumberSequenceKeypoint.new(0.5, 4.8875, 0), NumberSequenceKeypoint.new(1, 5.75, 0)}))
  soft(I[19], "Speed", NumberRange.new(0.0074, 0.0074))
  I[19].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[19], "ZOffset", 0.5)
  I[19].Rate = 0
  I[19].Parent = I[16]
  I[20] = Instance.new("Part"); I[20].Name = "Floor0"
  I[20]:SetAttribute("SimPath", "Floor0")
  soft(I[20], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[20], "Size", Vector3.new(1.2, 0.1, 1.2))
  soft(I[20], "Transparency", 1)
  I[20].Anchored = true; I[20].CanCollide = false; I[20].CanQuery = false; I[20].CanTouch = false; I[20].CastShadow = false
  I[20].Parent = folder
  I[21] = Instance.new("Attachment"); I[21].Name = "A"
  I[21]:SetAttribute("SimPath", "Floor0.A")
  soft(I[21], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[21].Parent = I[20]
  I[22] = Instance.new("ParticleEmitter"); I[22].Name = "Ring0"
  I[22]:SetAttribute("SimPath", "Floor0.A.Ring0")
  soft(I[22], "Brightness", 5)
  soft(I[22], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[22], "Enabled", true)
  soft(I[22], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[22], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[22], "FlipbookBlendFrames", false)
  soft(I[22], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[22], "LightEmission", 0.2)
  soft(I[22], "LightInfluence", 0)
  soft(I[22], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[22], "Rate", 0)
  soft(I[22], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 5, 0)}))
  soft(I[22], "Speed", NumberRange.new(0.0074, 0.0074))
  I[22].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[22], "ZOffset", 0.3)
  I[22].Rate = 0
  I[22].Parent = I[21]
  I[23] = Instance.new("ParticleEmitter"); I[23].Name = "Race"
  I[23]:SetAttribute("SimPath", "Floor0.Race")
  soft(I[23], "Brightness", 4)
  soft(I[23], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[23], "Drag", 3.689)
  soft(I[23], "Enabled", true)
  soft(I[23], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[23], "LightEmission", 0.6)
  soft(I[23], "LightInfluence", 0)
  soft(I[23], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[23], "Rate", 0)
  soft(I[23], "Rotation", NumberRange.new(90, 90))
  soft(I[23], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[23], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[23], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.64, 0.24), NumberSequenceKeypoint.new(0.5, 0.48, 0.16), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[23], "Speed", NumberRange.new(8.8535, 19.4776))
  soft(I[23], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[23].Texture = tex(assets, "sim:spark_needle")
  I[23].Rate = 0
  I[23].Parent = I[20]
  I[24] = Instance.new("Part"); I[24].Name = "Floor0Dust"
  I[24]:SetAttribute("SimPath", "Floor0Dust")
  soft(I[24], "CFrame", CFrame.new(0, 1.9, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[24], "Size", Vector3.new(1.6, 0.5, 1.6))
  soft(I[24], "Transparency", 1)
  I[24].Anchored = true; I[24].CanCollide = false; I[24].CanQuery = false; I[24].CanTouch = false; I[24].CastShadow = false
  I[24].Parent = folder
  I[25] = Instance.new("ParticleEmitter"); I[25].Name = "Puffs"
  I[25]:SetAttribute("SimPath", "Floor0Dust.Puffs")
  soft(I[25], "Brightness", 4)
  soft(I[25], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[25], "Drag", 2.213)
  soft(I[25], "Enabled", true)
  soft(I[25], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[25], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[25], "FlipbookBlendFrames", false)
  soft(I[25], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[25], "LightInfluence", 0.2)
  soft(I[25], "Rate", 0)
  soft(I[25], "Rotation", NumberRange.new(0, 360))
  soft(I[25], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[25], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[25], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.28, 0.08), NumberSequenceKeypoint.new(1, 0.76, 0.16)}))
  soft(I[25], "Speed", NumberRange.new(4.1316, 8.2632))
  I[25].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[25], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[25].Rate = 0
  I[25].Parent = I[24]
  I[26] = meshPart(assets, "sim:of_gear_a"); I[26].Name = "Jump0_0"
  I[26]:SetAttribute("SimPath", "Jump0_0")
  soft(I[26], "CFrame", CFrame.new(-0.156, 2.866, -1.094, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[26], "Size", Vector3.new(0.8384, 0.1386, 0.8297))
  soft(I[26], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[26], "Material", Enum.Material.SmoothPlastic)
  soft(I[26], "Transparency", 1)
  pcall(function() I[26].DoubleSided = true end)
  I[26].Anchored = true; I[26].CanCollide = false; I[26].CanQuery = false; I[26].CanTouch = false; I[26].CastShadow = false
  I[26].Parent = folder
  I[27] = Instance.new("ParticleEmitter"); I[27].Name = "Tail"
  I[27]:SetAttribute("SimPath", "Jump0_0.Tail")
  soft(I[27], "Brightness", 3)
  soft(I[27], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[27], "Enabled", true)
  soft(I[27], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[27], "LightEmission", 1)
  soft(I[27], "LightInfluence", 0)
  soft(I[27], "Rate", 0)
  soft(I[27], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.168, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[27], "Speed", NumberRange.new(0, 0))
  I[27].Texture = tex(assets, "sim:glow_soft")
  I[27].Rate = 0
  I[27].Parent = I[26]
  I[28] = meshPart(assets, "sim:of_gear_a"); I[28].Name = "Jump0_0Glow"
  I[28]:SetAttribute("SimPath", "Jump0_0Glow")
  soft(I[28], "CFrame", CFrame.new(-0.156, 2.866, -1.094, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[28], "Size", Vector3.new(0.8803, 0.1455, 0.8712))
  soft(I[28], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[28], "Material", Enum.Material.Neon)
  soft(I[28], "Transparency", 1)
  pcall(function() I[28].DoubleSided = true end)
  I[28].Anchored = true; I[28].CanCollide = false; I[28].CanQuery = false; I[28].CanTouch = false; I[28].CastShadow = false
  I[28].Parent = folder
  I[29] = meshPart(assets, "sim:of_gear_b"); I[29].Name = "Jump0_1"
  I[29]:SetAttribute("SimPath", "Jump0_1")
  soft(I[29], "CFrame", CFrame.new(-0.156, 2.866, -1.094, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[29], "Size", Vector3.new(0.8384, 0.126, 0.8384))
  soft(I[29], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[29], "Material", Enum.Material.SmoothPlastic)
  soft(I[29], "Transparency", 1)
  pcall(function() I[29].DoubleSided = true end)
  I[29].Anchored = true; I[29].CanCollide = false; I[29].CanQuery = false; I[29].CanTouch = false; I[29].CastShadow = false
  I[29].Parent = folder
  I[30] = Instance.new("ParticleEmitter"); I[30].Name = "Tail"
  I[30]:SetAttribute("SimPath", "Jump0_1.Tail")
  soft(I[30], "Brightness", 3)
  soft(I[30], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[30], "Enabled", true)
  soft(I[30], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[30], "LightEmission", 1)
  soft(I[30], "LightInfluence", 0)
  soft(I[30], "Rate", 0)
  soft(I[30], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.168, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[30], "Speed", NumberRange.new(0, 0))
  I[30].Texture = tex(assets, "sim:glow_soft")
  I[30].Rate = 0
  I[30].Parent = I[29]
  I[31] = meshPart(assets, "sim:of_gear_b"); I[31].Name = "Jump0_1Glow"
  I[31]:SetAttribute("SimPath", "Jump0_1Glow")
  soft(I[31], "CFrame", CFrame.new(-0.156, 2.866, -1.094, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[31], "Size", Vector3.new(0.8803, 0.1323, 0.8803))
  soft(I[31], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[31], "Material", Enum.Material.Neon)
  soft(I[31], "Transparency", 1)
  pcall(function() I[31].DoubleSided = true end)
  I[31].Anchored = true; I[31].CanCollide = false; I[31].CanQuery = false; I[31].CanTouch = false; I[31].CastShadow = false
  I[31].Parent = folder
  I[32] = Instance.new("Part"); I[32].Name = "Lamp0"
  I[32]:SetAttribute("SimPath", "Lamp0")
  soft(I[32], "CFrame", CFrame.new(0, 3, -1.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[32], "Size", Vector3.new(1, 1, 1))
  soft(I[32], "Transparency", 1)
  I[32].Anchored = true; I[32].CanCollide = false; I[32].CanQuery = false; I[32].CanTouch = false; I[32].CastShadow = false
  I[32].Parent = folder
  I[33] = Instance.new("PointLight"); I[33].Name = "L"
  I[33]:SetAttribute("SimPath", "Lamp0.L")
  soft(I[33], "Brightness", 0)
  soft(I[33], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[33], "Enabled", true)
  soft(I[33], "Range", 12)
  I[33].Parent = I[32]
  I[34] = Instance.new("Part"); I[34].Name = "Beat1"
  I[34]:SetAttribute("SimPath", "Beat1")
  soft(I[34], "CFrame", CFrame.new(-0.156, 2.866, -1.094, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[34], "Size", Vector3.new(0.32, 0.32, 0.32))
  soft(I[34], "Transparency", 1)
  soft(I[34], "Shape", Enum.PartType.Ball)
  I[34].Anchored = true; I[34].CanCollide = false; I[34].CanQuery = false; I[34].CanTouch = false; I[34].CastShadow = false
  I[34].Parent = folder
  I[35] = Instance.new("Attachment"); I[35].Name = "A"
  I[35]:SetAttribute("SimPath", "Beat1.A")
  soft(I[35], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[35].Parent = I[34]
  I[36] = Instance.new("ParticleEmitter"); I[36].Name = "Flash"
  I[36]:SetAttribute("SimPath", "Beat1.A.Flash")
  soft(I[36], "Brightness", 4)
  soft(I[36], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[36], "Enabled", true)
  soft(I[36], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[36], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[36], "FlipbookStartRandom", true)
  soft(I[36], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[36], "LightEmission", 1)
  soft(I[36], "LightInfluence", 0)
  soft(I[36], "Rate", 0)
  soft(I[36], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(1, 0.9, 0)}))
  soft(I[36], "Speed", NumberRange.new(0, 0))
  I[36].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[36], "ZOffset", 6)
  I[36].Rate = 0
  I[36].Parent = I[35]
  I[37] = Instance.new("ParticleEmitter"); I[37].Name = "Burst"
  I[37]:SetAttribute("SimPath", "Beat1.A.Burst")
  soft(I[37], "Brightness", 8)
  soft(I[37], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[37], "Enabled", true)
  soft(I[37], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[37], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[37], "FlipbookBlendFrames", false)
  soft(I[37], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[37], "LightInfluence", 0)
  soft(I[37], "Rate", 0)
  soft(I[37], "Rotation", NumberRange.new(0, 360))
  soft(I[37], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  soft(I[37], "Speed", NumberRange.new(0, 0))
  I[37].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[37], "ZOffset", 3)
  I[37].Rate = 0
  I[37].Parent = I[35]
  I[38] = Instance.new("ParticleEmitter"); I[38].Name = "Dark"
  I[38]:SetAttribute("SimPath", "Beat1.A.Dark")
  soft(I[38], "Brightness", 3)
  soft(I[38], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[38], "Enabled", true)
  soft(I[38], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[38], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[38], "FlipbookBlendFrames", false)
  soft(I[38], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[38], "LightInfluence", 0)
  soft(I[38], "Rate", 0)
  soft(I[38], "Rotation", NumberRange.new(0, 360))
  soft(I[38], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  soft(I[38], "Speed", NumberRange.new(0, 0))
  I[38].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[38], "ZOffset", 0.5)
  I[38].Rate = 0
  I[38].Parent = I[35]
  I[39] = Instance.new("ParticleEmitter"); I[39].Name = "Bolt"
  I[39]:SetAttribute("SimPath", "Beat1.A.Bolt")
  soft(I[39], "Brightness", 6)
  soft(I[39], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[39], "Enabled", true)
  soft(I[39], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[39], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[39], "FlipbookStartRandom", true)
  soft(I[39], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[39], "LightEmission", 1)
  soft(I[39], "LightInfluence", 0)
  soft(I[39], "Rate", 0)
  soft(I[39], "Rotation", NumberRange.new(0, 360))
  soft(I[39], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7, 0.2), NumberSequenceKeypoint.new(1, 1.2, 0.3)}))
  soft(I[39], "Speed", NumberRange.new(0, 0))
  I[39].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[39], "ZOffset", 4)
  I[39].Rate = 0
  I[39].Parent = I[35]
  I[40] = Instance.new("ParticleEmitter"); I[40].Name = "Clang"
  I[40]:SetAttribute("SimPath", "Beat1.A.Clang")
  soft(I[40], "Brightness", 6)
  soft(I[40], "Enabled", true)
  soft(I[40], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[40], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[40], "FlipbookStartRandom", true)
  soft(I[40], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[40], "LightInfluence", 0)
  soft(I[40], "Rate", 0)
  soft(I[40], "Rotation", NumberRange.new(-25, 25))
  soft(I[40], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0), NumberSequenceKeypoint.new(0.25, 1.1, 0), NumberSequenceKeypoint.new(0.8, 0.95, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[40], "Speed", NumberRange.new(0, 0))
  I[40].Texture = tex(assets, "sim:of_clang_2x2")
  soft(I[40], "ZOffset", 5)
  I[40].Rate = 0
  I[40].Parent = I[35]
  I[41] = Instance.new("ParticleEmitter"); I[41].Name = "Needles"
  I[41]:SetAttribute("SimPath", "Beat1.Needles")
  soft(I[41], "Brightness", 4.5)
  soft(I[41], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[41], "Drag", 3.689)
  soft(I[41], "Enabled", true)
  soft(I[41], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[41], "LightEmission", 0.5)
  soft(I[41], "LightInfluence", 0)
  soft(I[41], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[41], "Rate", 0)
  soft(I[41], "Rotation", NumberRange.new(90, 90))
  soft(I[41], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[41], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.25, 0.09), NumberSequenceKeypoint.new(0.6, 0.17, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[41], "Speed", NumberRange.new(6.1974, 12.0997))
  soft(I[41], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[41].Texture = tex(assets, "sim:spark_needle")
  soft(I[41], "ZOffset", 2)
  I[41].Rate = 0
  I[41].Parent = I[34]
  I[42] = Instance.new("ParticleEmitter"); I[42].Name = "Fire"
  I[42]:SetAttribute("SimPath", "Beat1.Fire")
  soft(I[42], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[42], "Brightness", 7)
  soft(I[42], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[42], "Drag", 2.951)
  soft(I[42], "Enabled", true)
  soft(I[42], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[42], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[42], "FlipbookBlendFrames", false)
  soft(I[42], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[42], "LightInfluence", 0)
  soft(I[42], "Rate", 0)
  soft(I[42], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[42], "Rotation", NumberRange.new(0, 360))
  soft(I[42], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[42], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.16, 0), NumberSequenceKeypoint.new(0.3, 0.5, 0.14), NumberSequenceKeypoint.new(1, 0.12, 0)}))
  soft(I[42], "Speed", NumberRange.new(1.328, 3.5414))
  I[42].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[42], "ZOffset", 1.5)
  I[42].Rate = 0
  I[42].Parent = I[34]
  I[43] = Instance.new("ParticleEmitter"); I[43].Name = "Smoke"
  I[43]:SetAttribute("SimPath", "Beat1.Smoke")
  soft(I[43], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[43], "Brightness", 3)
  soft(I[43], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[43], "Drag", 2.213)
  soft(I[43], "Enabled", true)
  soft(I[43], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[43], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[43], "FlipbookBlendFrames", false)
  soft(I[43], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[43], "LightInfluence", 0.1)
  soft(I[43], "Rate", 0)
  soft(I[43], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[43], "Rotation", NumberRange.new(0, 360))
  soft(I[43], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[43], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2, 0), NumberSequenceKeypoint.new(1, 0.65, 0.15)}))
  soft(I[43], "Speed", NumberRange.new(0.8853, 2.2134))
  I[43].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[43], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[43], "ZOffset", -1)
  I[43].Rate = 0
  I[43].Parent = I[34]
  I[44] = Instance.new("Part"); I[44].Name = "Beat1Sky"
  I[44]:SetAttribute("SimPath", "Beat1Sky")
  soft(I[44], "CFrame", CFrame.new(-0.156, 2.866, -1.094, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[44], "Size", Vector3.new(1, 1, 1))
  soft(I[44], "Transparency", 1)
  I[44].Anchored = true; I[44].CanCollide = false; I[44].CanQuery = false; I[44].CanTouch = false; I[44].CastShadow = false
  I[44].Parent = folder
  I[45] = Instance.new("Attachment"); I[45].Name = "A"
  I[45]:SetAttribute("SimPath", "Beat1Sky.A")
  soft(I[45], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[45].Parent = I[44]
  I[46] = Instance.new("ParticleEmitter"); I[46].Name = "Up"
  I[46]:SetAttribute("SimPath", "Beat1Sky.A.Up")
  soft(I[46], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[46], "Brightness", 4)
  soft(I[46], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[46], "Drag", 1.623)
  soft(I[46], "Enabled", true)
  soft(I[46], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[46], "LightEmission", 1)
  soft(I[46], "LightInfluence", 0)
  soft(I[46], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[46], "Rate", 0)
  soft(I[46], "Rotation", NumberRange.new(90, 90))
  soft(I[46], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.24, 0.4), NumberSequenceKeypoint.new(0.4, 0.15, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[46], "Speed", NumberRange.new(5.017, 10.9193))
  soft(I[46], "SpreadAngle", Vector2.new(40, 40))
  soft(I[46], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[46].Texture = tex(assets, "sim:spark_needle")
  soft(I[46], "ZOffset", 1)
  I[46].Rate = 0
  I[46].Parent = I[45]
  I[47] = Instance.new("ParticleEmitter"); I[47].Name = "Drops"
  I[47]:SetAttribute("SimPath", "Beat1Sky.A.Drops")
  soft(I[47], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[47], "Brightness", 9)
  soft(I[47], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[47], "Drag", 0.738)
  soft(I[47], "Enabled", true)
  soft(I[47], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[47], "LightEmission", 1)
  soft(I[47], "LightInfluence", 0)
  soft(I[47], "Rate", 0)
  soft(I[47], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[47], "Speed", NumberRange.new(2.3609, 6.7876))
  soft(I[47], "SpreadAngle", Vector2.new(65, 65))
  I[47].Texture = tex(assets, "sim:glow_soft")
  I[47].Rate = 0
  I[47].Parent = I[45]
  I[48] = Instance.new("Part"); I[48].Name = "Ring1"
  I[48]:SetAttribute("SimPath", "Ring1")
  soft(I[48], "CFrame", CFrame.new(0, 2.7, -1.1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[48], "Size", Vector3.new(1, 1, 1))
  soft(I[48], "Transparency", 1)
  I[48].Anchored = true; I[48].CanCollide = false; I[48].CanQuery = false; I[48].CanTouch = false; I[48].CastShadow = false
  I[48].Parent = folder
  I[49] = Instance.new("Attachment"); I[49].Name = "A"
  I[49]:SetAttribute("SimPath", "Ring1.A")
  soft(I[49], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[49].Parent = I[48]
  I[50] = Instance.new("ParticleEmitter"); I[50].Name = "Ring0"
  I[50]:SetAttribute("SimPath", "Ring1.A.Ring0")
  soft(I[50], "Brightness", 2.5)
  soft(I[50], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.8, 0.72))}))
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
  soft(I[50], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.65, 0), NumberSequenceKeypoint.new(0.5, 2.7625, 0), NumberSequenceKeypoint.new(1, 3.25, 0)}))
  soft(I[50], "Speed", NumberRange.new(0.0074, 0.0074))
  I[50].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[50], "ZOffset", 0.5)
  I[50].Rate = 0
  I[50].Parent = I[49]
  I[51] = Instance.new("ParticleEmitter"); I[51].Name = "Ring1"
  I[51]:SetAttribute("SimPath", "Ring1.A.Ring1")
  soft(I[51], "Brightness", 5)
  soft(I[51], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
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
  soft(I[51], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0), NumberSequenceKeypoint.new(0.5, 3.825, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[51], "Speed", NumberRange.new(0.0074, 0.0074))
  I[51].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[51], "ZOffset", 0.5)
  I[51].Rate = 0
  I[51].Parent = I[49]
  I[52] = Instance.new("ParticleEmitter"); I[52].Name = "Ring2"
  I[52]:SetAttribute("SimPath", "Ring1.A.Ring2")
  soft(I[52], "Brightness", 2.5)
  soft(I[52], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[52], "EmissionDirection", Enum.NormalId.Front)
  soft(I[52], "Enabled", true)
  soft(I[52], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[52], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[52], "FlipbookBlendFrames", false)
  soft(I[52], "Lifetime", NumberRange.new(0.75, 0.75))
  soft(I[52], "LightEmission", 0.2)
  soft(I[52], "LightInfluence", 0)
  soft(I[52], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[52], "Rate", 0)
  soft(I[52], "Rotation", NumberRange.new(0, 360))
  soft(I[52], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.15, 0), NumberSequenceKeypoint.new(0.5, 4.8875, 0), NumberSequenceKeypoint.new(1, 5.75, 0)}))
  soft(I[52], "Speed", NumberRange.new(0.0074, 0.0074))
  I[52].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[52], "ZOffset", 0.5)
  I[52].Rate = 0
  I[52].Parent = I[49]
  I[53] = Instance.new("Part"); I[53].Name = "Floor1"
  I[53]:SetAttribute("SimPath", "Floor1")
  soft(I[53], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[53], "Size", Vector3.new(1.2, 0.1, 1.2))
  soft(I[53], "Transparency", 1)
  I[53].Anchored = true; I[53].CanCollide = false; I[53].CanQuery = false; I[53].CanTouch = false; I[53].CastShadow = false
  I[53].Parent = folder
  I[54] = Instance.new("Attachment"); I[54].Name = "A"
  I[54]:SetAttribute("SimPath", "Floor1.A")
  soft(I[54], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[54].Parent = I[53]
  I[55] = Instance.new("ParticleEmitter"); I[55].Name = "Ring0"
  I[55]:SetAttribute("SimPath", "Floor1.A.Ring0")
  soft(I[55], "Brightness", 5)
  soft(I[55], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[55], "Enabled", true)
  soft(I[55], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[55], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[55], "FlipbookBlendFrames", false)
  soft(I[55], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[55], "LightEmission", 0.2)
  soft(I[55], "LightInfluence", 0)
  soft(I[55], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[55], "Rate", 0)
  soft(I[55], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 5, 0)}))
  soft(I[55], "Speed", NumberRange.new(0.0074, 0.0074))
  I[55].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[55], "ZOffset", 0.3)
  I[55].Rate = 0
  I[55].Parent = I[54]
  I[56] = Instance.new("ParticleEmitter"); I[56].Name = "Race"
  I[56]:SetAttribute("SimPath", "Floor1.Race")
  soft(I[56], "Brightness", 4)
  soft(I[56], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[56], "Drag", 3.689)
  soft(I[56], "Enabled", true)
  soft(I[56], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[56], "LightEmission", 0.6)
  soft(I[56], "LightInfluence", 0)
  soft(I[56], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[56], "Rate", 0)
  soft(I[56], "Rotation", NumberRange.new(90, 90))
  soft(I[56], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[56], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[56], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.64, 0.24), NumberSequenceKeypoint.new(0.5, 0.48, 0.16), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[56], "Speed", NumberRange.new(8.8535, 19.4776))
  soft(I[56], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[56].Texture = tex(assets, "sim:spark_needle")
  I[56].Rate = 0
  I[56].Parent = I[53]
  I[57] = Instance.new("Part"); I[57].Name = "Floor1Dust"
  I[57]:SetAttribute("SimPath", "Floor1Dust")
  soft(I[57], "CFrame", CFrame.new(0, 1.9, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[57], "Size", Vector3.new(1.6, 0.5, 1.6))
  soft(I[57], "Transparency", 1)
  I[57].Anchored = true; I[57].CanCollide = false; I[57].CanQuery = false; I[57].CanTouch = false; I[57].CastShadow = false
  I[57].Parent = folder
  I[58] = Instance.new("ParticleEmitter"); I[58].Name = "Puffs"
  I[58]:SetAttribute("SimPath", "Floor1Dust.Puffs")
  soft(I[58], "Brightness", 4)
  soft(I[58], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[58], "Drag", 2.213)
  soft(I[58], "Enabled", true)
  soft(I[58], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[58], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[58], "FlipbookBlendFrames", false)
  soft(I[58], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[58], "LightInfluence", 0.2)
  soft(I[58], "Rate", 0)
  soft(I[58], "Rotation", NumberRange.new(0, 360))
  soft(I[58], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[58], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[58], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.28, 0.08), NumberSequenceKeypoint.new(1, 0.76, 0.16)}))
  soft(I[58], "Speed", NumberRange.new(4.1316, 8.2632))
  I[58].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[58], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[58].Rate = 0
  I[58].Parent = I[57]
  I[59] = meshPart(assets, "sim:of_gear_a"); I[59].Name = "Jump1_0"
  I[59]:SetAttribute("SimPath", "Jump1_0")
  soft(I[59], "CFrame", CFrame.new(-0.156, 2.866, -1.094, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[59], "Size", Vector3.new(0.8384, 0.1386, 0.8297))
  soft(I[59], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[59], "Material", Enum.Material.SmoothPlastic)
  soft(I[59], "Transparency", 1)
  pcall(function() I[59].DoubleSided = true end)
  I[59].Anchored = true; I[59].CanCollide = false; I[59].CanQuery = false; I[59].CanTouch = false; I[59].CastShadow = false
  I[59].Parent = folder
  I[60] = Instance.new("ParticleEmitter"); I[60].Name = "Tail"
  I[60]:SetAttribute("SimPath", "Jump1_0.Tail")
  soft(I[60], "Brightness", 3)
  soft(I[60], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[60], "Enabled", true)
  soft(I[60], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[60], "LightEmission", 1)
  soft(I[60], "LightInfluence", 0)
  soft(I[60], "Rate", 0)
  soft(I[60], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.168, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[60], "Speed", NumberRange.new(0, 0))
  I[60].Texture = tex(assets, "sim:glow_soft")
  I[60].Rate = 0
  I[60].Parent = I[59]
  I[61] = meshPart(assets, "sim:of_gear_a"); I[61].Name = "Jump1_0Glow"
  I[61]:SetAttribute("SimPath", "Jump1_0Glow")
  soft(I[61], "CFrame", CFrame.new(-0.156, 2.866, -1.094, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[61], "Size", Vector3.new(0.8803, 0.1455, 0.8712))
  soft(I[61], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[61], "Material", Enum.Material.Neon)
  soft(I[61], "Transparency", 1)
  pcall(function() I[61].DoubleSided = true end)
  I[61].Anchored = true; I[61].CanCollide = false; I[61].CanQuery = false; I[61].CanTouch = false; I[61].CastShadow = false
  I[61].Parent = folder
  I[62] = meshPart(assets, "sim:of_gear_b"); I[62].Name = "Jump1_1"
  I[62]:SetAttribute("SimPath", "Jump1_1")
  soft(I[62], "CFrame", CFrame.new(-0.156, 2.866, -1.094, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[62], "Size", Vector3.new(0.8384, 0.126, 0.8384))
  soft(I[62], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[62], "Material", Enum.Material.SmoothPlastic)
  soft(I[62], "Transparency", 1)
  pcall(function() I[62].DoubleSided = true end)
  I[62].Anchored = true; I[62].CanCollide = false; I[62].CanQuery = false; I[62].CanTouch = false; I[62].CastShadow = false
  I[62].Parent = folder
  I[63] = Instance.new("ParticleEmitter"); I[63].Name = "Tail"
  I[63]:SetAttribute("SimPath", "Jump1_1.Tail")
  soft(I[63], "Brightness", 3)
  soft(I[63], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[63], "Enabled", true)
  soft(I[63], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[63], "LightEmission", 1)
  soft(I[63], "LightInfluence", 0)
  soft(I[63], "Rate", 0)
  soft(I[63], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.168, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[63], "Speed", NumberRange.new(0, 0))
  I[63].Texture = tex(assets, "sim:glow_soft")
  I[63].Rate = 0
  I[63].Parent = I[62]
  I[64] = meshPart(assets, "sim:of_gear_b"); I[64].Name = "Jump1_1Glow"
  I[64]:SetAttribute("SimPath", "Jump1_1Glow")
  soft(I[64], "CFrame", CFrame.new(-0.156, 2.866, -1.094, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[64], "Size", Vector3.new(0.8803, 0.1323, 0.8803))
  soft(I[64], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[64], "Material", Enum.Material.Neon)
  soft(I[64], "Transparency", 1)
  pcall(function() I[64].DoubleSided = true end)
  I[64].Anchored = true; I[64].CanCollide = false; I[64].CanQuery = false; I[64].CanTouch = false; I[64].CastShadow = false
  I[64].Parent = folder
  I[65] = Instance.new("Part"); I[65].Name = "Lamp1"
  I[65]:SetAttribute("SimPath", "Lamp1")
  soft(I[65], "CFrame", CFrame.new(0, 3, -1.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[65], "Size", Vector3.new(1, 1, 1))
  soft(I[65], "Transparency", 1)
  I[65].Anchored = true; I[65].CanCollide = false; I[65].CanQuery = false; I[65].CanTouch = false; I[65].CastShadow = false
  I[65].Parent = folder
  I[66] = Instance.new("PointLight"); I[66].Name = "L"
  I[66]:SetAttribute("SimPath", "Lamp1.L")
  soft(I[66], "Brightness", 0)
  soft(I[66], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[66], "Enabled", true)
  soft(I[66], "Range", 12)
  I[66].Parent = I[65]
  I[67] = Instance.new("Part"); I[67].Name = "Beat2"
  I[67]:SetAttribute("SimPath", "Beat2")
  soft(I[67], "CFrame", CFrame.new(-0.156, 2.866, -1.094, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[67], "Size", Vector3.new(0.32, 0.32, 0.32))
  soft(I[67], "Transparency", 1)
  soft(I[67], "Shape", Enum.PartType.Ball)
  I[67].Anchored = true; I[67].CanCollide = false; I[67].CanQuery = false; I[67].CanTouch = false; I[67].CastShadow = false
  I[67].Parent = folder
  I[68] = Instance.new("Attachment"); I[68].Name = "A"
  I[68]:SetAttribute("SimPath", "Beat2.A")
  soft(I[68], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[68].Parent = I[67]
  I[69] = Instance.new("ParticleEmitter"); I[69].Name = "Flash"
  I[69]:SetAttribute("SimPath", "Beat2.A.Flash")
  soft(I[69], "Brightness", 4)
  soft(I[69], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[69], "Enabled", true)
  soft(I[69], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[69], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[69], "FlipbookStartRandom", true)
  soft(I[69], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[69], "LightEmission", 1)
  soft(I[69], "LightInfluence", 0)
  soft(I[69], "Rate", 0)
  soft(I[69], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(1, 0.9, 0)}))
  soft(I[69], "Speed", NumberRange.new(0, 0))
  I[69].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[69], "ZOffset", 6)
  I[69].Rate = 0
  I[69].Parent = I[68]
  I[70] = Instance.new("ParticleEmitter"); I[70].Name = "Burst"
  I[70]:SetAttribute("SimPath", "Beat2.A.Burst")
  soft(I[70], "Brightness", 8)
  soft(I[70], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[70], "Enabled", true)
  soft(I[70], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[70], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[70], "FlipbookBlendFrames", false)
  soft(I[70], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[70], "LightInfluence", 0)
  soft(I[70], "Rate", 0)
  soft(I[70], "Rotation", NumberRange.new(0, 360))
  soft(I[70], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  soft(I[70], "Speed", NumberRange.new(0, 0))
  I[70].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[70], "ZOffset", 3)
  I[70].Rate = 0
  I[70].Parent = I[68]
  I[71] = Instance.new("ParticleEmitter"); I[71].Name = "Dark"
  I[71]:SetAttribute("SimPath", "Beat2.A.Dark")
  soft(I[71], "Brightness", 3)
  soft(I[71], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[71], "Enabled", true)
  soft(I[71], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[71], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[71], "FlipbookBlendFrames", false)
  soft(I[71], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[71], "LightInfluence", 0)
  soft(I[71], "Rate", 0)
  soft(I[71], "Rotation", NumberRange.new(0, 360))
  soft(I[71], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  soft(I[71], "Speed", NumberRange.new(0, 0))
  I[71].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[71], "ZOffset", 0.5)
  I[71].Rate = 0
  I[71].Parent = I[68]
  I[72] = Instance.new("ParticleEmitter"); I[72].Name = "Bolt"
  I[72]:SetAttribute("SimPath", "Beat2.A.Bolt")
  soft(I[72], "Brightness", 6)
  soft(I[72], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[72], "Enabled", true)
  soft(I[72], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[72], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[72], "FlipbookStartRandom", true)
  soft(I[72], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[72], "LightEmission", 1)
  soft(I[72], "LightInfluence", 0)
  soft(I[72], "Rate", 0)
  soft(I[72], "Rotation", NumberRange.new(0, 360))
  soft(I[72], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7, 0.2), NumberSequenceKeypoint.new(1, 1.2, 0.3)}))
  soft(I[72], "Speed", NumberRange.new(0, 0))
  I[72].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[72], "ZOffset", 4)
  I[72].Rate = 0
  I[72].Parent = I[68]
  I[73] = Instance.new("ParticleEmitter"); I[73].Name = "Clang"
  I[73]:SetAttribute("SimPath", "Beat2.A.Clang")
  soft(I[73], "Brightness", 6)
  soft(I[73], "Enabled", true)
  soft(I[73], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[73], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[73], "FlipbookStartRandom", true)
  soft(I[73], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[73], "LightInfluence", 0)
  soft(I[73], "Rate", 0)
  soft(I[73], "Rotation", NumberRange.new(-25, 25))
  soft(I[73], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0), NumberSequenceKeypoint.new(0.25, 1.1, 0), NumberSequenceKeypoint.new(0.8, 0.95, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[73], "Speed", NumberRange.new(0, 0))
  I[73].Texture = tex(assets, "sim:of_clang_2x2")
  soft(I[73], "ZOffset", 5)
  I[73].Rate = 0
  I[73].Parent = I[68]
  I[74] = Instance.new("ParticleEmitter"); I[74].Name = "Needles"
  I[74]:SetAttribute("SimPath", "Beat2.Needles")
  soft(I[74], "Brightness", 4.5)
  soft(I[74], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[74], "Drag", 3.689)
  soft(I[74], "Enabled", true)
  soft(I[74], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[74], "LightEmission", 0.5)
  soft(I[74], "LightInfluence", 0)
  soft(I[74], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[74], "Rate", 0)
  soft(I[74], "Rotation", NumberRange.new(90, 90))
  soft(I[74], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[74], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.25, 0.09), NumberSequenceKeypoint.new(0.6, 0.17, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[74], "Speed", NumberRange.new(6.1974, 12.0997))
  soft(I[74], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[74].Texture = tex(assets, "sim:spark_needle")
  soft(I[74], "ZOffset", 2)
  I[74].Rate = 0
  I[74].Parent = I[67]
  I[75] = Instance.new("ParticleEmitter"); I[75].Name = "Fire"
  I[75]:SetAttribute("SimPath", "Beat2.Fire")
  soft(I[75], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[75], "Brightness", 7)
  soft(I[75], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[75], "Drag", 2.951)
  soft(I[75], "Enabled", true)
  soft(I[75], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[75], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[75], "FlipbookBlendFrames", false)
  soft(I[75], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[75], "LightInfluence", 0)
  soft(I[75], "Rate", 0)
  soft(I[75], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[75], "Rotation", NumberRange.new(0, 360))
  soft(I[75], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[75], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.16, 0), NumberSequenceKeypoint.new(0.3, 0.5, 0.14), NumberSequenceKeypoint.new(1, 0.12, 0)}))
  soft(I[75], "Speed", NumberRange.new(1.328, 3.5414))
  I[75].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[75], "ZOffset", 1.5)
  I[75].Rate = 0
  I[75].Parent = I[67]
  I[76] = Instance.new("ParticleEmitter"); I[76].Name = "Smoke"
  I[76]:SetAttribute("SimPath", "Beat2.Smoke")
  soft(I[76], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[76], "Brightness", 3)
  soft(I[76], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[76], "Drag", 2.213)
  soft(I[76], "Enabled", true)
  soft(I[76], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[76], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[76], "FlipbookBlendFrames", false)
  soft(I[76], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[76], "LightInfluence", 0.1)
  soft(I[76], "Rate", 0)
  soft(I[76], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[76], "Rotation", NumberRange.new(0, 360))
  soft(I[76], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[76], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2, 0), NumberSequenceKeypoint.new(1, 0.65, 0.15)}))
  soft(I[76], "Speed", NumberRange.new(0.8853, 2.2134))
  I[76].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[76], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[76], "ZOffset", -1)
  I[76].Rate = 0
  I[76].Parent = I[67]
  I[77] = Instance.new("Part"); I[77].Name = "Beat2Sky"
  I[77]:SetAttribute("SimPath", "Beat2Sky")
  soft(I[77], "CFrame", CFrame.new(-0.156, 2.866, -1.094, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[77], "Size", Vector3.new(1, 1, 1))
  soft(I[77], "Transparency", 1)
  I[77].Anchored = true; I[77].CanCollide = false; I[77].CanQuery = false; I[77].CanTouch = false; I[77].CastShadow = false
  I[77].Parent = folder
  I[78] = Instance.new("Attachment"); I[78].Name = "A"
  I[78]:SetAttribute("SimPath", "Beat2Sky.A")
  soft(I[78], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[78].Parent = I[77]
  I[79] = Instance.new("ParticleEmitter"); I[79].Name = "Up"
  I[79]:SetAttribute("SimPath", "Beat2Sky.A.Up")
  soft(I[79], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[79], "Brightness", 4)
  soft(I[79], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[79], "Drag", 1.623)
  soft(I[79], "Enabled", true)
  soft(I[79], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[79], "LightEmission", 1)
  soft(I[79], "LightInfluence", 0)
  soft(I[79], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[79], "Rate", 0)
  soft(I[79], "Rotation", NumberRange.new(90, 90))
  soft(I[79], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.24, 0.4), NumberSequenceKeypoint.new(0.4, 0.15, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[79], "Speed", NumberRange.new(5.017, 10.9193))
  soft(I[79], "SpreadAngle", Vector2.new(40, 40))
  soft(I[79], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[79].Texture = tex(assets, "sim:spark_needle")
  soft(I[79], "ZOffset", 1)
  I[79].Rate = 0
  I[79].Parent = I[78]
  I[80] = Instance.new("ParticleEmitter"); I[80].Name = "Drops"
  I[80]:SetAttribute("SimPath", "Beat2Sky.A.Drops")
  soft(I[80], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[80], "Brightness", 9)
  soft(I[80], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[80], "Drag", 0.738)
  soft(I[80], "Enabled", true)
  soft(I[80], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[80], "LightEmission", 1)
  soft(I[80], "LightInfluence", 0)
  soft(I[80], "Rate", 0)
  soft(I[80], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[80], "Speed", NumberRange.new(2.3609, 6.7876))
  soft(I[80], "SpreadAngle", Vector2.new(65, 65))
  I[80].Texture = tex(assets, "sim:glow_soft")
  I[80].Rate = 0
  I[80].Parent = I[78]
  I[81] = Instance.new("Part"); I[81].Name = "Ring2"
  I[81]:SetAttribute("SimPath", "Ring2")
  soft(I[81], "CFrame", CFrame.new(0, 2.7, -1.1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[81], "Size", Vector3.new(1, 1, 1))
  soft(I[81], "Transparency", 1)
  I[81].Anchored = true; I[81].CanCollide = false; I[81].CanQuery = false; I[81].CanTouch = false; I[81].CastShadow = false
  I[81].Parent = folder
  I[82] = Instance.new("Attachment"); I[82].Name = "A"
  I[82]:SetAttribute("SimPath", "Ring2.A")
  soft(I[82], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[82].Parent = I[81]
  I[83] = Instance.new("ParticleEmitter"); I[83].Name = "Ring0"
  I[83]:SetAttribute("SimPath", "Ring2.A.Ring0")
  soft(I[83], "Brightness", 5)
  soft(I[83], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[83], "EmissionDirection", Enum.NormalId.Front)
  soft(I[83], "Enabled", true)
  soft(I[83], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[83], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[83], "FlipbookBlendFrames", false)
  soft(I[83], "Lifetime", NumberRange.new(0.6, 0.6))
  soft(I[83], "LightEmission", 0.2)
  soft(I[83], "LightInfluence", 0)
  soft(I[83], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[83], "Rate", 0)
  soft(I[83], "Rotation", NumberRange.new(0, 360))
  soft(I[83], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.65, 0), NumberSequenceKeypoint.new(0.5, 2.7625, 0), NumberSequenceKeypoint.new(1, 3.25, 0)}))
  soft(I[83], "Speed", NumberRange.new(0.0074, 0.0074))
  I[83].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[83], "ZOffset", 0.5)
  I[83].Rate = 0
  I[83].Parent = I[82]
  I[84] = Instance.new("ParticleEmitter"); I[84].Name = "Ring1"
  I[84]:SetAttribute("SimPath", "Ring2.A.Ring1")
  soft(I[84], "Brightness", 2.5)
  soft(I[84], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.8, 0.72))}))
  soft(I[84], "EmissionDirection", Enum.NormalId.Front)
  soft(I[84], "Enabled", true)
  soft(I[84], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[84], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[84], "FlipbookBlendFrames", false)
  soft(I[84], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[84], "LightEmission", 0.2)
  soft(I[84], "LightInfluence", 0)
  soft(I[84], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[84], "Rate", 0)
  soft(I[84], "Rotation", NumberRange.new(0, 360))
  soft(I[84], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0), NumberSequenceKeypoint.new(0.5, 3.825, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[84], "Speed", NumberRange.new(0.0074, 0.0074))
  I[84].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[84], "ZOffset", 0.5)
  I[84].Rate = 0
  I[84].Parent = I[82]
  I[85] = Instance.new("ParticleEmitter"); I[85].Name = "Ring2"
  I[85]:SetAttribute("SimPath", "Ring2.A.Ring2")
  soft(I[85], "Brightness", 5)
  soft(I[85], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[85], "EmissionDirection", Enum.NormalId.Front)
  soft(I[85], "Enabled", true)
  soft(I[85], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[85], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[85], "FlipbookBlendFrames", false)
  soft(I[85], "Lifetime", NumberRange.new(0.75, 0.75))
  soft(I[85], "LightEmission", 0.2)
  soft(I[85], "LightInfluence", 0)
  soft(I[85], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[85], "Rate", 0)
  soft(I[85], "Rotation", NumberRange.new(0, 360))
  soft(I[85], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.15, 0), NumberSequenceKeypoint.new(0.5, 4.8875, 0), NumberSequenceKeypoint.new(1, 5.75, 0)}))
  soft(I[85], "Speed", NumberRange.new(0.0074, 0.0074))
  I[85].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[85], "ZOffset", 0.5)
  I[85].Rate = 0
  I[85].Parent = I[82]
  I[86] = Instance.new("Part"); I[86].Name = "Floor2"
  I[86]:SetAttribute("SimPath", "Floor2")
  soft(I[86], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[86], "Size", Vector3.new(1.2, 0.1, 1.2))
  soft(I[86], "Transparency", 1)
  I[86].Anchored = true; I[86].CanCollide = false; I[86].CanQuery = false; I[86].CanTouch = false; I[86].CastShadow = false
  I[86].Parent = folder
  I[87] = Instance.new("Attachment"); I[87].Name = "A"
  I[87]:SetAttribute("SimPath", "Floor2.A")
  soft(I[87], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[87].Parent = I[86]
  I[88] = Instance.new("ParticleEmitter"); I[88].Name = "Ring0"
  I[88]:SetAttribute("SimPath", "Floor2.A.Ring0")
  soft(I[88], "Brightness", 5)
  soft(I[88], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[88], "Enabled", true)
  soft(I[88], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[88], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[88], "FlipbookBlendFrames", false)
  soft(I[88], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[88], "LightEmission", 0.2)
  soft(I[88], "LightInfluence", 0)
  soft(I[88], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[88], "Rate", 0)
  soft(I[88], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 5, 0)}))
  soft(I[88], "Speed", NumberRange.new(0.0074, 0.0074))
  I[88].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[88], "ZOffset", 0.3)
  I[88].Rate = 0
  I[88].Parent = I[87]
  I[89] = Instance.new("ParticleEmitter"); I[89].Name = "Race"
  I[89]:SetAttribute("SimPath", "Floor2.Race")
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
  soft(I[89], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.64, 0.24), NumberSequenceKeypoint.new(0.5, 0.48, 0.16), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[89], "Speed", NumberRange.new(8.8535, 19.4776))
  soft(I[89], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[89].Texture = tex(assets, "sim:spark_needle")
  I[89].Rate = 0
  I[89].Parent = I[86]
  I[90] = Instance.new("Part"); I[90].Name = "Floor2Dust"
  I[90]:SetAttribute("SimPath", "Floor2Dust")
  soft(I[90], "CFrame", CFrame.new(0, 1.9, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[90], "Size", Vector3.new(1.6, 0.5, 1.6))
  soft(I[90], "Transparency", 1)
  I[90].Anchored = true; I[90].CanCollide = false; I[90].CanQuery = false; I[90].CanTouch = false; I[90].CastShadow = false
  I[90].Parent = folder
  I[91] = Instance.new("ParticleEmitter"); I[91].Name = "Puffs"
  I[91]:SetAttribute("SimPath", "Floor2Dust.Puffs")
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
  soft(I[91], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.28, 0.08), NumberSequenceKeypoint.new(1, 0.76, 0.16)}))
  soft(I[91], "Speed", NumberRange.new(4.1316, 8.2632))
  I[91].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[91], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[91].Rate = 0
  I[91].Parent = I[90]
  I[92] = meshPart(assets, "sim:of_gear_a"); I[92].Name = "Jump2_0"
  I[92]:SetAttribute("SimPath", "Jump2_0")
  soft(I[92], "CFrame", CFrame.new(-0.156, 2.866, -1.094, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[92], "Size", Vector3.new(0.8384, 0.1386, 0.8297))
  soft(I[92], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[92], "Material", Enum.Material.SmoothPlastic)
  soft(I[92], "Transparency", 1)
  pcall(function() I[92].DoubleSided = true end)
  I[92].Anchored = true; I[92].CanCollide = false; I[92].CanQuery = false; I[92].CanTouch = false; I[92].CastShadow = false
  I[92].Parent = folder
  I[93] = Instance.new("ParticleEmitter"); I[93].Name = "Tail"
  I[93]:SetAttribute("SimPath", "Jump2_0.Tail")
  soft(I[93], "Brightness", 3)
  soft(I[93], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[93], "Enabled", true)
  soft(I[93], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[93], "LightEmission", 1)
  soft(I[93], "LightInfluence", 0)
  soft(I[93], "Rate", 0)
  soft(I[93], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.168, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[93], "Speed", NumberRange.new(0, 0))
  I[93].Texture = tex(assets, "sim:glow_soft")
  I[93].Rate = 0
  I[93].Parent = I[92]
  I[94] = meshPart(assets, "sim:of_gear_a"); I[94].Name = "Jump2_0Glow"
  I[94]:SetAttribute("SimPath", "Jump2_0Glow")
  soft(I[94], "CFrame", CFrame.new(-0.156, 2.866, -1.094, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[94], "Size", Vector3.new(0.8803, 0.1455, 0.8712))
  soft(I[94], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[94], "Material", Enum.Material.Neon)
  soft(I[94], "Transparency", 1)
  pcall(function() I[94].DoubleSided = true end)
  I[94].Anchored = true; I[94].CanCollide = false; I[94].CanQuery = false; I[94].CanTouch = false; I[94].CastShadow = false
  I[94].Parent = folder
  I[95] = meshPart(assets, "sim:of_gear_b"); I[95].Name = "Jump2_1"
  I[95]:SetAttribute("SimPath", "Jump2_1")
  soft(I[95], "CFrame", CFrame.new(-0.156, 2.866, -1.094, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[95], "Size", Vector3.new(0.8384, 0.126, 0.8384))
  soft(I[95], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[95], "Material", Enum.Material.SmoothPlastic)
  soft(I[95], "Transparency", 1)
  pcall(function() I[95].DoubleSided = true end)
  I[95].Anchored = true; I[95].CanCollide = false; I[95].CanQuery = false; I[95].CanTouch = false; I[95].CastShadow = false
  I[95].Parent = folder
  I[96] = Instance.new("ParticleEmitter"); I[96].Name = "Tail"
  I[96]:SetAttribute("SimPath", "Jump2_1.Tail")
  soft(I[96], "Brightness", 3)
  soft(I[96], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[96], "Enabled", true)
  soft(I[96], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[96], "LightEmission", 1)
  soft(I[96], "LightInfluence", 0)
  soft(I[96], "Rate", 0)
  soft(I[96], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.168, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[96], "Speed", NumberRange.new(0, 0))
  I[96].Texture = tex(assets, "sim:glow_soft")
  I[96].Rate = 0
  I[96].Parent = I[95]
  I[97] = meshPart(assets, "sim:of_gear_b"); I[97].Name = "Jump2_1Glow"
  I[97]:SetAttribute("SimPath", "Jump2_1Glow")
  soft(I[97], "CFrame", CFrame.new(-0.156, 2.866, -1.094, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[97], "Size", Vector3.new(0.8803, 0.1323, 0.8803))
  soft(I[97], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[97], "Material", Enum.Material.Neon)
  soft(I[97], "Transparency", 1)
  pcall(function() I[97].DoubleSided = true end)
  I[97].Anchored = true; I[97].CanCollide = false; I[97].CanQuery = false; I[97].CanTouch = false; I[97].CastShadow = false
  I[97].Parent = folder
  I[98] = Instance.new("Part"); I[98].Name = "Lamp2"
  I[98]:SetAttribute("SimPath", "Lamp2")
  soft(I[98], "CFrame", CFrame.new(0, 3, -1.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[98], "Size", Vector3.new(1, 1, 1))
  soft(I[98], "Transparency", 1)
  I[98].Anchored = true; I[98].CanCollide = false; I[98].CanQuery = false; I[98].CanTouch = false; I[98].CastShadow = false
  I[98].Parent = folder
  I[99] = Instance.new("PointLight"); I[99].Name = "L"
  I[99]:SetAttribute("SimPath", "Lamp2.L")
  soft(I[99], "Brightness", 0)
  soft(I[99], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[99], "Enabled", true)
  soft(I[99], "Range", 12)
  I[99].Parent = I[98]
  I[100] = Instance.new("Part"); I[100].Name = "Joy"
  I[100]:SetAttribute("SimPath", "Joy")
  soft(I[100], "CFrame", CFrame.new(0, 3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[100], "Size", Vector3.new(6, 5, 6))
  soft(I[100], "Transparency", 1)
  soft(I[100], "Shape", Enum.PartType.Ball)
  I[100].Anchored = true; I[100].CanCollide = false; I[100].CanQuery = false; I[100].CanTouch = false; I[100].CastShadow = false
  I[100].Parent = folder
  I[101] = Instance.new("ParticleEmitter"); I[101].Name = "Up"
  I[101]:SetAttribute("SimPath", "Joy.Up")
  soft(I[101], "Acceleration", Vector3.new(0, 2.614, 0))
  soft(I[101], "Brightness", 5)
  soft(I[101], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[101], "Enabled", true)
  soft(I[101], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[101], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[101], "FlipbookStartRandom", true)
  soft(I[101], "Lifetime", NumberRange.new(0.6, 1.2))
  soft(I[101], "LightEmission", 0.7)
  soft(I[101], "LightInfluence", 0)
  soft(I[101], "Rate", 0)
  soft(I[101], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[101], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[101], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[101], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.3, 0.45, 0.15), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[101], "Speed", NumberRange.new(0.7378, 2.2134))
  I[101].Texture = tex(assets, "sim:impact_star4_2x2")
  I[101].Rate = 0
  I[101].Parent = I[100]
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(4.6, 4.2, -10), Vector3.new(0, 2.7, 0)); cam.FieldOfView = 50 end
  task.delay(0.1733, function() local x = find(h, "Joy.Up"); if not x then return end; x.Rate = 16.56 end)
  task.delay(0.1733, function() local x = find(h, "Joy.Up"); if not x then return end; x.Enabled = true task.delay(2.08, function() local x = find(h, "Joy.Up"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.5200, function() local x = find(h, "Beat0.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.5200, function() local x = find(h, "Beat0.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.5200, function() local x = find(h, "Beat0.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.5200, function() local x = find(h, "Beat0.A.Clang"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.5200, function() local x = find(h, "Beat0.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.5200, function() local x = find(h, "Beat0.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.5200, function() local x = find(h, "Beat0Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.5200, function() local x = find(h, "Beat0Sky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.5200, function() local x = find(h, "Floor0.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.5200, function() local x = find(h, "Floor0.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.5200, function() local x = find(h, "Jump0_0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.5200, function() local x = find(h, "Jump0_0"); local P = {Vector3.new(-0.156, 2.866, -1.094), Vector3.new(-0.395, 4.606, -1.295), Vector3.new(-0.634, 5.596, -1.495), Vector3.new(-0.873, 5.837, -1.696), Vector3.new(-1.112, 5.327, -1.896), Vector3.new(-1.351, 4.067, -2.097), Vector3.new(-1.59, 2.057, -2.297), Vector3.new(-1.749, 0.3, -2.431)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1579, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.5200, function() local x = find(h, "Jump0_0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5739); local ang = math.rad(357.685 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5739 then c:Disconnect() end end) end)
  task.delay(0.5200, function() local x = find(h, "Jump0_0Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.5200, function() local x = find(h, "Jump0_0Glow"); local P = {Vector3.new(-0.156, 2.866, -1.094), Vector3.new(-0.395, 4.606, -1.295), Vector3.new(-0.634, 5.596, -1.495), Vector3.new(-0.873, 5.837, -1.696), Vector3.new(-1.112, 5.327, -1.896), Vector3.new(-1.351, 4.067, -2.097), Vector3.new(-1.59, 2.057, -2.297), Vector3.new(-1.749, 0.3, -2.431)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1579, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.5200, function() local x = find(h, "Jump0_0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5739); local ang = math.rad(357.685 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5739 then c:Disconnect() end end) end)
  task.delay(0.5200, function() local x = find(h, "Jump0_0.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.5200, function() local x = find(h, "Jump0_0.Tail"); if not x then return end; x.Enabled = true task.delay(0.8105, function() local x = find(h, "Jump0_0.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.5200, function() local x = find(h, "Jump0_1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.5200, function() local x = find(h, "Jump0_1"); local P = {Vector3.new(-0.156, 2.866, -1.094), Vector3.new(0.139, 4.606, -1.3), Vector3.new(0.434, 5.596, -1.507), Vector3.new(0.729, 5.837, -1.713), Vector3.new(1.024, 5.327, -1.92), Vector3.new(1.318, 4.067, -2.126), Vector3.new(1.613, 2.057, -2.333), Vector3.new(1.81, 0.3, -2.471)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1579, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.5200, function() local x = find(h, "Jump0_1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5739); local ang = math.rad(357.685 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5739 then c:Disconnect() end end) end)
  task.delay(0.5200, function() local x = find(h, "Jump0_1Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.5200, function() local x = find(h, "Jump0_1Glow"); local P = {Vector3.new(-0.156, 2.866, -1.094), Vector3.new(0.139, 4.606, -1.3), Vector3.new(0.434, 5.596, -1.507), Vector3.new(0.729, 5.837, -1.713), Vector3.new(1.024, 5.327, -1.92), Vector3.new(1.318, 4.067, -2.126), Vector3.new(1.613, 2.057, -2.333), Vector3.new(1.81, 0.3, -2.471)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1579, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.5200, function() local x = find(h, "Jump0_1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5739); local ang = math.rad(357.685 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5739 then c:Disconnect() end end) end)
  task.delay(0.5200, function() local x = find(h, "Jump0_1.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.5200, function() local x = find(h, "Jump0_1.Tail"); if not x then return end; x.Enabled = true task.delay(0.8105, function() local x = find(h, "Jump0_1.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.5200, function() local x = find(h, "Lamp0.L"); if not x then return end; x.Brightness = 0.9 end)
  task.delay(0.5373, function() local x = find(h, "Beat0.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(3) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.5373, function() local x = find(h, "Ring0.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.5547, function() local x = find(h, "Floor0Dust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6240, function() local x = find(h, "Beat0.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6240, function() local x = find(h, "Lamp0.L"); TweenService:Create(x, TweenInfo.new(0.52, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(0.6413, function() local x = find(h, "Ring0.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6587, function() local x = find(h, "Beat0Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7453, function() local x = find(h, "Ring0.A.Ring2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9823, function() local x = find(h, "Beat1.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9823, function() local x = find(h, "Beat1.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9823, function() local x = find(h, "Beat1.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9823, function() local x = find(h, "Beat1.A.Clang"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9823, function() local x = find(h, "Beat1.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9823, function() local x = find(h, "Beat1.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9823, function() local x = find(h, "Beat1Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9823, function() local x = find(h, "Beat1Sky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9823, function() local x = find(h, "Floor1.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9823, function() local x = find(h, "Floor1.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9823, function() local x = find(h, "Jump1_0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9823, function() local x = find(h, "Jump1_0"); local P = {Vector3.new(-0.156, 2.866, -1.094), Vector3.new(-0.326, 4.606, -1.356), Vector3.new(-0.496, 5.596, -1.617), Vector3.new(-0.666, 5.837, -1.879), Vector3.new(-0.836, 5.327, -2.141), Vector3.new(-1.006, 4.067, -2.402), Vector3.new(-1.176, 2.057, -2.664), Vector3.new(-1.289, 0.3, -2.838)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1579, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9823, function() local x = find(h, "Jump1_0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5708); local ang = math.rad(358.391 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5708 then c:Disconnect() end end) end)
  task.delay(0.9823, function() local x = find(h, "Jump1_0Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.9823, function() local x = find(h, "Jump1_0Glow"); local P = {Vector3.new(-0.156, 2.866, -1.094), Vector3.new(-0.326, 4.606, -1.356), Vector3.new(-0.496, 5.596, -1.617), Vector3.new(-0.666, 5.837, -1.879), Vector3.new(-0.836, 5.327, -2.141), Vector3.new(-1.006, 4.067, -2.402), Vector3.new(-1.176, 2.057, -2.664), Vector3.new(-1.289, 0.3, -2.838)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1579, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9823, function() local x = find(h, "Jump1_0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5708); local ang = math.rad(358.391 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5708 then c:Disconnect() end end) end)
  task.delay(0.9823, function() local x = find(h, "Jump1_0.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.9823, function() local x = find(h, "Jump1_0.Tail"); if not x then return end; x.Enabled = true task.delay(0.8105, function() local x = find(h, "Jump1_0.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.9823, function() local x = find(h, "Jump1_1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9823, function() local x = find(h, "Jump1_1"); local P = {Vector3.new(-0.156, 2.866, -1.094), Vector3.new(0.186, 4.606, -1.205), Vector3.new(0.529, 5.596, -1.316), Vector3.new(0.871, 5.837, -1.428), Vector3.new(1.214, 5.327, -1.539), Vector3.new(1.556, 4.067, -1.65), Vector3.new(1.898, 2.057, -1.761), Vector3.new(2.127, 0.3, -1.836)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1579, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9823, function() local x = find(h, "Jump1_1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5708); local ang = math.rad(358.391 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5708 then c:Disconnect() end end) end)
  task.delay(0.9823, function() local x = find(h, "Jump1_1Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.9823, function() local x = find(h, "Jump1_1Glow"); local P = {Vector3.new(-0.156, 2.866, -1.094), Vector3.new(0.186, 4.606, -1.205), Vector3.new(0.529, 5.596, -1.316), Vector3.new(0.871, 5.837, -1.428), Vector3.new(1.214, 5.327, -1.539), Vector3.new(1.556, 4.067, -1.65), Vector3.new(1.898, 2.057, -1.761), Vector3.new(2.127, 0.3, -1.836)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1579, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9823, function() local x = find(h, "Jump1_1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5708); local ang = math.rad(358.391 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5708 then c:Disconnect() end end) end)
  task.delay(0.9823, function() local x = find(h, "Jump1_1.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.9823, function() local x = find(h, "Jump1_1.Tail"); if not x then return end; x.Enabled = true task.delay(0.8105, function() local x = find(h, "Jump1_1.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.9823, function() local x = find(h, "Lamp1.L"); if not x then return end; x.Brightness = 0.9 end)
  task.delay(0.9996, function() local x = find(h, "Beat1.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(3) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9996, function() local x = find(h, "Ring1.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0169, function() local x = find(h, "Floor1Dust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0863, function() local x = find(h, "Beat1.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0863, function() local x = find(h, "Lamp1.L"); TweenService:Create(x, TweenInfo.new(0.52, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(1.1036, function() local x = find(h, "Ring1.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1209, function() local x = find(h, "Beat1Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2076, function() local x = find(h, "Ring1.A.Ring2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4444, function() local x = find(h, "Beat2.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4444, function() local x = find(h, "Beat2.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4444, function() local x = find(h, "Beat2.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4444, function() local x = find(h, "Beat2.A.Clang"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4444, function() local x = find(h, "Beat2.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4444, function() local x = find(h, "Beat2.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4444, function() local x = find(h, "Beat2Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4444, function() local x = find(h, "Beat2Sky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4444, function() local x = find(h, "Floor2.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4444, function() local x = find(h, "Floor2.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4444, function() local x = find(h, "Jump2_0"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.4444, function() local x = find(h, "Jump2_0"); local P = {Vector3.new(-0.156, 2.866, -1.094), Vector3.new(-0.242, 4.606, -1.394), Vector3.new(-0.328, 5.596, -1.694), Vector3.new(-0.414, 5.837, -1.994), Vector3.new(-0.5, 5.327, -2.294), Vector3.new(-0.586, 4.067, -2.594), Vector3.new(-0.672, 2.057, -2.893), Vector3.new(-0.729, 0.3, -3.093)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1446, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.4444, function() local x = find(h, "Jump2_0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4984); local ang = math.rad(375.707 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4984 then c:Disconnect() end end) end)
  task.delay(1.4444, function() local x = find(h, "Jump2_0Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(1.4444, function() local x = find(h, "Jump2_0Glow"); local P = {Vector3.new(-0.156, 2.866, -1.094), Vector3.new(-0.242, 4.606, -1.394), Vector3.new(-0.328, 5.596, -1.694), Vector3.new(-0.414, 5.837, -1.994), Vector3.new(-0.5, 5.327, -2.294), Vector3.new(-0.586, 4.067, -2.594), Vector3.new(-0.672, 2.057, -2.893), Vector3.new(-0.729, 0.3, -3.093)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1446, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.4444, function() local x = find(h, "Jump2_0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4984); local ang = math.rad(375.707 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4984 then c:Disconnect() end end) end)
  task.delay(1.4444, function() local x = find(h, "Jump2_0.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(1.4444, function() local x = find(h, "Jump2_0.Tail"); if not x then return end; x.Enabled = true task.delay(0.8105, function() local x = find(h, "Jump2_0.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.4444, function() local x = find(h, "Jump2_1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.4444, function() local x = find(h, "Jump2_1"); local P = {Vector3.new(-0.156, 2.866, -1.094), Vector3.new(0.204, 4.606, -1.1), Vector3.new(0.564, 5.596, -1.107), Vector3.new(0.924, 5.837, -1.113), Vector3.new(1.284, 5.327, -1.119), Vector3.new(1.644, 4.067, -1.125), Vector3.new(2.004, 2.057, -1.132), Vector3.new(2.244, 0.3, -1.136)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1446, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.4444, function() local x = find(h, "Jump2_1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4984); local ang = math.rad(375.707 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4984 then c:Disconnect() end end) end)
  task.delay(1.4444, function() local x = find(h, "Jump2_1Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(1.4444, function() local x = find(h, "Jump2_1Glow"); local P = {Vector3.new(-0.156, 2.866, -1.094), Vector3.new(0.204, 4.606, -1.1), Vector3.new(0.564, 5.596, -1.107), Vector3.new(0.924, 5.837, -1.113), Vector3.new(1.284, 5.327, -1.119), Vector3.new(1.644, 4.067, -1.125), Vector3.new(2.004, 2.057, -1.132), Vector3.new(2.244, 0.3, -1.136)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1446, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.4444, function() local x = find(h, "Jump2_1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4984); local ang = math.rad(375.707 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4984 then c:Disconnect() end end) end)
  task.delay(1.4444, function() local x = find(h, "Jump2_1.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(1.4444, function() local x = find(h, "Jump2_1.Tail"); if not x then return end; x.Enabled = true task.delay(0.8105, function() local x = find(h, "Jump2_1.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.4444, function() local x = find(h, "Lamp2.L"); if not x then return end; x.Brightness = 0.9 end)
  task.delay(1.4617, function() local x = find(h, "Beat2.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(3) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4617, function() local x = find(h, "Ring2.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4791, function() local x = find(h, "Floor2Dust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.5484, function() local x = find(h, "Beat2.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.5484, function() local x = find(h, "Lamp2.L"); TweenService:Create(x, TweenInfo.new(0.52, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(1.5657, function() local x = find(h, "Ring2.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.5831, function() local x = find(h, "Beat2Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.6697, function() local x = find(h, "Ring2.A.Ring2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.6779, function() local x = find(h, "Jump0_0"); local P = {Vector3.new(-1.749, 0.3, -2.431), Vector3.new(-1.849, 1.125, -2.515), Vector3.new(-1.949, 1.4, -2.598), Vector3.new(-2.048, 1.125, -2.682), Vector3.new(-2.148, 0.3, -2.765)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.416, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.6779, function() local x = find(h, "Jump0_0Glow"); local P = {Vector3.new(-1.749, 0.3, -2.431), Vector3.new(-1.849, 1.125, -2.515), Vector3.new(-1.949, 1.4, -2.598), Vector3.new(-2.048, 1.125, -2.682), Vector3.new(-2.148, 0.3, -2.765)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.416, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.6779, function() local x = find(h, "Jump0_1"); local P = {Vector3.new(1.81, 0.3, -2.471), Vector3.new(1.933, 1.125, -2.557), Vector3.new(2.056, 1.4, -2.643), Vector3.new(2.179, 1.125, -2.729), Vector3.new(2.301, 0.3, -2.815)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.416, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.6779, function() local x = find(h, "Jump0_1Glow"); local P = {Vector3.new(1.81, 0.3, -2.471), Vector3.new(1.933, 1.125, -2.557), Vector3.new(2.056, 1.4, -2.643), Vector3.new(2.179, 1.125, -2.729), Vector3.new(2.301, 0.3, -2.815)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.416, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0939, function() local x = find(h, "Jump0_0"); local P = {Vector3.new(-2.148, 0.466, -2.765), Vector3.new(-2.209, 0.466, -2.817)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0867, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0939, function() local x = find(h, "Jump0_0Glow"); local P = {Vector3.new(-2.148, 0.466, -2.765), Vector3.new(-2.209, 0.466, -2.817)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0867, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0939, function() local x = find(h, "Jump0_1"); local P = {Vector3.new(2.301, 0.46, -2.815), Vector3.new(2.367, 0.46, -2.861)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0867, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0939, function() local x = find(h, "Jump0_1Glow"); local P = {Vector3.new(2.301, 0.46, -2.815), Vector3.new(2.367, 0.46, -2.861)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0867, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.1401, function() local x = find(h, "Jump1_0"); local P = {Vector3.new(-1.289, 0.3, -2.838), Vector3.new(-1.36, 1.125, -2.947), Vector3.new(-1.43, 1.4, -3.056), Vector3.new(-1.501, 1.125, -3.166), Vector3.new(-1.572, 0.3, -3.275)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.4129, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.1401, function() local x = find(h, "Jump1_0Glow"); local P = {Vector3.new(-1.289, 0.3, -2.838), Vector3.new(-1.36, 1.125, -2.947), Vector3.new(-1.43, 1.4, -3.056), Vector3.new(-1.501, 1.125, -3.166), Vector3.new(-1.572, 0.3, -3.275)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.4129, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.1401, function() local x = find(h, "Jump1_1"); local P = {Vector3.new(2.127, 0.3, -1.836), Vector3.new(2.269, 1.125, -1.882), Vector3.new(2.412, 1.4, -1.928), Vector3.new(2.555, 1.125, -1.975), Vector3.new(2.697, 0.3, -2.021)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.4129, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.1401, function() local x = find(h, "Jump1_1Glow"); local P = {Vector3.new(2.127, 0.3, -1.836), Vector3.new(2.269, 1.125, -1.882), Vector3.new(2.412, 1.4, -1.928), Vector3.new(2.555, 1.125, -1.975), Vector3.new(2.697, 0.3, -2.021)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.4129, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.1667, function() local x = find(h, "Jump0_0"); TweenService:Create(x, TweenInfo.new(0.4881, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0419, 0.0069, 0.0415)}):Play() end)
  task.delay(2.1667, function() local x = find(h, "Jump0_0Glow"); TweenService:Create(x, TweenInfo.new(0.4881, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0419, 0.0069, 0.0415)}):Play() end)
  task.delay(2.1667, function() local x = find(h, "Jump0_1"); TweenService:Create(x, TweenInfo.new(0.4881, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0419, 0.0063, 0.0419)}):Play() end)
  task.delay(2.1667, function() local x = find(h, "Jump0_1Glow"); TweenService:Create(x, TweenInfo.new(0.4881, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0419, 0.0063, 0.0419)}):Play() end)
  task.delay(2.1892, function() local x = find(h, "Jump0_0"); local P = {Vector3.new(-2.209, 0.403, -2.817), Vector3.new(-2.27, 0.403, -2.868)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0867, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.1892, function() local x = find(h, "Jump0_0Glow"); local P = {Vector3.new(-2.209, 0.403, -2.817), Vector3.new(-2.27, 0.403, -2.868)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0867, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.1892, function() local x = find(h, "Jump0_1"); local P = {Vector3.new(2.367, 0.397, -2.861), Vector3.new(2.433, 0.397, -2.907)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0867, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.1892, function() local x = find(h, "Jump0_1Glow"); local P = {Vector3.new(2.367, 0.397, -2.861), Vector3.new(2.433, 0.397, -2.907)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0867, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2845, function() local x = find(h, "Jump0_0"); local P = {Vector3.new(-2.27, 0.36, -2.868), Vector3.new(-2.332, 0.36, -2.92)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0867, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2845, function() local x = find(h, "Jump0_0Glow"); local P = {Vector3.new(-2.27, 0.36, -2.868), Vector3.new(-2.332, 0.36, -2.92)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0867, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2845, function() local x = find(h, "Jump0_1"); local P = {Vector3.new(2.433, 0.354, -2.907), Vector3.new(2.498, 0.354, -2.952)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0867, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2845, function() local x = find(h, "Jump0_1Glow"); local P = {Vector3.new(2.433, 0.354, -2.907), Vector3.new(2.498, 0.354, -2.952)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0867, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3799, function() local x = find(h, "Jump0_0"); local P = {Vector3.new(-2.332, 0.309, -2.92), Vector3.new(-2.393, 0.309, -2.971)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0867, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3799, function() local x = find(h, "Jump0_0Glow"); local P = {Vector3.new(-2.332, 0.309, -2.92), Vector3.new(-2.393, 0.309, -2.971)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0867, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3799, function() local x = find(h, "Jump0_1"); local P = {Vector3.new(2.498, 0.303, -2.952), Vector3.new(2.564, 0.303, -2.998)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0867, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3799, function() local x = find(h, "Jump0_1Glow"); local P = {Vector3.new(2.498, 0.303, -2.952), Vector3.new(2.564, 0.303, -2.998)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0867, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5531, function() local x = find(h, "Jump1_0"); local P = {Vector3.new(-1.572, 0.466, -3.275), Vector3.new(-1.616, 0.466, -3.342)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0675, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5531, function() local x = find(h, "Jump1_0Glow"); local P = {Vector3.new(-1.572, 0.466, -3.275), Vector3.new(-1.616, 0.466, -3.342)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0675, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5531, function() local x = find(h, "Jump1_1"); local P = {Vector3.new(2.697, 0.46, -2.021), Vector3.new(2.773, 0.46, -2.046)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0675, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5531, function() local x = find(h, "Jump1_1Glow"); local P = {Vector3.new(2.697, 0.46, -2.021), Vector3.new(2.773, 0.46, -2.046)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0675, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5890, function() local x = find(h, "Jump2_0"); local P = {Vector3.new(-0.729, 0.3, -3.093), Vector3.new(-0.765, 1.125, -3.218), Vector3.new(-0.801, 1.4, -3.343), Vector3.new(-0.837, 1.125, -3.468), Vector3.new(-0.873, 0.3, -3.593)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.3539, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5890, function() local x = find(h, "Jump2_0Glow"); local P = {Vector3.new(-0.729, 0.3, -3.093), Vector3.new(-0.765, 1.125, -3.218), Vector3.new(-0.801, 1.4, -3.343), Vector3.new(-0.837, 1.125, -3.468), Vector3.new(-0.873, 0.3, -3.593)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.3539, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5890, function() local x = find(h, "Jump2_1"); local P = {Vector3.new(2.244, 0.3, -1.136), Vector3.new(2.394, 1.125, -1.139), Vector3.new(2.544, 1.4, -1.141), Vector3.new(2.694, 1.125, -1.144), Vector3.new(2.844, 0.3, -1.146)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.3539, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5890, function() local x = find(h, "Jump2_1Glow"); local P = {Vector3.new(2.244, 0.3, -1.136), Vector3.new(2.394, 1.125, -1.139), Vector3.new(2.544, 1.4, -1.141), Vector3.new(2.694, 1.125, -1.144), Vector3.new(2.844, 0.3, -1.146)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.3539, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6098, function() local x = find(h, "Jump1_0"); TweenService:Create(x, TweenInfo.new(0.465, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0419, 0.0069, 0.0415)}):Play() end)
  task.delay(2.6098, function() local x = find(h, "Jump1_0Glow"); TweenService:Create(x, TweenInfo.new(0.465, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0419, 0.0069, 0.0415)}):Play() end)
  task.delay(2.6098, function() local x = find(h, "Jump1_1"); TweenService:Create(x, TweenInfo.new(0.465, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0419, 0.0063, 0.0419)}):Play() end)
  task.delay(2.6098, function() local x = find(h, "Jump1_1Glow"); TweenService:Create(x, TweenInfo.new(0.465, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0419, 0.0063, 0.0419)}):Play() end)
  task.delay(2.6273, function() local x = find(h, "Jump1_0"); local P = {Vector3.new(-1.616, 0.403, -3.342), Vector3.new(-1.659, 0.403, -3.409)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0675, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6273, function() local x = find(h, "Jump1_0Glow"); local P = {Vector3.new(-1.616, 0.403, -3.342), Vector3.new(-1.659, 0.403, -3.409)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0675, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6273, function() local x = find(h, "Jump1_1"); local P = {Vector3.new(2.773, 0.397, -2.046), Vector3.new(2.849, 0.397, -2.07)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0675, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6273, function() local x = find(h, "Jump1_1Glow"); local P = {Vector3.new(2.773, 0.397, -2.046), Vector3.new(2.849, 0.397, -2.07)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0675, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6547, function() local x = find(h, "Jump0_0"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.6547, function() local x = find(h, "Jump0_0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.6547, function() local x = find(h, "Jump0_1"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.6547, function() local x = find(h, "Jump0_1Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.7016, function() local x = find(h, "Jump1_0"); local P = {Vector3.new(-1.659, 0.36, -3.409), Vector3.new(-1.703, 0.36, -3.476)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0675, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.7016, function() local x = find(h, "Jump1_0Glow"); local P = {Vector3.new(-1.659, 0.36, -3.409), Vector3.new(-1.703, 0.36, -3.476)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0675, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.7016, function() local x = find(h, "Jump1_1"); local P = {Vector3.new(2.849, 0.354, -2.07), Vector3.new(2.925, 0.354, -2.095)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0675, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.7016, function() local x = find(h, "Jump1_1Glow"); local P = {Vector3.new(2.849, 0.354, -2.07), Vector3.new(2.925, 0.354, -2.095)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0675, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.7758, function() local x = find(h, "Jump1_0"); local P = {Vector3.new(-1.703, 0.309, -3.476), Vector3.new(-1.746, 0.309, -3.543)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0767, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.7758, function() local x = find(h, "Jump1_0Glow"); local P = {Vector3.new(-1.703, 0.309, -3.476), Vector3.new(-1.746, 0.309, -3.543)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0767, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.7758, function() local x = find(h, "Jump1_1"); local P = {Vector3.new(2.925, 0.303, -2.095), Vector3.new(3.002, 0.303, -2.12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0767, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.7758, function() local x = find(h, "Jump1_1Glow"); local P = {Vector3.new(2.925, 0.303, -2.095), Vector3.new(3.002, 0.303, -2.12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0767, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9428, function() local x = find(h, "Jump2_0"); local P = {Vector3.new(-0.873, 0.466, -3.593), Vector3.new(-0.895, 0.466, -3.67)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9428, function() local x = find(h, "Jump2_0Glow"); local P = {Vector3.new(-0.873, 0.466, -3.593), Vector3.new(-0.895, 0.466, -3.67)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9428, function() local x = find(h, "Jump2_1"); local P = {Vector3.new(2.844, 0.46, -1.146), Vector3.new(2.924, 0.46, -1.148)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9428, function() local x = find(h, "Jump2_1Glow"); local P = {Vector3.new(2.844, 0.46, -1.146), Vector3.new(2.924, 0.46, -1.148)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0163, function() local x = find(h, "Jump2_0"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0419, 0.0069, 0.0415)}):Play() end)
  task.delay(3.0163, function() local x = find(h, "Jump2_0Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0419, 0.0069, 0.0415)}):Play() end)
  task.delay(3.0163, function() local x = find(h, "Jump2_1"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0419, 0.0063, 0.0419)}):Play() end)
  task.delay(3.0163, function() local x = find(h, "Jump2_1Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0419, 0.0063, 0.0419)}):Play() end)
  task.delay(3.0391, function() local x = find(h, "Jump2_0"); local P = {Vector3.new(-0.895, 0.403, -3.67), Vector3.new(-0.917, 0.403, -3.747)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0391, function() local x = find(h, "Jump2_0Glow"); local P = {Vector3.new(-0.895, 0.403, -3.67), Vector3.new(-0.917, 0.403, -3.747)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0391, function() local x = find(h, "Jump2_1"); local P = {Vector3.new(2.924, 0.397, -1.148), Vector3.new(3.004, 0.397, -1.149)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0391, function() local x = find(h, "Jump2_1Glow"); local P = {Vector3.new(2.924, 0.397, -1.148), Vector3.new(3.004, 0.397, -1.149)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0748, function() local x = find(h, "Jump1_0"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.0748, function() local x = find(h, "Jump1_0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.0748, function() local x = find(h, "Jump1_1"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.0748, function() local x = find(h, "Jump1_1Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.1353, function() local x = find(h, "Jump2_0"); local P = {Vector3.new(-0.917, 0.36, -3.747), Vector3.new(-0.939, 0.36, -3.824)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1353, function() local x = find(h, "Jump2_0Glow"); local P = {Vector3.new(-0.917, 0.36, -3.747), Vector3.new(-0.939, 0.36, -3.824)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1353, function() local x = find(h, "Jump2_1"); local P = {Vector3.new(3.004, 0.354, -1.149), Vector3.new(3.084, 0.354, -1.151)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1353, function() local x = find(h, "Jump2_1Glow"); local P = {Vector3.new(3.004, 0.354, -1.149), Vector3.new(3.084, 0.354, -1.151)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2316, function() local x = find(h, "Jump2_0"); local P = {Vector3.new(-0.939, 0.309, -3.824), Vector3.new(-0.961, 0.309, -3.901)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2316, function() local x = find(h, "Jump2_0Glow"); local P = {Vector3.new(-0.939, 0.309, -3.824), Vector3.new(-0.961, 0.309, -3.901)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2316, function() local x = find(h, "Jump2_1"); local P = {Vector3.new(3.084, 0.303, -1.151), Vector3.new(3.163, 0.303, -1.152)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2316, function() local x = find(h, "Jump2_1Glow"); local P = {Vector3.new(3.084, 0.303, -1.151), Vector3.new(3.163, 0.303, -1.152)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5413, function() local x = find(h, "Jump2_0"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.5413, function() local x = find(h, "Jump2_0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.5413, function() local x = find(h, "Jump2_1"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.5413, function() local x = find(h, "Jump2_1Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.40 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M