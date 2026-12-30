-- GroundSlam: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "GroundSlam", DURATION = 6.292}
M.NEEDS = {textures = {"sim:beam_energy__vt", "sim:beam_paint__vt", "sim:bolt_2x2", "sim:crack_glow", "sim:crack_glow__em", "sim:fire_cel_4x4", "sim:flame_tongue", "sim:glow_falloff", "sim:glow_falloff__em", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:ring_paint_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle", "sim:stone_cel", "sim:stone_cel__em"}, meshes = {"sim:crater_rim", "sim:dome", "sim:of_bolt", "sim:of_gear_a", "sim:of_gear_b", "sim:plane", "sim:rock_0", "sim:rock_1", "sim:rock_2", "sim:rock_3", "sim:rock_4"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[GroundSlam] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[GroundSlam] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[GroundSlam] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[GroundSlam] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[GroundSlam] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  soft(I[1], "CFrame", CFrame.new(1.7, 8, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(6.8, 6.8, 6.8))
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
  soft(I[2], "Rate", 0)
  soft(I[2], "Rotation", NumberRange.new(90, 90))
  soft(I[2], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[2], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[2], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[2], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[2], "Speed", NumberRange.new(6.0203, 8.0271))
  soft(I[2], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[2].Texture = tex(assets, "sim:spark_needle")
  I[2].Rate = 0
  I[2].Parent = I[1]
  I[3] = Instance.new("Part"); I[3].Name = "Fall"
  I[3]:SetAttribute("SimPath", "Fall")
  soft(I[3], "CFrame", CFrame.new(1.73, 7.955, -2.184, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[3], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[3], "Transparency", 1)
  I[3].Anchored = true; I[3].CanCollide = false; I[3].CanQuery = false; I[3].CanTouch = false; I[3].CastShadow = false
  I[3].Parent = folder
  I[4] = Instance.new("Attachment"); I[4].Name = "T0"
  I[4]:SetAttribute("SimPath", "Fall.T0")
  soft(I[4], "CFrame", CFrame.new(0, 1.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[4].Parent = I[3]
  I[5] = Instance.new("Attachment"); I[5].Name = "T1"
  I[5]:SetAttribute("SimPath", "Fall.T1")
  soft(I[5], "CFrame", CFrame.new(0, -1.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[5].Parent = I[3]
  I[6] = Instance.new("Trail"); I[6].Name = "Trail"
  I[6]:SetAttribute("SimPath", "Fall.Trail")
  soft(I[6], "Brightness", 4)
  soft(I[6], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[6], "Enabled", true)
  soft(I[6], "FaceCamera", true)
  soft(I[6], "Lifetime", 0.266)
  soft(I[6], "LightEmission", 0.3)
  soft(I[6], "LightInfluence", 0)
  soft(I[6], "MinLength", 0.05)
  I[6].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[6], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[6], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[6].Parent = I[3]
  I[7] = Instance.new("Part"); I[7].Name = "Hit"
  I[7]:SetAttribute("SimPath", "Hit")
  soft(I[7], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[7], "Size", Vector3.new(2, 2, 2))
  soft(I[7], "Transparency", 1)
  soft(I[7], "Shape", Enum.PartType.Ball)
  I[7].Anchored = true; I[7].CanCollide = false; I[7].CanQuery = false; I[7].CanTouch = false; I[7].CastShadow = false
  I[7].Parent = folder
  I[8] = Instance.new("Attachment"); I[8].Name = "A"
  I[8]:SetAttribute("SimPath", "Hit.A")
  soft(I[8], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[8].Parent = I[7]
  I[9] = Instance.new("ParticleEmitter"); I[9].Name = "Flash"
  I[9]:SetAttribute("SimPath", "Hit.A.Flash")
  soft(I[9], "Brightness", 4)
  soft(I[9], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[9], "Enabled", true)
  soft(I[9], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[9], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[9], "FlipbookStartRandom", true)
  soft(I[9], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[9], "LightEmission", 1)
  soft(I[9], "LightInfluence", 0)
  soft(I[9], "Rate", 0)
  soft(I[9], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.125, 0), NumberSequenceKeypoint.new(1, 5.625, 0)}))
  soft(I[9], "Speed", NumberRange.new(0, 0))
  I[9].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[9], "ZOffset", 6)
  I[9].Rate = 0
  I[9].Parent = I[8]
  I[10] = Instance.new("ParticleEmitter"); I[10].Name = "Burst"
  I[10]:SetAttribute("SimPath", "Hit.A.Burst")
  soft(I[10], "Brightness", 8)
  soft(I[10], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[10], "Enabled", true)
  soft(I[10], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[10], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[10], "FlipbookBlendFrames", false)
  soft(I[10], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[10], "LightInfluence", 0)
  soft(I[10], "Rate", 0)
  soft(I[10], "Rotation", NumberRange.new(0, 360))
  soft(I[10], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.75, 0), NumberSequenceKeypoint.new(1, 9.375, 0)}))
  soft(I[10], "Speed", NumberRange.new(0, 0))
  I[10].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[10], "ZOffset", 3)
  I[10].Rate = 0
  I[10].Parent = I[8]
  I[11] = Instance.new("ParticleEmitter"); I[11].Name = "Dark"
  I[11]:SetAttribute("SimPath", "Hit.A.Dark")
  soft(I[11], "Brightness", 3)
  soft(I[11], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[11], "Enabled", true)
  soft(I[11], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[11], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[11], "FlipbookBlendFrames", false)
  soft(I[11], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[11], "LightInfluence", 0)
  soft(I[11], "Rate", 0)
  soft(I[11], "Rotation", NumberRange.new(0, 360))
  soft(I[11], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 5, 0), NumberSequenceKeypoint.new(1, 10.625, 0)}))
  soft(I[11], "Speed", NumberRange.new(0, 0))
  I[11].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[11], "ZOffset", 0.5)
  I[11].Rate = 0
  I[11].Parent = I[8]
  I[12] = Instance.new("ParticleEmitter"); I[12].Name = "Bolt"
  I[12]:SetAttribute("SimPath", "Hit.A.Bolt")
  soft(I[12], "Brightness", 6)
  soft(I[12], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[12], "Enabled", true)
  soft(I[12], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[12], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[12], "FlipbookStartRandom", true)
  soft(I[12], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[12], "LightEmission", 1)
  soft(I[12], "LightInfluence", 0)
  soft(I[12], "Rate", 0)
  soft(I[12], "Rotation", NumberRange.new(0, 360))
  soft(I[12], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.375, 1.25), NumberSequenceKeypoint.new(1, 7.5, 1.875)}))
  soft(I[12], "Speed", NumberRange.new(0, 0))
  I[12].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[12], "ZOffset", 4)
  I[12].Rate = 0
  I[12].Parent = I[8]
  I[13] = Instance.new("ParticleEmitter"); I[13].Name = "Needles"
  I[13]:SetAttribute("SimPath", "Hit.Needles")
  soft(I[13], "Brightness", 4.5)
  soft(I[13], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[13], "Drag", 3.689)
  soft(I[13], "Enabled", true)
  soft(I[13], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[13], "LightEmission", 0.5)
  soft(I[13], "LightInfluence", 0)
  soft(I[13], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[13], "Rate", 0)
  soft(I[13], "Rotation", NumberRange.new(90, 90))
  soft(I[13], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[13], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.5625, 0.5625), NumberSequenceKeypoint.new(0.6, 1.0625, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[13], "Speed", NumberRange.new(38.7339, 75.6233))
  soft(I[13], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[13].Texture = tex(assets, "sim:spark_needle")
  soft(I[13], "ZOffset", 2)
  I[13].Rate = 0
  I[13].Parent = I[7]
  I[14] = Instance.new("ParticleEmitter"); I[14].Name = "Fire"
  I[14]:SetAttribute("SimPath", "Hit.Fire")
  soft(I[14], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[14], "Brightness", 7)
  soft(I[14], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[14], "Drag", 2.951)
  soft(I[14], "Enabled", true)
  soft(I[14], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[14], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[14], "FlipbookBlendFrames", false)
  soft(I[14], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[14], "LightInfluence", 0)
  soft(I[14], "Rate", 0)
  soft(I[14], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[14], "Rotation", NumberRange.new(0, 360))
  soft(I[14], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[14], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.3, 3.125, 0.875), NumberSequenceKeypoint.new(1, 0.75, 0)}))
  soft(I[14], "Speed", NumberRange.new(8.3001, 22.1336))
  I[14].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[14], "ZOffset", 1.5)
  I[14].Rate = 0
  I[14].Parent = I[7]
  I[15] = Instance.new("ParticleEmitter"); I[15].Name = "Smoke"
  I[15]:SetAttribute("SimPath", "Hit.Smoke")
  soft(I[15], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[15], "Brightness", 3)
  soft(I[15], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[15], "Drag", 2.213)
  soft(I[15], "Enabled", true)
  soft(I[15], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[15], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[15], "FlipbookBlendFrames", false)
  soft(I[15], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[15], "LightInfluence", 0.1)
  soft(I[15], "Rate", 0)
  soft(I[15], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[15], "Rotation", NumberRange.new(0, 360))
  soft(I[15], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[15], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.25, 0), NumberSequenceKeypoint.new(1, 4.0625, 0.9375)}))
  soft(I[15], "Speed", NumberRange.new(5.5334, 13.8335))
  I[15].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[15], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[15], "ZOffset", -1)
  I[15].Rate = 0
  I[15].Parent = I[7]
  I[16] = Instance.new("Part"); I[16].Name = "HitSky"
  I[16]:SetAttribute("SimPath", "HitSky")
  soft(I[16], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[16], "Size", Vector3.new(1, 1, 1))
  soft(I[16], "Transparency", 1)
  I[16].Anchored = true; I[16].CanCollide = false; I[16].CanQuery = false; I[16].CanTouch = false; I[16].CastShadow = false
  I[16].Parent = folder
  I[17] = Instance.new("Attachment"); I[17].Name = "A"
  I[17]:SetAttribute("SimPath", "HitSky.A")
  soft(I[17], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[17].Parent = I[16]
  I[18] = Instance.new("ParticleEmitter"); I[18].Name = "Up"
  I[18]:SetAttribute("SimPath", "HitSky.A.Up")
  soft(I[18], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[18], "Brightness", 4)
  soft(I[18], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[18], "Drag", 1.623)
  soft(I[18], "Enabled", true)
  soft(I[18], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[18], "LightEmission", 1)
  soft(I[18], "LightInfluence", 0)
  soft(I[18], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[18], "Rate", 0)
  soft(I[18], "Rotation", NumberRange.new(90, 90))
  soft(I[18], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0.4), NumberSequenceKeypoint.new(0.4, 0.9375, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[18], "Speed", NumberRange.new(31.356, 68.2454))
  soft(I[18], "SpreadAngle", Vector2.new(40, 40))
  soft(I[18], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[18].Texture = tex(assets, "sim:spark_needle")
  soft(I[18], "ZOffset", 1)
  I[18].Rate = 0
  I[18].Parent = I[17]
  I[19] = Instance.new("ParticleEmitter"); I[19].Name = "Drops"
  I[19]:SetAttribute("SimPath", "HitSky.A.Drops")
  soft(I[19], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[19], "Brightness", 9)
  soft(I[19], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[19], "Drag", 0.738)
  soft(I[19], "Enabled", true)
  soft(I[19], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[19], "LightEmission", 1)
  soft(I[19], "LightInfluence", 0)
  soft(I[19], "Rate", 0)
  soft(I[19], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[19], "Speed", NumberRange.new(14.7558, 42.4228))
  soft(I[19], "SpreadAngle", Vector2.new(65, 65))
  I[19].Texture = tex(assets, "sim:glow_soft")
  I[19].Rate = 0
  I[19].Parent = I[17]
  I[20] = Instance.new("Part"); I[20].Name = "Pillar0"
  I[20]:SetAttribute("SimPath", "Pillar0")
  soft(I[20], "CFrame", CFrame.new(1, 0.2, -3.3, 0, -1, 0, 1, 0, 0, 0, 0, 1))
  soft(I[20], "Size", Vector3.new(1, 1, 1))
  soft(I[20], "Transparency", 1)
  I[20].Anchored = true; I[20].CanCollide = false; I[20].CanQuery = false; I[20].CanTouch = false; I[20].CastShadow = false
  I[20].Parent = folder
  I[21] = Instance.new("Attachment"); I[21].Name = "A"
  I[21]:SetAttribute("SimPath", "Pillar0.A")
  soft(I[21], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[21].Parent = I[20]
  I[22] = Instance.new("Part"); I[22].Name = "Pillar1"
  I[22]:SetAttribute("SimPath", "Pillar1")
  soft(I[22], "CFrame", CFrame.new(1, 22.2, -3.3, 0, -1, 0, 1, 0, 0, 0, 0, 1))
  soft(I[22], "Size", Vector3.new(1, 1, 1))
  soft(I[22], "Transparency", 1)
  I[22].Anchored = true; I[22].CanCollide = false; I[22].CanQuery = false; I[22].CanTouch = false; I[22].CastShadow = false
  I[22].Parent = folder
  I[23] = Instance.new("Attachment"); I[23].Name = "A"
  I[23]:SetAttribute("SimPath", "Pillar1.A")
  soft(I[23], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[23].Parent = I[22]
  I[24] = Instance.new("Beam"); I[24].Name = "PillarOut"
  I[24]:SetAttribute("SimPath", "PillarOut")
  soft(I[24], "Brightness", 4)
  soft(I[24], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[24], "Enabled", false)
  soft(I[24], "FaceCamera", true)
  soft(I[24], "LightEmission", 0.2)
  soft(I[24], "LightInfluence", 0)
  soft(I[24], "Segments", 24)
  I[24].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[24], "TextureLength", 9)
  soft(I[24], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[24], "TextureSpeed", 5)
  soft(I[24], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[24], "Width0", 2.52)
  soft(I[24], "Width1", 0.1)
  I[24].Parent = folder
  I[25] = Instance.new("Beam"); I[25].Name = "PillarMid"
  I[25]:SetAttribute("SimPath", "PillarMid")
  soft(I[25], "Brightness", 4)
  soft(I[25], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[25], "Enabled", false)
  soft(I[25], "FaceCamera", true)
  soft(I[25], "LightEmission", 0.3)
  soft(I[25], "LightInfluence", 0)
  soft(I[25], "Segments", 24)
  I[25].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[25], "TextureLength", 9)
  soft(I[25], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[25], "TextureSpeed", 5)
  soft(I[25], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[25], "Width0", 1.4112)
  soft(I[25], "Width1", 0.1)
  I[25].Parent = folder
  I[26] = Instance.new("Beam"); I[26].Name = "PillarCore"
  I[26]:SetAttribute("SimPath", "PillarCore")
  soft(I[26], "Brightness", 4)
  soft(I[26], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[26], "Enabled", false)
  soft(I[26], "FaceCamera", true)
  soft(I[26], "LightEmission", 1)
  soft(I[26], "LightInfluence", 0)
  soft(I[26], "Segments", 24)
  I[26].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[26], "TextureLength", 9)
  soft(I[26], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[26], "TextureSpeed", 5)
  soft(I[26], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[26], "Width0", 0.504)
  soft(I[26], "Width1", 0.1)
  I[26].Parent = folder
  I[27] = Instance.new("Part"); I[27].Name = "Floor"
  I[27]:SetAttribute("SimPath", "Floor")
  soft(I[27], "CFrame", CFrame.new(1, 0.45, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[27], "Size", Vector3.new(4.32, 0.1, 4.32))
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
  soft(I[29], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.6, 0), NumberSequenceKeypoint.new(1, 18, 0)}))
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
  soft(I[30], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.6, 0), NumberSequenceKeypoint.new(1, 14.04, 0)}))
  soft(I[30], "Speed", NumberRange.new(0.0074, 0.0074))
  I[30].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[30], "ZOffset", 0.25)
  I[30].Rate = 0
  I[30].Parent = I[28]
  I[31] = Instance.new("ParticleEmitter"); I[31].Name = "Ring2"
  I[31]:SetAttribute("SimPath", "Floor.A.Ring2")
  soft(I[31], "Brightness", 5)
  soft(I[31], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[31], "Enabled", true)
  soft(I[31], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[31], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[31], "FlipbookBlendFrames", false)
  soft(I[31], "Lifetime", NumberRange.new(0.93, 0.93))
  soft(I[31], "LightEmission", 0.2)
  soft(I[31], "LightInfluence", 0)
  soft(I[31], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[31], "Rate", 0)
  soft(I[31], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.6, 0), NumberSequenceKeypoint.new(1, 10.08, 0)}))
  soft(I[31], "Speed", NumberRange.new(0.0074, 0.0074))
  I[31].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[31], "ZOffset", 0.2)
  I[31].Rate = 0
  I[31].Parent = I[28]
  I[32] = Instance.new("ParticleEmitter"); I[32].Name = "Race"
  I[32]:SetAttribute("SimPath", "Floor.Race")
  soft(I[32], "Brightness", 4)
  soft(I[32], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[32], "Drag", 3.689)
  soft(I[32], "Enabled", true)
  soft(I[32], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[32], "LightEmission", 0.6)
  soft(I[32], "LightInfluence", 0)
  soft(I[32], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[32], "Rate", 0)
  soft(I[32], "Rotation", NumberRange.new(90, 90))
  soft(I[32], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[32], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[32], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.304, 0.864), NumberSequenceKeypoint.new(0.5, 1.728, 0.576), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[32], "Speed", NumberRange.new(31.8724, 70.1194))
  soft(I[32], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[32].Texture = tex(assets, "sim:spark_needle")
  I[32].Rate = 0
  I[32].Parent = I[27]
  I[33] = Instance.new("Part"); I[33].Name = "FloorDust"
  I[33]:SetAttribute("SimPath", "FloorDust")
  soft(I[33], "CFrame", CFrame.new(1, 2.94, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[33], "Size", Vector3.new(5.76, 0.5, 5.76))
  soft(I[33], "Transparency", 1)
  I[33].Anchored = true; I[33].CanCollide = false; I[33].CanQuery = false; I[33].CanTouch = false; I[33].CastShadow = false
  I[33].Parent = folder
  I[34] = Instance.new("ParticleEmitter"); I[34].Name = "Puffs"
  I[34]:SetAttribute("SimPath", "FloorDust.Puffs")
  soft(I[34], "Brightness", 4)
  soft(I[34], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[34], "Drag", 2.213)
  soft(I[34], "Enabled", true)
  soft(I[34], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[34], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[34], "FlipbookBlendFrames", false)
  soft(I[34], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[34], "LightInfluence", 0.2)
  soft(I[34], "Rate", 0)
  soft(I[34], "Rotation", NumberRange.new(0, 360))
  soft(I[34], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[34], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[34], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.008, 0.288), NumberSequenceKeypoint.new(1, 2.736, 0.576)}))
  soft(I[34], "Speed", NumberRange.new(14.8738, 29.7476))
  I[34].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[34], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[34].Rate = 0
  I[34].Parent = I[33]
  I[35] = meshPart(assets, "sim:dome"); I[35].Name = "FloorDome"
  I[35]:SetAttribute("SimPath", "FloorDome")
  soft(I[35], "CFrame", CFrame.new(1, 0.1, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[35], "Size", Vector3.new(2, 1, 2))
  soft(I[35], "Color", Color3.new(1, 1, 1))
  soft(I[35], "Material", Enum.Material.SmoothPlastic)
  soft(I[35], "Transparency", 1)
  pcall(function() I[35].DoubleSided = true end)
  I[35].Anchored = true; I[35].CanCollide = false; I[35].CanQuery = false; I[35].CanTouch = false; I[35].CastShadow = false
  I[35].Parent = folder
  I[36] = Instance.new("SurfaceAppearance"); I[36].Name = "Look"
  I[36]:SetAttribute("SimPath", "FloorDome.Look")
  soft(I[36], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[36], "Color", Color3.new(1, 0.62, 0.12))
  I[36].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[36], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[36], "EmissiveStrength", 2.5)
  soft(I[36], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[36].Parent = I[35]
  I[37] = meshPart(assets, "sim:dome"); I[37].Name = "FloorShell"
  I[37]:SetAttribute("SimPath", "FloorShell")
  soft(I[37], "CFrame", CFrame.new(1, 0.1, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[37], "Size", Vector3.new(2, 1, 2))
  soft(I[37], "Color", Color3.new(0.75, 0.2, 0.01))
  soft(I[37], "Material", Enum.Material.Neon)
  soft(I[37], "Transparency", 1)
  pcall(function() I[37].DoubleSided = true end)
  I[37].Anchored = true; I[37].CanCollide = false; I[37].CanQuery = false; I[37].CanTouch = false; I[37].CastShadow = false
  I[37].Parent = folder
  I[38] = meshPart(assets, "sim:plane"); I[38].Name = "ScarCrack0"
  I[38]:SetAttribute("SimPath", "ScarCrack0")
  soft(I[38], "CFrame", CFrame.new(1, 0.24, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[38], "Size", Vector3.new(8.5, 0.05, 8.5))
  soft(I[38], "Color", Color3.new(1, 1, 1))
  soft(I[38], "Material", Enum.Material.SmoothPlastic)
  soft(I[38], "Transparency", 1)
  pcall(function() I[38].DoubleSided = true end)
  I[38].Anchored = true; I[38].CanCollide = false; I[38].CanQuery = false; I[38].CanTouch = false; I[38].CastShadow = false
  I[38].Parent = folder
  I[39] = Instance.new("SurfaceAppearance"); I[39].Name = "Look"
  I[39]:SetAttribute("SimPath", "ScarCrack0.Look")
  soft(I[39], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[39], "Color", Color3.new(1, 0.33, 0.03))
  I[39].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[39], tex(assets, "sim:crack_glow__em"))
  soft(I[39], "EmissiveStrength", 3.5)
  soft(I[39], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[39].Parent = I[38]
  I[40] = meshPart(assets, "sim:plane"); I[40].Name = "ScarCrack1"
  I[40]:SetAttribute("SimPath", "ScarCrack1")
  soft(I[40], "CFrame", CFrame.new(1, 0.26, -3.3, 0.225, 0, 0.9744, 0, 1, 0, -0.9744, 0, 0.225))
  soft(I[40], "Size", Vector3.new(6.12, 0.05, 6.12))
  soft(I[40], "Color", Color3.new(1, 1, 1))
  soft(I[40], "Material", Enum.Material.SmoothPlastic)
  soft(I[40], "Transparency", 1)
  pcall(function() I[40].DoubleSided = true end)
  I[40].Anchored = true; I[40].CanCollide = false; I[40].CanQuery = false; I[40].CanTouch = false; I[40].CastShadow = false
  I[40].Parent = folder
  I[41] = Instance.new("SurfaceAppearance"); I[41].Name = "Look"
  I[41]:SetAttribute("SimPath", "ScarCrack1.Look")
  soft(I[41], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[41], "Color", Color3.new(1, 0.33, 0.03))
  I[41].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[41], tex(assets, "sim:crack_glow__em"))
  soft(I[41], "EmissiveStrength", 3.5)
  soft(I[41], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[41].Parent = I[40]
  I[42] = meshPart(assets, "sim:plane"); I[42].Name = "ScarCrack2"
  I[42]:SetAttribute("SimPath", "ScarCrack2")
  soft(I[42], "CFrame", CFrame.new(1, 0.28, -3.3, -0.8988, 0, 0.4384, 0, 1, 0, -0.4384, 0, -0.8988))
  soft(I[42], "Size", Vector3.new(4.25, 0.05, 4.25))
  soft(I[42], "Color", Color3.new(1, 1, 1))
  soft(I[42], "Material", Enum.Material.SmoothPlastic)
  soft(I[42], "Transparency", 1)
  pcall(function() I[42].DoubleSided = true end)
  I[42].Anchored = true; I[42].CanCollide = false; I[42].CanQuery = false; I[42].CanTouch = false; I[42].CastShadow = false
  I[42].Parent = folder
  I[43] = Instance.new("SurfaceAppearance"); I[43].Name = "Look"
  I[43]:SetAttribute("SimPath", "ScarCrack2.Look")
  soft(I[43], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[43], "Color", Color3.new(1, 0.62, 0.12))
  I[43].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[43], tex(assets, "sim:crack_glow__em"))
  soft(I[43], "EmissiveStrength", 4)
  soft(I[43], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[43].Parent = I[42]
  I[44] = meshPart(assets, "sim:plane"); I[44].Name = "ScarCrack3"
  I[44]:SetAttribute("SimPath", "ScarCrack3")
  soft(I[44], "CFrame", CFrame.new(1, 0.31, -3.3, -0.6293, 0, -0.7771, 0, 1, 0, 0.7771, 0, -0.6293))
  soft(I[44], "Size", Vector3.new(8.075, 0.05, 8.075))
  soft(I[44], "Color", Color3.new(1, 1, 1))
  soft(I[44], "Material", Enum.Material.SmoothPlastic)
  soft(I[44], "Transparency", 1)
  pcall(function() I[44].DoubleSided = true end)
  I[44].Anchored = true; I[44].CanCollide = false; I[44].CanQuery = false; I[44].CanTouch = false; I[44].CastShadow = false
  I[44].Parent = folder
  I[45] = Instance.new("SurfaceAppearance"); I[45].Name = "Look"
  I[45]:SetAttribute("SimPath", "ScarCrack3.Look")
  soft(I[45], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[45], "Color", Color3.new(1, 0.33, 0.03))
  I[45].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[45], tex(assets, "sim:glow_falloff__em"))
  soft(I[45], "EmissiveStrength", 1.6)
  soft(I[45], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[45].Parent = I[44]
  I[46] = meshPart(assets, "sim:crater_rim"); I[46].Name = "ScarRim"
  I[46]:SetAttribute("SimPath", "ScarRim")
  soft(I[46], "CFrame", CFrame.new(1.0387, 0, -3.3421, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907))
  soft(I[46], "Size", Vector3.new(7.0036, 0.05, 7.2758))
  soft(I[46], "Color", Color3.new(1, 1, 1))
  soft(I[46], "Material", Enum.Material.SmoothPlastic)
  soft(I[46], "Transparency", 1)
  pcall(function() I[46].DoubleSided = true end)
  I[46].Anchored = true; I[46].CanCollide = false; I[46].CanQuery = false; I[46].CanTouch = false; I[46].CastShadow = false
  I[46].Parent = folder
  I[47] = Instance.new("SurfaceAppearance"); I[47].Name = "Look"
  I[47]:SetAttribute("SimPath", "ScarRim.Look")
  soft(I[47], "Color", Color3.new(0.5, 0.44, 0.4))
  I[47].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[47], tex(assets, "sim:stone_cel__em"))
  soft(I[47], "EmissiveStrength", 0.3)
  soft(I[47], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[47].Parent = I[46]
  I[48] = meshPart(assets, "sim:rock_4"); I[48].Name = "ScarChip0"
  I[48]:SetAttribute("SimPath", "ScarChip0")
  soft(I[48], "CFrame", CFrame.new(0.5238, 1.0376, -3.714, -0.8149, 0, 0.5797, 0.2353, 0.9139, 0.3307, -0.5298, 0.4059, -0.7447))
  soft(I[48], "Size", Vector3.new(1.0478, 0.9042, 0.8627))
  soft(I[48], "Color", Color3.new(1, 1, 1))
  soft(I[48], "Material", Enum.Material.SmoothPlastic)
  soft(I[48], "Transparency", 1)
  pcall(function() I[48].DoubleSided = true end)
  I[48].Anchored = true; I[48].CanCollide = false; I[48].CanQuery = false; I[48].CanTouch = false; I[48].CastShadow = false
  I[48].Parent = folder
  I[49] = Instance.new("SurfaceAppearance"); I[49].Name = "Look"
  I[49]:SetAttribute("SimPath", "ScarChip0.Look")
  soft(I[49], "Color", Color3.new(0.5397, 0.462, 0.4165))
  I[49].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[49], tex(assets, "sim:stone_cel__em"))
  soft(I[49], "EmissiveStrength", 0.25)
  soft(I[49], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[49].Parent = I[48]
  I[50] = Instance.new("ParticleEmitter"); I[50].Name = "Tail"
  I[50]:SetAttribute("SimPath", "ScarChip0.Tail")
  soft(I[50], "Brightness", 8)
  soft(I[50], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[50], "Enabled", true)
  soft(I[50], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[50], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[50], "FlipbookBlendFrames", false)
  soft(I[50], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[50], "LightEmission", 0.3)
  soft(I[50], "LightInfluence", 0)
  soft(I[50], "Rate", 0)
  soft(I[50], "Rotation", NumberRange.new(0, 360))
  soft(I[50], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9208, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[50], "Speed", NumberRange.new(0, 0))
  I[50].Texture = tex(assets, "sim:fire_cel_4x4")
  I[50].Rate = 0
  I[50].Parent = I[48]
  I[51] = meshPart(assets, "sim:rock_0"); I[51].Name = "ScarChip1"
  I[51]:SetAttribute("SimPath", "ScarChip1")
  soft(I[51], "CFrame", CFrame.new(1.3605, 0.9161, -3.5282, -0.1135, 0, -0.9935, 0.7112, -0.6983, -0.0813, -0.6938, -0.7158, 0.0793))
  soft(I[51], "Size", Vector3.new(2.1295, 1.6844, 1.9974))
  soft(I[51], "Color", Color3.new(1, 1, 1))
  soft(I[51], "Material", Enum.Material.SmoothPlastic)
  soft(I[51], "Transparency", 1)
  pcall(function() I[51].DoubleSided = true end)
  I[51].Anchored = true; I[51].CanCollide = false; I[51].CanQuery = false; I[51].CanTouch = false; I[51].CastShadow = false
  I[51].Parent = folder
  I[52] = Instance.new("SurfaceAppearance"); I[52].Name = "Look"
  I[52]:SetAttribute("SimPath", "ScarChip1.Look")
  soft(I[52], "Color", Color3.new(0.5318, 0.4708, 0.3487))
  I[52].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[52], tex(assets, "sim:stone_cel__em"))
  soft(I[52], "EmissiveStrength", 0.25)
  soft(I[52], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[52].Parent = I[51]
  I[53] = meshPart(assets, "sim:rock_1"); I[53].Name = "ScarChip2"
  I[53]:SetAttribute("SimPath", "ScarChip2")
  soft(I[53], "CFrame", CFrame.new(0.7603, 1.3453, -3.2132, 0.5778, 0, -0.8162, 0.55, 0.7389, 0.3894, 0.603, -0.6739, 0.4269))
  soft(I[53], "Size", Vector3.new(1.9901, 0.9645, 1.2191))
  soft(I[53], "Color", Color3.new(1, 1, 1))
  soft(I[53], "Material", Enum.Material.SmoothPlastic)
  soft(I[53], "Transparency", 1)
  pcall(function() I[53].DoubleSided = true end)
  I[53].Anchored = true; I[53].CanCollide = false; I[53].CanQuery = false; I[53].CanTouch = false; I[53].CastShadow = false
  I[53].Parent = folder
  I[54] = Instance.new("SurfaceAppearance"); I[54].Name = "Look"
  I[54]:SetAttribute("SimPath", "ScarChip2.Look")
  soft(I[54], "Color", Color3.new(0.4885, 0.4195, 0.3999))
  I[54].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[54], tex(assets, "sim:stone_cel__em"))
  soft(I[54], "EmissiveStrength", 0.25)
  soft(I[54], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[54].Parent = I[53]
  I[55] = Instance.new("ParticleEmitter"); I[55].Name = "Tail"
  I[55]:SetAttribute("SimPath", "ScarChip2.Tail")
  soft(I[55], "Brightness", 8)
  soft(I[55], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[55], "Enabled", true)
  soft(I[55], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[55], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[55], "FlipbookBlendFrames", false)
  soft(I[55], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[55], "LightEmission", 0.3)
  soft(I[55], "LightInfluence", 0)
  soft(I[55], "Rate", 0)
  soft(I[55], "Rotation", NumberRange.new(0, 360))
  soft(I[55], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9208, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[55], "Speed", NumberRange.new(0, 0))
  I[55].Texture = tex(assets, "sim:fire_cel_4x4")
  I[55].Rate = 0
  I[55].Parent = I[53]
  I[56] = meshPart(assets, "sim:rock_2"); I[56].Name = "ScarChip3"
  I[56]:SetAttribute("SimPath", "ScarChip3")
  soft(I[56], "CFrame", CFrame.new(0.9655, 1.0057, -2.7033, -0.8536, 0, 0.5209, 0.4908, 0.3353, 0.8042, -0.1747, 0.9421, -0.2863))
  soft(I[56], "Size", Vector3.new(1.2945, 1.663, 1.8293))
  soft(I[56], "Color", Color3.new(1, 1, 1))
  soft(I[56], "Material", Enum.Material.SmoothPlastic)
  soft(I[56], "Transparency", 1)
  pcall(function() I[56].DoubleSided = true end)
  I[56].Anchored = true; I[56].CanCollide = false; I[56].CanQuery = false; I[56].CanTouch = false; I[56].CastShadow = false
  I[56].Parent = folder
  I[57] = Instance.new("SurfaceAppearance"); I[57].Name = "Look"
  I[57]:SetAttribute("SimPath", "ScarChip3.Look")
  soft(I[57], "Color", Color3.new(0.4503, 0.4436, 0.3676))
  I[57].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[57], tex(assets, "sim:stone_cel__em"))
  soft(I[57], "EmissiveStrength", 0.25)
  soft(I[57], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[57].Parent = I[56]
  I[58] = meshPart(assets, "sim:rock_3"); I[58].Name = "ScarChip4"
  I[58]:SetAttribute("SimPath", "ScarChip4")
  soft(I[58], "CFrame", CFrame.new(1.1385, 0.9425, -3.5027, -0.967, 0, 0.2547, 0.2287, 0.4397, 0.8685, -0.112, 0.8981, -0.4252))
  soft(I[58], "Size", Vector3.new(2.6628, 0.9043, 2.4287))
  soft(I[58], "Color", Color3.new(1, 1, 1))
  soft(I[58], "Material", Enum.Material.SmoothPlastic)
  soft(I[58], "Transparency", 1)
  pcall(function() I[58].DoubleSided = true end)
  I[58].Anchored = true; I[58].CanCollide = false; I[58].CanQuery = false; I[58].CanTouch = false; I[58].CastShadow = false
  I[58].Parent = folder
  I[59] = Instance.new("SurfaceAppearance"); I[59].Name = "Look"
  I[59]:SetAttribute("SimPath", "ScarChip4.Look")
  soft(I[59], "Color", Color3.new(0.4304, 0.4507, 0.4296))
  I[59].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[59], tex(assets, "sim:stone_cel__em"))
  soft(I[59], "EmissiveStrength", 0.25)
  soft(I[59], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[59].Parent = I[58]
  I[60] = Instance.new("ParticleEmitter"); I[60].Name = "Tail"
  I[60]:SetAttribute("SimPath", "ScarChip4.Tail")
  soft(I[60], "Brightness", 8)
  soft(I[60], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[60], "Enabled", true)
  soft(I[60], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[60], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[60], "FlipbookBlendFrames", false)
  soft(I[60], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[60], "LightEmission", 0.3)
  soft(I[60], "LightInfluence", 0)
  soft(I[60], "Rate", 0)
  soft(I[60], "Rotation", NumberRange.new(0, 360))
  soft(I[60], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9208, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[60], "Speed", NumberRange.new(0, 0))
  I[60].Texture = tex(assets, "sim:fire_cel_4x4")
  I[60].Rate = 0
  I[60].Parent = I[58]
  I[61] = meshPart(assets, "sim:rock_4"); I[61].Name = "ScarChip5"
  I[61]:SetAttribute("SimPath", "ScarChip5")
  soft(I[61], "CFrame", CFrame.new(1.1446, 1.2908, -3.5479, -0.939, 0, 0.3438, 0.3208, 0.3598, 0.8761, -0.1237, 0.933, -0.3379))
  soft(I[61], "Size", Vector3.new(1.9522, 1.6847, 1.6073))
  soft(I[61], "Color", Color3.new(1, 1, 1))
  soft(I[61], "Material", Enum.Material.SmoothPlastic)
  soft(I[61], "Transparency", 1)
  pcall(function() I[61].DoubleSided = true end)
  I[61].Anchored = true; I[61].CanCollide = false; I[61].CanQuery = false; I[61].CanTouch = false; I[61].CastShadow = false
  I[61].Parent = folder
  I[62] = Instance.new("SurfaceAppearance"); I[62].Name = "Look"
  I[62]:SetAttribute("SimPath", "ScarChip5.Look")
  soft(I[62], "Color", Color3.new(0.4421, 0.416, 0.4362))
  I[62].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[62], tex(assets, "sim:stone_cel__em"))
  soft(I[62], "EmissiveStrength", 0.25)
  soft(I[62], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[62].Parent = I[61]
  I[63] = meshPart(assets, "sim:rock_0"); I[63].Name = "ScarChip6"
  I[63]:SetAttribute("SimPath", "ScarChip6")
  soft(I[63], "CFrame", CFrame.new(0.9087, 0.9248, -3.8288, 0.4891, 0, 0.8723, 0.2969, 0.9403, -0.1664, -0.8202, 0.3403, 0.4599))
  soft(I[63], "Size", Vector3.new(2.3978, 1.8966, 2.249))
  soft(I[63], "Color", Color3.new(1, 1, 1))
  soft(I[63], "Material", Enum.Material.SmoothPlastic)
  soft(I[63], "Transparency", 1)
  pcall(function() I[63].DoubleSided = true end)
  I[63].Anchored = true; I[63].CanCollide = false; I[63].CanQuery = false; I[63].CanTouch = false; I[63].CastShadow = false
  I[63].Parent = folder
  I[64] = Instance.new("SurfaceAppearance"); I[64].Name = "Look"
  I[64]:SetAttribute("SimPath", "ScarChip6.Look")
  soft(I[64], "Color", Color3.new(0.5096, 0.3905, 0.3441))
  I[64].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[64], tex(assets, "sim:stone_cel__em"))
  soft(I[64], "EmissiveStrength", 0.25)
  soft(I[64], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[64].Parent = I[63]
  I[65] = Instance.new("ParticleEmitter"); I[65].Name = "Tail"
  I[65]:SetAttribute("SimPath", "ScarChip6.Tail")
  soft(I[65], "Brightness", 8)
  soft(I[65], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[65], "Enabled", true)
  soft(I[65], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[65], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[65], "FlipbookBlendFrames", false)
  soft(I[65], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[65], "LightEmission", 0.3)
  soft(I[65], "LightInfluence", 0)
  soft(I[65], "Rate", 0)
  soft(I[65], "Rotation", NumberRange.new(0, 360))
  soft(I[65], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9208, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[65], "Speed", NumberRange.new(0, 0))
  I[65].Texture = tex(assets, "sim:fire_cel_4x4")
  I[65].Rate = 0
  I[65].Parent = I[63]
  I[66] = meshPart(assets, "sim:rock_1"); I[66].Name = "ScarChip7"
  I[66]:SetAttribute("SimPath", "ScarChip7")
  soft(I[66], "CFrame", CFrame.new(0.6902, 1.0464, -3.8558, 0.0089, 0, 1, 0.475, -0.88, -0.0042, 0.8799, 0.475, -0.0078))
  soft(I[66], "Size", Vector3.new(1.8672, 0.9049, 1.1437))
  soft(I[66], "Color", Color3.new(1, 1, 1))
  soft(I[66], "Material", Enum.Material.SmoothPlastic)
  soft(I[66], "Transparency", 1)
  pcall(function() I[66].DoubleSided = true end)
  I[66].Anchored = true; I[66].CanCollide = false; I[66].CanQuery = false; I[66].CanTouch = false; I[66].CastShadow = false
  I[66].Parent = folder
  I[67] = Instance.new("SurfaceAppearance"); I[67].Name = "Look"
  I[67]:SetAttribute("SimPath", "ScarChip7.Look")
  soft(I[67], "Color", Color3.new(0.5362, 0.4654, 0.3899))
  I[67].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[67], tex(assets, "sim:stone_cel__em"))
  soft(I[67], "EmissiveStrength", 0.25)
  soft(I[67], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[67].Parent = I[66]
  I[68] = meshPart(assets, "sim:rock_2"); I[68].Name = "ScarChip8"
  I[68]:SetAttribute("SimPath", "ScarChip8")
  soft(I[68], "CFrame", CFrame.new(1.0784, 1.3943, -3.4164, -0.5674, 0, -0.8234, 0.48, 0.8125, -0.3308, 0.6691, -0.5829, -0.461))
  soft(I[68], "Size", Vector3.new(1.7501, 2.2482, 2.4731))
  soft(I[68], "Color", Color3.new(1, 1, 1))
  soft(I[68], "Material", Enum.Material.SmoothPlastic)
  soft(I[68], "Transparency", 1)
  pcall(function() I[68].DoubleSided = true end)
  I[68].Anchored = true; I[68].CanCollide = false; I[68].CanQuery = false; I[68].CanTouch = false; I[68].CastShadow = false
  I[68].Parent = folder
  I[69] = Instance.new("SurfaceAppearance"); I[69].Name = "Look"
  I[69]:SetAttribute("SimPath", "ScarChip8.Look")
  soft(I[69], "Color", Color3.new(0.5239, 0.4559, 0.3894))
  I[69].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[69], tex(assets, "sim:stone_cel__em"))
  soft(I[69], "EmissiveStrength", 0.25)
  soft(I[69], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[69].Parent = I[68]
  I[70] = Instance.new("ParticleEmitter"); I[70].Name = "Tail"
  I[70]:SetAttribute("SimPath", "ScarChip8.Tail")
  soft(I[70], "Brightness", 8)
  soft(I[70], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[70], "Enabled", true)
  soft(I[70], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[70], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[70], "FlipbookBlendFrames", false)
  soft(I[70], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[70], "LightEmission", 0.3)
  soft(I[70], "LightInfluence", 0)
  soft(I[70], "Rate", 0)
  soft(I[70], "Rotation", NumberRange.new(0, 360))
  soft(I[70], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9208, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[70], "Speed", NumberRange.new(0, 0))
  I[70].Texture = tex(assets, "sim:fire_cel_4x4")
  I[70].Rate = 0
  I[70].Parent = I[68]
  I[71] = meshPart(assets, "sim:rock_3"); I[71].Name = "ScarChip9"
  I[71]:SetAttribute("SimPath", "ScarChip9")
  soft(I[71], "CFrame", CFrame.new(1.3778, 1.1168, -3.1143, -0.1147, 0, 0.9934, -0.9141, -0.3916, -0.1056, 0.389, -0.9201, 0.0449))
  soft(I[71], "Size", Vector3.new(2.4206, 0.822, 2.2078))
  soft(I[71], "Color", Color3.new(1, 1, 1))
  soft(I[71], "Material", Enum.Material.SmoothPlastic)
  soft(I[71], "Transparency", 1)
  pcall(function() I[71].DoubleSided = true end)
  I[71].Anchored = true; I[71].CanCollide = false; I[71].CanQuery = false; I[71].CanTouch = false; I[71].CastShadow = false
  I[71].Parent = folder
  I[72] = Instance.new("SurfaceAppearance"); I[72].Name = "Look"
  I[72]:SetAttribute("SimPath", "ScarChip9.Look")
  soft(I[72], "Color", Color3.new(0.5403, 0.4792, 0.3474))
  I[72].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[72], tex(assets, "sim:stone_cel__em"))
  soft(I[72], "EmissiveStrength", 0.25)
  soft(I[72], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[72].Parent = I[71]
  I[73] = meshPart(assets, "sim:rock_4"); I[73].Name = "ScarChip10"
  I[73]:SetAttribute("SimPath", "ScarChip10")
  soft(I[73], "CFrame", CFrame.new(0.6007, 1.1811, -3.217, 0.898, 0, -0.44, 0.4399, -0.022, 0.8978, -0.0097, -0.9998, -0.0198))
  soft(I[73], "Size", Vector3.new(0.8233, 0.7105, 0.6778))
  soft(I[73], "Color", Color3.new(1, 1, 1))
  soft(I[73], "Material", Enum.Material.SmoothPlastic)
  soft(I[73], "Transparency", 1)
  pcall(function() I[73].DoubleSided = true end)
  I[73].Anchored = true; I[73].CanCollide = false; I[73].CanQuery = false; I[73].CanTouch = false; I[73].CastShadow = false
  I[73].Parent = folder
  I[74] = Instance.new("SurfaceAppearance"); I[74].Name = "Look"
  I[74]:SetAttribute("SimPath", "ScarChip10.Look")
  soft(I[74], "Color", Color3.new(0.4523, 0.3744, 0.4322))
  I[74].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[74], tex(assets, "sim:stone_cel__em"))
  soft(I[74], "EmissiveStrength", 0.25)
  soft(I[74], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[74].Parent = I[73]
  I[75] = Instance.new("ParticleEmitter"); I[75].Name = "Tail"
  I[75]:SetAttribute("SimPath", "ScarChip10.Tail")
  soft(I[75], "Brightness", 8)
  soft(I[75], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[75], "Enabled", true)
  soft(I[75], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[75], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[75], "FlipbookBlendFrames", false)
  soft(I[75], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[75], "LightEmission", 0.3)
  soft(I[75], "LightInfluence", 0)
  soft(I[75], "Rate", 0)
  soft(I[75], "Rotation", NumberRange.new(0, 360))
  soft(I[75], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9208, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[75], "Speed", NumberRange.new(0, 0))
  I[75].Texture = tex(assets, "sim:fire_cel_4x4")
  I[75].Rate = 0
  I[75].Parent = I[73]
  I[76] = meshPart(assets, "sim:rock_0"); I[76].Name = "ScarChip11"
  I[76]:SetAttribute("SimPath", "ScarChip11")
  soft(I[76], "CFrame", CFrame.new(1.2058, 0.9984, -2.8299, -0.984, 0, 0.1781, -0.1761, 0.1476, -0.9732, -0.0263, -0.9891, -0.1452))
  soft(I[76], "Size", Vector3.new(1.2027, 0.9513, 1.1281))
  soft(I[76], "Color", Color3.new(1, 1, 1))
  soft(I[76], "Material", Enum.Material.SmoothPlastic)
  soft(I[76], "Transparency", 1)
  pcall(function() I[76].DoubleSided = true end)
  I[76].Anchored = true; I[76].CanCollide = false; I[76].CanQuery = false; I[76].CanTouch = false; I[76].CastShadow = false
  I[76].Parent = folder
  I[77] = Instance.new("SurfaceAppearance"); I[77].Name = "Look"
  I[77]:SetAttribute("SimPath", "ScarChip11.Look")
  soft(I[77], "Color", Color3.new(0.4908, 0.3769, 0.3434))
  I[77].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[77], tex(assets, "sim:stone_cel__em"))
  soft(I[77], "EmissiveStrength", 0.25)
  soft(I[77], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[77].Parent = I[76]
  I[78] = meshPart(assets, "sim:rock_1"); I[78].Name = "ScarChip12"
  I[78]:SetAttribute("SimPath", "ScarChip12")
  soft(I[78], "CFrame", CFrame.new(1.4052, 1.2965, -3.7978, -0.7339, 0, 0.6792, -0.1828, -0.9631, -0.1976, 0.6542, -0.2692, 0.7068))
  soft(I[78], "Size", Vector3.new(1.045, 0.5065, 0.6401))
  soft(I[78], "Color", Color3.new(1, 1, 1))
  soft(I[78], "Material", Enum.Material.SmoothPlastic)
  soft(I[78], "Transparency", 1)
  pcall(function() I[78].DoubleSided = true end)
  I[78].Anchored = true; I[78].CanCollide = false; I[78].CanQuery = false; I[78].CanTouch = false; I[78].CastShadow = false
  I[78].Parent = folder
  I[79] = Instance.new("SurfaceAppearance"); I[79].Name = "Look"
  I[79]:SetAttribute("SimPath", "ScarChip12.Look")
  soft(I[79], "Color", Color3.new(0.5234, 0.4082, 0.3634))
  I[79].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[79], tex(assets, "sim:stone_cel__em"))
  soft(I[79], "EmissiveStrength", 0.25)
  soft(I[79], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[79].Parent = I[78]
  I[80] = Instance.new("ParticleEmitter"); I[80].Name = "Tail"
  I[80]:SetAttribute("SimPath", "ScarChip12.Tail")
  soft(I[80], "Brightness", 8)
  soft(I[80], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[80], "Enabled", true)
  soft(I[80], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[80], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[80], "FlipbookBlendFrames", false)
  soft(I[80], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[80], "LightEmission", 0.3)
  soft(I[80], "LightInfluence", 0)
  soft(I[80], "Rate", 0)
  soft(I[80], "Rotation", NumberRange.new(0, 360))
  soft(I[80], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9208, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[80], "Speed", NumberRange.new(0, 0))
  I[80].Texture = tex(assets, "sim:fire_cel_4x4")
  I[80].Rate = 0
  I[80].Parent = I[78]
  I[81] = meshPart(assets, "sim:rock_2"); I[81].Name = "ScarChip13"
  I[81]:SetAttribute("SimPath", "ScarChip13")
  soft(I[81], "CFrame", CFrame.new(1.3319, 0.8402, -2.8424, -0.3228, 0, 0.9465, 0.8922, 0.3337, 0.3043, -0.3158, 0.9427, -0.1077))
  soft(I[81], "Size", Vector3.new(1.6688, 2.1438, 2.3582))
  soft(I[81], "Color", Color3.new(1, 1, 1))
  soft(I[81], "Material", Enum.Material.SmoothPlastic)
  soft(I[81], "Transparency", 1)
  pcall(function() I[81].DoubleSided = true end)
  I[81].Anchored = true; I[81].CanCollide = false; I[81].CanQuery = false; I[81].CanTouch = false; I[81].CastShadow = false
  I[81].Parent = folder
  I[82] = Instance.new("SurfaceAppearance"); I[82].Name = "Look"
  I[82]:SetAttribute("SimPath", "ScarChip13.Look")
  soft(I[82], "Color", Color3.new(0.5296, 0.4205, 0.4198))
  I[82].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[82], tex(assets, "sim:stone_cel__em"))
  soft(I[82], "EmissiveStrength", 0.25)
  soft(I[82], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[82].Parent = I[81]
  I[83] = meshPart(assets, "sim:rock_3"); I[83].Name = "ScarChip14"
  I[83]:SetAttribute("SimPath", "ScarChip14")
  soft(I[83], "CFrame", CFrame.new(0.4067, 0.9871, -3.2461, -0.2145, 0, -0.9767, -0.0827, -0.9964, 0.0182, -0.9732, 0.0847, 0.2138))
  soft(I[83], "Size", Vector3.new(2.5549, 0.8676, 2.3303))
  soft(I[83], "Color", Color3.new(1, 1, 1))
  soft(I[83], "Material", Enum.Material.SmoothPlastic)
  soft(I[83], "Transparency", 1)
  pcall(function() I[83].DoubleSided = true end)
  I[83].Anchored = true; I[83].CanCollide = false; I[83].CanQuery = false; I[83].CanTouch = false; I[83].CastShadow = false
  I[83].Parent = folder
  I[84] = Instance.new("SurfaceAppearance"); I[84].Name = "Look"
  I[84]:SetAttribute("SimPath", "ScarChip14.Look")
  soft(I[84], "Color", Color3.new(0.4855, 0.3823, 0.3645))
  I[84].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[84], tex(assets, "sim:stone_cel__em"))
  soft(I[84], "EmissiveStrength", 0.25)
  soft(I[84], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[84].Parent = I[83]
  I[85] = Instance.new("ParticleEmitter"); I[85].Name = "Tail"
  I[85]:SetAttribute("SimPath", "ScarChip14.Tail")
  soft(I[85], "Brightness", 8)
  soft(I[85], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[85], "Enabled", true)
  soft(I[85], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[85], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[85], "FlipbookBlendFrames", false)
  soft(I[85], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[85], "LightEmission", 0.3)
  soft(I[85], "LightInfluence", 0)
  soft(I[85], "Rate", 0)
  soft(I[85], "Rotation", NumberRange.new(0, 360))
  soft(I[85], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9208, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[85], "Speed", NumberRange.new(0, 0))
  I[85].Texture = tex(assets, "sim:fire_cel_4x4")
  I[85].Rate = 0
  I[85].Parent = I[83]
  I[86] = meshPart(assets, "sim:rock_4"); I[86].Name = "ScarChip15"
  I[86]:SetAttribute("SimPath", "ScarChip15")
  soft(I[86], "CFrame", CFrame.new(0.9604, 1.3468, -3.5332, 0.2295, 0, -0.9733, 0.7198, 0.6731, 0.1697, 0.6552, -0.7395, 0.1545))
  soft(I[86], "Size", Vector3.new(1.9132, 1.6511, 1.5751))
  soft(I[86], "Color", Color3.new(1, 1, 1))
  soft(I[86], "Material", Enum.Material.SmoothPlastic)
  soft(I[86], "Transparency", 1)
  pcall(function() I[86].DoubleSided = true end)
  I[86].Anchored = true; I[86].CanCollide = false; I[86].CanQuery = false; I[86].CanTouch = false; I[86].CastShadow = false
  I[86].Parent = folder
  I[87] = Instance.new("SurfaceAppearance"); I[87].Name = "Look"
  I[87]:SetAttribute("SimPath", "ScarChip15.Look")
  soft(I[87], "Color", Color3.new(0.5016, 0.4226, 0.3541))
  I[87].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[87], tex(assets, "sim:stone_cel__em"))
  soft(I[87], "EmissiveStrength", 0.25)
  soft(I[87], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[87].Parent = I[86]
  I[88] = meshPart(assets, "sim:rock_0"); I[88].Name = "ScarChip16"
  I[88]:SetAttribute("SimPath", "ScarChip16")
  soft(I[88], "CFrame", CFrame.new(0.8464, 1.1456, -3.4795, 0.8325, 0, 0.5541, -0.3814, -0.7254, 0.573, 0.4019, -0.6883, -0.6039))
  soft(I[88], "Size", Vector3.new(2.2755, 1.7999, 2.1343))
  soft(I[88], "Color", Color3.new(1, 1, 1))
  soft(I[88], "Material", Enum.Material.SmoothPlastic)
  soft(I[88], "Transparency", 1)
  pcall(function() I[88].DoubleSided = true end)
  I[88].Anchored = true; I[88].CanCollide = false; I[88].CanQuery = false; I[88].CanTouch = false; I[88].CastShadow = false
  I[88].Parent = folder
  I[89] = Instance.new("SurfaceAppearance"); I[89].Name = "Look"
  I[89]:SetAttribute("SimPath", "ScarChip16.Look")
  soft(I[89], "Color", Color3.new(0.4753, 0.477, 0.358))
  I[89].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[89], tex(assets, "sim:stone_cel__em"))
  soft(I[89], "EmissiveStrength", 0.25)
  soft(I[89], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[89].Parent = I[88]
  I[90] = Instance.new("ParticleEmitter"); I[90].Name = "Tail"
  I[90]:SetAttribute("SimPath", "ScarChip16.Tail")
  soft(I[90], "Brightness", 8)
  soft(I[90], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[90], "Enabled", true)
  soft(I[90], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[90], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[90], "FlipbookBlendFrames", false)
  soft(I[90], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[90], "LightEmission", 0.3)
  soft(I[90], "LightInfluence", 0)
  soft(I[90], "Rate", 0)
  soft(I[90], "Rotation", NumberRange.new(0, 360))
  soft(I[90], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9208, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[90], "Speed", NumberRange.new(0, 0))
  I[90].Texture = tex(assets, "sim:fire_cel_4x4")
  I[90].Rate = 0
  I[90].Parent = I[88]
  I[91] = meshPart(assets, "sim:rock_1"); I[91].Name = "ScarChip17"
  I[91]:SetAttribute("SimPath", "ScarChip17")
  soft(I[91], "CFrame", CFrame.new(1.544, 0.8951, -3.199, -0.8942, 0, -0.4476, -0.0134, -0.9996, 0.0267, -0.4474, 0.0299, 0.8938))
  soft(I[91], "Size", Vector3.new(2.447, 1.1859, 1.4989))
  soft(I[91], "Color", Color3.new(1, 1, 1))
  soft(I[91], "Material", Enum.Material.SmoothPlastic)
  soft(I[91], "Transparency", 1)
  pcall(function() I[91].DoubleSided = true end)
  I[91].Anchored = true; I[91].CanCollide = false; I[91].CanQuery = false; I[91].CanTouch = false; I[91].CastShadow = false
  I[91].Parent = folder
  I[92] = Instance.new("SurfaceAppearance"); I[92].Name = "Look"
  I[92]:SetAttribute("SimPath", "ScarChip17.Look")
  soft(I[92], "Color", Color3.new(0.5422, 0.4576, 0.4368))
  I[92].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[92], tex(assets, "sim:stone_cel__em"))
  soft(I[92], "EmissiveStrength", 0.25)
  soft(I[92], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[92].Parent = I[91]
  I[93] = meshPart(assets, "sim:rock_2"); I[93].Name = "ScarChip18"
  I[93]:SetAttribute("SimPath", "ScarChip18")
  soft(I[93], "CFrame", CFrame.new(1.1188, 1.3381, -3.0557, 0.123, 0, 0.9924, 0.9235, -0.3662, -0.1145, 0.3635, 0.9305, -0.0451))
  soft(I[93], "Size", Vector3.new(1.1457, 1.4718, 1.6191))
  soft(I[93], "Color", Color3.new(1, 1, 1))
  soft(I[93], "Material", Enum.Material.SmoothPlastic)
  soft(I[93], "Transparency", 1)
  pcall(function() I[93].DoubleSided = true end)
  I[93].Anchored = true; I[93].CanCollide = false; I[93].CanQuery = false; I[93].CanTouch = false; I[93].CastShadow = false
  I[93].Parent = folder
  I[94] = Instance.new("SurfaceAppearance"); I[94].Name = "Look"
  I[94]:SetAttribute("SimPath", "ScarChip18.Look")
  soft(I[94], "Color", Color3.new(0.4658, 0.4429, 0.4396))
  I[94].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[94], tex(assets, "sim:stone_cel__em"))
  soft(I[94], "EmissiveStrength", 0.25)
  soft(I[94], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[94].Parent = I[93]
  I[95] = Instance.new("ParticleEmitter"); I[95].Name = "Tail"
  I[95]:SetAttribute("SimPath", "ScarChip18.Tail")
  soft(I[95], "Brightness", 8)
  soft(I[95], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[95], "Enabled", true)
  soft(I[95], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[95], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[95], "FlipbookBlendFrames", false)
  soft(I[95], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[95], "LightEmission", 0.3)
  soft(I[95], "LightInfluence", 0)
  soft(I[95], "Rate", 0)
  soft(I[95], "Rotation", NumberRange.new(0, 360))
  soft(I[95], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9208, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[95], "Speed", NumberRange.new(0, 0))
  I[95].Texture = tex(assets, "sim:fire_cel_4x4")
  I[95].Rate = 0
  I[95].Parent = I[93]
  I[96] = meshPart(assets, "sim:rock_3"); I[96].Name = "ScarChip19"
  I[96]:SetAttribute("SimPath", "ScarChip19")
  soft(I[96], "CFrame", CFrame.new(1.2319, 1.1689, -3.4628, -0.7149, 0, -0.6992, 0.2116, 0.9531, -0.2164, 0.6664, -0.3026, -0.6814))
  soft(I[96], "Size", Vector3.new(2.2186, 0.7534, 2.0236))
  soft(I[96], "Color", Color3.new(1, 1, 1))
  soft(I[96], "Material", Enum.Material.SmoothPlastic)
  soft(I[96], "Transparency", 1)
  pcall(function() I[96].DoubleSided = true end)
  I[96].Anchored = true; I[96].CanCollide = false; I[96].CanQuery = false; I[96].CanTouch = false; I[96].CastShadow = false
  I[96].Parent = folder
  I[97] = Instance.new("SurfaceAppearance"); I[97].Name = "Look"
  I[97]:SetAttribute("SimPath", "ScarChip19.Look")
  soft(I[97], "Color", Color3.new(0.4445, 0.3814, 0.4374))
  I[97].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[97], tex(assets, "sim:stone_cel__em"))
  soft(I[97], "EmissiveStrength", 0.25)
  soft(I[97], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[97].Parent = I[96]
  I[98] = Instance.new("Part"); I[98].Name = "ScarFlame0"
  I[98]:SetAttribute("SimPath", "ScarFlame0")
  soft(I[98], "CFrame", CFrame.new(1, 2.3375, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[98], "Size", Vector3.new(10.2, 0.3, 10.2))
  soft(I[98], "Transparency", 1)
  I[98].Anchored = true; I[98].CanCollide = false; I[98].CanQuery = false; I[98].CanTouch = false; I[98].CastShadow = false
  I[98].Parent = folder
  I[99] = Instance.new("ParticleEmitter"); I[99].Name = "Fire"
  I[99]:SetAttribute("SimPath", "ScarFlame0.Fire")
  soft(I[99], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[99], "Brightness", 5)
  soft(I[99], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[99], "Enabled", true)
  soft(I[99], "Lifetime", NumberRange.new(0.33, 0.72))
  soft(I[99], "LightEmission", 0.3)
  soft(I[99], "LightInfluence", 0)
  soft(I[99], "Orientation", Enum.ParticleOrientation.FacingCameraWorldUp)
  soft(I[99], "Rate", 0)
  soft(I[99], "Rotation", NumberRange.new(-14, 14))
  soft(I[99], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[99], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[99], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6375, 0), NumberSequenceKeypoint.new(0.3, 2.125, 0.5313), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[99], "Speed", NumberRange.new(0.1476, 0.7378))
  soft(I[99], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.7, 0)}))
  I[99].Texture = tex(assets, "sim:flame_tongue")
  soft(I[99], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.6, 0.25, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[99], "ZOffset", 1)
  I[99].Rate = 0
  I[99].Parent = I[98]
  I[100] = Instance.new("Part"); I[100].Name = "ScarFlame1"
  I[100]:SetAttribute("SimPath", "ScarFlame1")
  soft(I[100], "CFrame", CFrame.new(1, 1.4025, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[100], "Size", Vector3.new(6.8, 0.3, 6.8))
  soft(I[100], "Transparency", 1)
  I[100].Anchored = true; I[100].CanCollide = false; I[100].CanQuery = false; I[100].CanTouch = false; I[100].CastShadow = false
  I[100].Parent = folder
  I[101] = Instance.new("ParticleEmitter"); I[101].Name = "Fire"
  I[101]:SetAttribute("SimPath", "ScarFlame1.Fire")
  soft(I[101], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[101], "Brightness", 5)
  soft(I[101], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[101], "Enabled", true)
  soft(I[101], "Lifetime", NumberRange.new(0.33, 0.72))
  soft(I[101], "LightEmission", 0.3)
  soft(I[101], "LightInfluence", 0)
  soft(I[101], "Orientation", Enum.ParticleOrientation.FacingCameraWorldUp)
  soft(I[101], "Rate", 0)
  soft(I[101], "Rotation", NumberRange.new(-14, 14))
  soft(I[101], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[101], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[101], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3825, 0), NumberSequenceKeypoint.new(0.3, 1.275, 0.3188), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[101], "Speed", NumberRange.new(0.1476, 0.7378))
  soft(I[101], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.7, 0)}))
  I[101].Texture = tex(assets, "sim:flame_tongue")
  soft(I[101], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.6, 0.25, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[101], "ZOffset", 1)
  I[101].Rate = 0
  I[101].Parent = I[100]
  I[102] = Instance.new("Part"); I[102].Name = "ScarEmbers"
  I[102]:SetAttribute("SimPath", "ScarEmbers")
  soft(I[102], "CFrame", CFrame.new(1, 0.5, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[102], "Size", Vector3.new(13.6, 0.4, 13.6))
  soft(I[102], "Transparency", 1)
  I[102].Anchored = true; I[102].CanCollide = false; I[102].CanQuery = false; I[102].CanTouch = false; I[102].CastShadow = false
  I[102].Parent = folder
  I[103] = Instance.new("ParticleEmitter"); I[103].Name = "Up"
  I[103]:SetAttribute("SimPath", "ScarEmbers.Up")
  soft(I[103], "Acceleration", Vector3.new(0, 2.091, 0))
  soft(I[103], "Brightness", 8)
  soft(I[103], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[103], "Drag", 0.738)
  soft(I[103], "Enabled", true)
  soft(I[103], "Lifetime", NumberRange.new(0.9, 1.95))
  soft(I[103], "LightEmission", 1)
  soft(I[103], "LightInfluence", 0)
  soft(I[103], "Rate", 0)
  soft(I[103], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[103], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.225, 0.09), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[103], "Speed", NumberRange.new(2.2134, 6.6401))
  I[103].Texture = tex(assets, "sim:glow_soft")
  I[103].Rate = 0
  I[103].Parent = I[102]
  I[104] = meshPart(assets, "sim:rock_1"); I[104].Name = "Slab0_0"
  I[104]:SetAttribute("SimPath", "Slab0_0")
  soft(I[104], "CFrame", CFrame.new(1, -2.0066, -8.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[104], "Size", Vector3.new(2.3807, 2.0066, 1.3949))
  soft(I[104], "Color", Color3.new(1, 1, 1))
  soft(I[104], "Material", Enum.Material.SmoothPlastic)
  soft(I[104], "Transparency", 1)
  pcall(function() I[104].DoubleSided = true end)
  I[104].Anchored = true; I[104].CanCollide = false; I[104].CanQuery = false; I[104].CanTouch = false; I[104].CastShadow = false
  I[104].Parent = folder
  I[105] = Instance.new("SurfaceAppearance"); I[105].Name = "Look"
  I[105]:SetAttribute("SimPath", "Slab0_0.Look")
  soft(I[105], "Color", Color3.new(0.5, 0.44, 0.4))
  I[105].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[105], tex(assets, "sim:stone_cel__em"))
  soft(I[105], "EmissiveStrength", 0.3)
  soft(I[105], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[105].Parent = I[104]
  I[106] = meshPart(assets, "sim:rock_3"); I[106].Name = "Slab0_1"
  I[106]:SetAttribute("SimPath", "Slab0_1")
  soft(I[106], "CFrame", CFrame.new(4.5996, -1.5778, -7.5898, 0.766, 0, -0.6428, 0, 1, 0, 0.6428, 0, 0.766))
  soft(I[106], "Size", Vector3.new(2.6716, 1.5778, 2.3308))
  soft(I[106], "Color", Color3.new(1, 1, 1))
  soft(I[106], "Material", Enum.Material.SmoothPlastic)
  soft(I[106], "Transparency", 1)
  pcall(function() I[106].DoubleSided = true end)
  I[106].Anchored = true; I[106].CanCollide = false; I[106].CanQuery = false; I[106].CanTouch = false; I[106].CastShadow = false
  I[106].Parent = folder
  I[107] = Instance.new("SurfaceAppearance"); I[107].Name = "Look"
  I[107]:SetAttribute("SimPath", "Slab0_1.Look")
  soft(I[107], "Color", Color3.new(0.5, 0.44, 0.4))
  I[107].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[107], tex(assets, "sim:stone_cel__em"))
  soft(I[107], "EmissiveStrength", 0.3)
  soft(I[107], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[107].Parent = I[106]
  I[108] = meshPart(assets, "sim:rock_1"); I[108].Name = "Slab0_2"
  I[108]:SetAttribute("SimPath", "Slab0_2")
  soft(I[108], "CFrame", CFrame.new(6.5149, -2.0066, -4.2724, 0.1736, 0, -0.9848, 0, 1, 0, 0.9848, 0, 0.1736))
  soft(I[108], "Size", Vector3.new(2.3807, 2.0066, 1.3949))
  soft(I[108], "Color", Color3.new(1, 1, 1))
  soft(I[108], "Material", Enum.Material.SmoothPlastic)
  soft(I[108], "Transparency", 1)
  pcall(function() I[108].DoubleSided = true end)
  I[108].Anchored = true; I[108].CanCollide = false; I[108].CanQuery = false; I[108].CanTouch = false; I[108].CastShadow = false
  I[108].Parent = folder
  I[109] = Instance.new("SurfaceAppearance"); I[109].Name = "Look"
  I[109]:SetAttribute("SimPath", "Slab0_2.Look")
  soft(I[109], "Color", Color3.new(0.5, 0.44, 0.4))
  I[109].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[109], tex(assets, "sim:stone_cel__em"))
  soft(I[109], "EmissiveStrength", 0.3)
  soft(I[109], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[109].Parent = I[108]
  I[110] = meshPart(assets, "sim:rock_1"); I[110].Name = "Slab0_3"
  I[110]:SetAttribute("SimPath", "Slab0_3")
  soft(I[110], "CFrame", CFrame.new(5.8497, -2.0066, -0.5, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5))
  soft(I[110], "Size", Vector3.new(2.3807, 2.0066, 1.3949))
  soft(I[110], "Color", Color3.new(1, 1, 1))
  soft(I[110], "Material", Enum.Material.SmoothPlastic)
  soft(I[110], "Transparency", 1)
  pcall(function() I[110].DoubleSided = true end)
  I[110].Anchored = true; I[110].CanCollide = false; I[110].CanQuery = false; I[110].CanTouch = false; I[110].CastShadow = false
  I[110].Parent = folder
  I[111] = Instance.new("SurfaceAppearance"); I[111].Name = "Look"
  I[111]:SetAttribute("SimPath", "Slab0_3.Look")
  soft(I[111], "Color", Color3.new(0.5, 0.44, 0.4))
  I[111].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[111], tex(assets, "sim:stone_cel__em"))
  soft(I[111], "EmissiveStrength", 0.3)
  soft(I[111], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[111].Parent = I[110]
  I[112] = meshPart(assets, "sim:rock_3"); I[112].Name = "Slab0_4"
  I[112]:SetAttribute("SimPath", "Slab0_4")
  soft(I[112], "CFrame", CFrame.new(2.9153, -1.5778, 1.9623, -0.9397, 0, -0.342, 0, 1, 0, 0.342, 0, -0.9397))
  soft(I[112], "Size", Vector3.new(2.6716, 1.5778, 2.3308))
  soft(I[112], "Color", Color3.new(1, 1, 1))
  soft(I[112], "Material", Enum.Material.SmoothPlastic)
  soft(I[112], "Transparency", 1)
  pcall(function() I[112].DoubleSided = true end)
  I[112].Anchored = true; I[112].CanCollide = false; I[112].CanQuery = false; I[112].CanTouch = false; I[112].CastShadow = false
  I[112].Parent = folder
  I[113] = Instance.new("SurfaceAppearance"); I[113].Name = "Look"
  I[113]:SetAttribute("SimPath", "Slab0_4.Look")
  soft(I[113], "Color", Color3.new(0.5, 0.44, 0.4))
  I[113].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[113], tex(assets, "sim:stone_cel__em"))
  soft(I[113], "EmissiveStrength", 0.3)
  soft(I[113], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[113].Parent = I[112]
  I[114] = meshPart(assets, "sim:rock_1"); I[114].Name = "Slab0_5"
  I[114]:SetAttribute("SimPath", "Slab0_5")
  soft(I[114], "CFrame", CFrame.new(-0.9153, -2.0066, 1.9623, -0.9397, 0, 0.342, 0, 1, 0, -0.342, 0, -0.9397))
  soft(I[114], "Size", Vector3.new(2.3807, 2.0066, 1.3949))
  soft(I[114], "Color", Color3.new(1, 1, 1))
  soft(I[114], "Material", Enum.Material.SmoothPlastic)
  soft(I[114], "Transparency", 1)
  pcall(function() I[114].DoubleSided = true end)
  I[114].Anchored = true; I[114].CanCollide = false; I[114].CanQuery = false; I[114].CanTouch = false; I[114].CastShadow = false
  I[114].Parent = folder
  I[115] = Instance.new("SurfaceAppearance"); I[115].Name = "Look"
  I[115]:SetAttribute("SimPath", "Slab0_5.Look")
  soft(I[115], "Color", Color3.new(0.5, 0.44, 0.4))
  I[115].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[115], tex(assets, "sim:stone_cel__em"))
  soft(I[115], "EmissiveStrength", 0.3)
  soft(I[115], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[115].Parent = I[114]
  I[116] = meshPart(assets, "sim:rock_1"); I[116].Name = "Slab0_6"
  I[116]:SetAttribute("SimPath", "Slab0_6")
  soft(I[116], "CFrame", CFrame.new(-3.8497, -2.0066, -0.5, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5))
  soft(I[116], "Size", Vector3.new(2.3807, 2.0066, 1.3949))
  soft(I[116], "Color", Color3.new(1, 1, 1))
  soft(I[116], "Material", Enum.Material.SmoothPlastic)
  soft(I[116], "Transparency", 1)
  pcall(function() I[116].DoubleSided = true end)
  I[116].Anchored = true; I[116].CanCollide = false; I[116].CanQuery = false; I[116].CanTouch = false; I[116].CastShadow = false
  I[116].Parent = folder
  I[117] = Instance.new("SurfaceAppearance"); I[117].Name = "Look"
  I[117]:SetAttribute("SimPath", "Slab0_6.Look")
  soft(I[117], "Color", Color3.new(0.5, 0.44, 0.4))
  I[117].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[117], tex(assets, "sim:stone_cel__em"))
  soft(I[117], "EmissiveStrength", 0.3)
  soft(I[117], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[117].Parent = I[116]
  I[118] = meshPart(assets, "sim:rock_3"); I[118].Name = "Slab0_7"
  I[118]:SetAttribute("SimPath", "Slab0_7")
  soft(I[118], "CFrame", CFrame.new(-4.5149, -1.5778, -4.2724, 0.1736, 0, 0.9848, 0, 1, 0, -0.9848, 0, 0.1736))
  soft(I[118], "Size", Vector3.new(2.6716, 1.5778, 2.3308))
  soft(I[118], "Color", Color3.new(1, 1, 1))
  soft(I[118], "Material", Enum.Material.SmoothPlastic)
  soft(I[118], "Transparency", 1)
  pcall(function() I[118].DoubleSided = true end)
  I[118].Anchored = true; I[118].CanCollide = false; I[118].CanQuery = false; I[118].CanTouch = false; I[118].CastShadow = false
  I[118].Parent = folder
  I[119] = Instance.new("SurfaceAppearance"); I[119].Name = "Look"
  I[119]:SetAttribute("SimPath", "Slab0_7.Look")
  soft(I[119], "Color", Color3.new(0.5, 0.44, 0.4))
  I[119].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[119], tex(assets, "sim:stone_cel__em"))
  soft(I[119], "EmissiveStrength", 0.3)
  soft(I[119], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[119].Parent = I[118]
  I[120] = meshPart(assets, "sim:rock_1"); I[120].Name = "Slab0_8"
  I[120]:SetAttribute("SimPath", "Slab0_8")
  soft(I[120], "CFrame", CFrame.new(-2.5996, -2.0066, -7.5898, 0.766, 0, 0.6428, 0, 1, 0, -0.6428, 0, 0.766))
  soft(I[120], "Size", Vector3.new(2.3807, 2.0066, 1.3949))
  soft(I[120], "Color", Color3.new(1, 1, 1))
  soft(I[120], "Material", Enum.Material.SmoothPlastic)
  soft(I[120], "Transparency", 1)
  pcall(function() I[120].DoubleSided = true end)
  I[120].Anchored = true; I[120].CanCollide = false; I[120].CanQuery = false; I[120].CanTouch = false; I[120].CastShadow = false
  I[120].Parent = folder
  I[121] = Instance.new("SurfaceAppearance"); I[121].Name = "Look"
  I[121]:SetAttribute("SimPath", "Slab0_8.Look")
  soft(I[121], "Color", Color3.new(0.5, 0.44, 0.4))
  I[121].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[121], tex(assets, "sim:stone_cel__em"))
  soft(I[121], "EmissiveStrength", 0.3)
  soft(I[121], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[121].Parent = I[120]
  I[122] = Instance.new("Part"); I[122].Name = "Wave0"
  I[122]:SetAttribute("SimPath", "Wave0")
  soft(I[122], "CFrame", CFrame.new(1, 1.5, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[122], "Size", Vector3.new(11.2, 0.4, 11.2))
  soft(I[122], "Transparency", 1)
  I[122].Anchored = true; I[122].CanCollide = false; I[122].CanQuery = false; I[122].CanTouch = false; I[122].CastShadow = false
  I[122].Parent = folder
  I[123] = Instance.new("ParticleEmitter"); I[123].Name = "Fire"
  I[123]:SetAttribute("SimPath", "Wave0.Fire")
  soft(I[123], "Acceleration", Vector3.new(0, 6.272, 0))
  soft(I[123], "Brightness", 6)
  soft(I[123], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.35, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[123], "Enabled", true)
  soft(I[123], "Lifetime", NumberRange.new(0.33, 0.63))
  soft(I[123], "LightEmission", 0.3)
  soft(I[123], "LightInfluence", 0)
  soft(I[123], "Orientation", Enum.ParticleOrientation.FacingCameraWorldUp)
  soft(I[123], "Rate", 0)
  soft(I[123], "Rotation", NumberRange.new(-12, 12))
  soft(I[123], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[123], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[123], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.3, 2.1, 0.5), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[123], "Speed", NumberRange.new(0.1476, 0.7378))
  soft(I[123], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.8, 0)}))
  I[123].Texture = tex(assets, "sim:flame_tongue")
  soft(I[123], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.6, 0.25, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[123], "ZOffset", 1)
  I[123].Rate = 0
  I[123].Parent = I[122]
  I[124] = Instance.new("ParticleEmitter"); I[124].Name = "Spit"
  I[124]:SetAttribute("SimPath", "Wave0.Spit")
  soft(I[124], "Acceleration", Vector3.new(0, 13.59, 0))
  soft(I[124], "Brightness", 4)
  soft(I[124], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[124], "Enabled", true)
  soft(I[124], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[124], "LightEmission", 1)
  soft(I[124], "LightInfluence", 0)
  soft(I[124], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[124], "Rate", 0)
  soft(I[124], "Rotation", NumberRange.new(90, 90))
  soft(I[124], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[124], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[124], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[124], "Speed", NumberRange.new(2.9512, 8.8535))
  soft(I[124], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4, 0), NumberSequenceKeypoint.new(1, 1.4, 0)}))
  I[124].Texture = tex(assets, "sim:spark_needle")
  I[124].Rate = 0
  I[124].Parent = I[122]
  I[125] = meshPart(assets, "sim:rock_1"); I[125].Name = "Slab1_0"
  I[125]:SetAttribute("SimPath", "Slab1_0")
  soft(I[125], "CFrame", CFrame.new(3.2017, -2.2072, -12.2327, 0.9709, 0, -0.2393, 0, 1, 0, 0.2393, 0, 0.9709))
  soft(I[125], "Size", Vector3.new(2.6188, 2.2072, 1.5344))
  soft(I[125], "Color", Color3.new(1, 1, 1))
  soft(I[125], "Material", Enum.Material.SmoothPlastic)
  soft(I[125], "Transparency", 1)
  pcall(function() I[125].DoubleSided = true end)
  I[125].Anchored = true; I[125].CanCollide = false; I[125].CanQuery = false; I[125].CanTouch = false; I[125].CastShadow = false
  I[125].Parent = folder
  I[126] = Instance.new("SurfaceAppearance"); I[126].Name = "Look"
  I[126]:SetAttribute("SimPath", "Slab1_0.Look")
  soft(I[126], "Color", Color3.new(0.5, 0.44, 0.4))
  I[126].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[126], tex(assets, "sim:stone_cel__em"))
  soft(I[126], "EmissiveStrength", 0.3)
  soft(I[126], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[126].Parent = I[125]
  I[127] = meshPart(assets, "sim:rock_3"); I[127].Name = "Slab1_1"
  I[127]:SetAttribute("SimPath", "Slab1_1")
  soft(I[127], "CFrame", CFrame.new(7.1007, -1.7356, -10.1863, 0.7485, 0, -0.6631, 0, 1, 0, 0.6631, 0, 0.7485))
  soft(I[127], "Size", Vector3.new(2.9387, 1.7356, 2.5639))
  soft(I[127], "Color", Color3.new(1, 1, 1))
  soft(I[127], "Material", Enum.Material.SmoothPlastic)
  soft(I[127], "Transparency", 1)
  pcall(function() I[127].DoubleSided = true end)
  I[127].Anchored = true; I[127].CanCollide = false; I[127].CanQuery = false; I[127].CanTouch = false; I[127].CastShadow = false
  I[127].Parent = folder
  I[128] = Instance.new("SurfaceAppearance"); I[128].Name = "Look"
  I[128]:SetAttribute("SimPath", "Slab1_1.Look")
  soft(I[128], "Color", Color3.new(0.5, 0.44, 0.4))
  I[128].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[128], tex(assets, "sim:stone_cel__em"))
  soft(I[128], "EmissiveStrength", 0.3)
  soft(I[128], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[128].Parent = I[127]
  I[129] = meshPart(assets, "sim:rock_1"); I[129].Name = "Slab1_2"
  I[129]:SetAttribute("SimPath", "Slab1_2")
  soft(I[129], "CFrame", CFrame.new(9.6021, -2.2072, -6.5624, 0.3546, 0, -0.935, 0, 1, 0, 0.935, 0, 0.3546))
  soft(I[129], "Size", Vector3.new(2.6188, 2.2072, 1.5344))
  soft(I[129], "Color", Color3.new(1, 1, 1))
  soft(I[129], "Material", Enum.Material.SmoothPlastic)
  soft(I[129], "Transparency", 1)
  pcall(function() I[129].DoubleSided = true end)
  I[129].Anchored = true; I[129].CanCollide = false; I[129].CanQuery = false; I[129].CanTouch = false; I[129].CastShadow = false
  I[129].Parent = folder
  I[130] = Instance.new("SurfaceAppearance"); I[130].Name = "Look"
  I[130]:SetAttribute("SimPath", "Slab1_2.Look")
  soft(I[130], "Color", Color3.new(0.5, 0.44, 0.4))
  I[130].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[130], tex(assets, "sim:stone_cel__em"))
  soft(I[130], "EmissiveStrength", 0.3)
  soft(I[130], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[130].Parent = I[129]
  I[131] = meshPart(assets, "sim:rock_1"); I[131].Name = "Slab1_3"
  I[131]:SetAttribute("SimPath", "Slab1_3")
  soft(I[131], "CFrame", CFrame.new(10.1329, -2.2072, -2.1911, -0.1205, 0, -0.9927, 0, 1, 0, 0.9927, 0, -0.1205))
  soft(I[131], "Size", Vector3.new(2.6188, 2.2072, 1.5344))
  soft(I[131], "Color", Color3.new(1, 1, 1))
  soft(I[131], "Material", Enum.Material.SmoothPlastic)
  soft(I[131], "Transparency", 1)
  pcall(function() I[131].DoubleSided = true end)
  I[131].Anchored = true; I[131].CanCollide = false; I[131].CanQuery = false; I[131].CanTouch = false; I[131].CastShadow = false
  I[131].Parent = folder
  I[132] = Instance.new("SurfaceAppearance"); I[132].Name = "Look"
  I[132]:SetAttribute("SimPath", "Slab1_3.Look")
  soft(I[132], "Color", Color3.new(0.5, 0.44, 0.4))
  I[132].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[132], tex(assets, "sim:stone_cel__em"))
  soft(I[132], "EmissiveStrength", 0.3)
  soft(I[132], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[132].Parent = I[131]
  I[133] = meshPart(assets, "sim:rock_3"); I[133].Name = "Slab1_4"
  I[133]:SetAttribute("SimPath", "Slab1_4")
  soft(I[133], "CFrame", CFrame.new(8.5715, -1.7356, 1.9262, -0.5681, 0, -0.823, 0, 1, 0, 0.823, 0, -0.5681))
  soft(I[133], "Size", Vector3.new(2.9387, 1.7356, 2.5639))
  soft(I[133], "Color", Color3.new(1, 1, 1))
  soft(I[133], "Material", Enum.Material.SmoothPlastic)
  soft(I[133], "Transparency", 1)
  pcall(function() I[133].DoubleSided = true end)
  I[133].Anchored = true; I[133].CanCollide = false; I[133].CanQuery = false; I[133].CanTouch = false; I[133].CastShadow = false
  I[133].Parent = folder
  I[134] = Instance.new("SurfaceAppearance"); I[134].Name = "Look"
  I[134]:SetAttribute("SimPath", "Slab1_4.Look")
  soft(I[134], "Color", Color3.new(0.5, 0.44, 0.4))
  I[134].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[134], tex(assets, "sim:stone_cel__em"))
  soft(I[134], "EmissiveStrength", 0.3)
  soft(I[134], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[134].Parent = I[133]
  I[135] = meshPart(assets, "sim:rock_1"); I[135].Name = "Slab1_5"
  I[135]:SetAttribute("SimPath", "Slab1_5")
  soft(I[135], "CFrame", CFrame.new(5.2755, -2.2072, 4.8462, -0.8855, 0, -0.4647, 0, 1, 0, 0.4647, 0, -0.8855))
  soft(I[135], "Size", Vector3.new(2.6188, 2.2072, 1.5344))
  soft(I[135], "Color", Color3.new(1, 1, 1))
  soft(I[135], "Material", Enum.Material.SmoothPlastic)
  soft(I[135], "Transparency", 1)
  pcall(function() I[135].DoubleSided = true end)
  I[135].Anchored = true; I[135].CanCollide = false; I[135].CanQuery = false; I[135].CanTouch = false; I[135].CastShadow = false
  I[135].Parent = folder
  I[136] = Instance.new("SurfaceAppearance"); I[136].Name = "Look"
  I[136]:SetAttribute("SimPath", "Slab1_5.Look")
  soft(I[136], "Color", Color3.new(0.5, 0.44, 0.4))
  I[136].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[136], tex(assets, "sim:stone_cel__em"))
  soft(I[136], "EmissiveStrength", 0.3)
  soft(I[136], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[136].Parent = I[135]
  I[137] = meshPart(assets, "sim:rock_1"); I[137].Name = "Slab1_6"
  I[137]:SetAttribute("SimPath", "Slab1_6")
  soft(I[137], "CFrame", CFrame.new(1, -2.2072, 5.9, -1, 0, 0, 0, 1, 0, 0, 0, -1))
  soft(I[137], "Size", Vector3.new(2.6188, 2.2072, 1.5344))
  soft(I[137], "Color", Color3.new(1, 1, 1))
  soft(I[137], "Material", Enum.Material.SmoothPlastic)
  soft(I[137], "Transparency", 1)
  pcall(function() I[137].DoubleSided = true end)
  I[137].Anchored = true; I[137].CanCollide = false; I[137].CanQuery = false; I[137].CanTouch = false; I[137].CastShadow = false
  I[137].Parent = folder
  I[138] = Instance.new("SurfaceAppearance"); I[138].Name = "Look"
  I[138]:SetAttribute("SimPath", "Slab1_6.Look")
  soft(I[138], "Color", Color3.new(0.5, 0.44, 0.4))
  I[138].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[138], tex(assets, "sim:stone_cel__em"))
  soft(I[138], "EmissiveStrength", 0.3)
  soft(I[138], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[138].Parent = I[137]
  I[139] = meshPart(assets, "sim:rock_3"); I[139].Name = "Slab1_7"
  I[139]:SetAttribute("SimPath", "Slab1_7")
  soft(I[139], "CFrame", CFrame.new(-3.2755, -1.7356, 4.8462, -0.8855, 0, 0.4647, 0, 1, 0, -0.4647, 0, -0.8855))
  soft(I[139], "Size", Vector3.new(2.9387, 1.7356, 2.5639))
  soft(I[139], "Color", Color3.new(1, 1, 1))
  soft(I[139], "Material", Enum.Material.SmoothPlastic)
  soft(I[139], "Transparency", 1)
  pcall(function() I[139].DoubleSided = true end)
  I[139].Anchored = true; I[139].CanCollide = false; I[139].CanQuery = false; I[139].CanTouch = false; I[139].CastShadow = false
  I[139].Parent = folder
  I[140] = Instance.new("SurfaceAppearance"); I[140].Name = "Look"
  I[140]:SetAttribute("SimPath", "Slab1_7.Look")
  soft(I[140], "Color", Color3.new(0.5, 0.44, 0.4))
  I[140].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[140], tex(assets, "sim:stone_cel__em"))
  soft(I[140], "EmissiveStrength", 0.3)
  soft(I[140], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[140].Parent = I[139]
  I[141] = meshPart(assets, "sim:rock_1"); I[141].Name = "Slab1_8"
  I[141]:SetAttribute("SimPath", "Slab1_8")
  soft(I[141], "CFrame", CFrame.new(-6.5715, -2.2072, 1.9262, -0.5681, 0, 0.823, 0, 1, 0, -0.823, 0, -0.5681))
  soft(I[141], "Size", Vector3.new(2.6188, 2.2072, 1.5344))
  soft(I[141], "Color", Color3.new(1, 1, 1))
  soft(I[141], "Material", Enum.Material.SmoothPlastic)
  soft(I[141], "Transparency", 1)
  pcall(function() I[141].DoubleSided = true end)
  I[141].Anchored = true; I[141].CanCollide = false; I[141].CanQuery = false; I[141].CanTouch = false; I[141].CastShadow = false
  I[141].Parent = folder
  I[142] = Instance.new("SurfaceAppearance"); I[142].Name = "Look"
  I[142]:SetAttribute("SimPath", "Slab1_8.Look")
  soft(I[142], "Color", Color3.new(0.5, 0.44, 0.4))
  I[142].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[142], tex(assets, "sim:stone_cel__em"))
  soft(I[142], "EmissiveStrength", 0.3)
  soft(I[142], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[142].Parent = I[141]
  I[143] = meshPart(assets, "sim:rock_1"); I[143].Name = "Slab1_9"
  I[143]:SetAttribute("SimPath", "Slab1_9")
  soft(I[143], "CFrame", CFrame.new(-8.1329, -2.2072, -2.1911, -0.1205, 0, 0.9927, 0, 1, 0, -0.9927, 0, -0.1205))
  soft(I[143], "Size", Vector3.new(2.6188, 2.2072, 1.5344))
  soft(I[143], "Color", Color3.new(1, 1, 1))
  soft(I[143], "Material", Enum.Material.SmoothPlastic)
  soft(I[143], "Transparency", 1)
  pcall(function() I[143].DoubleSided = true end)
  I[143].Anchored = true; I[143].CanCollide = false; I[143].CanQuery = false; I[143].CanTouch = false; I[143].CastShadow = false
  I[143].Parent = folder
  I[144] = Instance.new("SurfaceAppearance"); I[144].Name = "Look"
  I[144]:SetAttribute("SimPath", "Slab1_9.Look")
  soft(I[144], "Color", Color3.new(0.5, 0.44, 0.4))
  I[144].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[144], tex(assets, "sim:stone_cel__em"))
  soft(I[144], "EmissiveStrength", 0.3)
  soft(I[144], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[144].Parent = I[143]
  I[145] = meshPart(assets, "sim:rock_3"); I[145].Name = "Slab1_10"
  I[145]:SetAttribute("SimPath", "Slab1_10")
  soft(I[145], "CFrame", CFrame.new(-7.6021, -1.7356, -6.5624, 0.3546, 0, 0.935, 0, 1, 0, -0.935, 0, 0.3546))
  soft(I[145], "Size", Vector3.new(2.9387, 1.7356, 2.5639))
  soft(I[145], "Color", Color3.new(1, 1, 1))
  soft(I[145], "Material", Enum.Material.SmoothPlastic)
  soft(I[145], "Transparency", 1)
  pcall(function() I[145].DoubleSided = true end)
  I[145].Anchored = true; I[145].CanCollide = false; I[145].CanQuery = false; I[145].CanTouch = false; I[145].CastShadow = false
  I[145].Parent = folder
  I[146] = Instance.new("SurfaceAppearance"); I[146].Name = "Look"
  I[146]:SetAttribute("SimPath", "Slab1_10.Look")
  soft(I[146], "Color", Color3.new(0.5, 0.44, 0.4))
  I[146].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[146], tex(assets, "sim:stone_cel__em"))
  soft(I[146], "EmissiveStrength", 0.3)
  soft(I[146], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[146].Parent = I[145]
  I[147] = meshPart(assets, "sim:rock_1"); I[147].Name = "Slab1_11"
  I[147]:SetAttribute("SimPath", "Slab1_11")
  soft(I[147], "CFrame", CFrame.new(-5.1007, -2.2072, -10.1863, 0.7485, 0, 0.6631, 0, 1, 0, -0.6631, 0, 0.7485))
  soft(I[147], "Size", Vector3.new(2.6188, 2.2072, 1.5344))
  soft(I[147], "Color", Color3.new(1, 1, 1))
  soft(I[147], "Material", Enum.Material.SmoothPlastic)
  soft(I[147], "Transparency", 1)
  pcall(function() I[147].DoubleSided = true end)
  I[147].Anchored = true; I[147].CanCollide = false; I[147].CanQuery = false; I[147].CanTouch = false; I[147].CastShadow = false
  I[147].Parent = folder
  I[148] = Instance.new("SurfaceAppearance"); I[148].Name = "Look"
  I[148]:SetAttribute("SimPath", "Slab1_11.Look")
  soft(I[148], "Color", Color3.new(0.5, 0.44, 0.4))
  I[148].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[148], tex(assets, "sim:stone_cel__em"))
  soft(I[148], "EmissiveStrength", 0.3)
  soft(I[148], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[148].Parent = I[147]
  I[149] = meshPart(assets, "sim:rock_1"); I[149].Name = "Slab1_12"
  I[149]:SetAttribute("SimPath", "Slab1_12")
  soft(I[149], "CFrame", CFrame.new(-1.2017, -2.2072, -12.2327, 0.9709, 0, 0.2393, 0, 1, 0, -0.2393, 0, 0.9709))
  soft(I[149], "Size", Vector3.new(2.6188, 2.2072, 1.5344))
  soft(I[149], "Color", Color3.new(1, 1, 1))
  soft(I[149], "Material", Enum.Material.SmoothPlastic)
  soft(I[149], "Transparency", 1)
  pcall(function() I[149].DoubleSided = true end)
  I[149].Anchored = true; I[149].CanCollide = false; I[149].CanQuery = false; I[149].CanTouch = false; I[149].CastShadow = false
  I[149].Parent = folder
  I[150] = Instance.new("SurfaceAppearance"); I[150].Name = "Look"
  I[150]:SetAttribute("SimPath", "Slab1_12.Look")
  soft(I[150], "Color", Color3.new(0.5, 0.44, 0.4))
  I[150].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[150], tex(assets, "sim:stone_cel__em"))
  soft(I[150], "EmissiveStrength", 0.3)
  soft(I[150], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[150].Parent = I[149]
  I[151] = Instance.new("Part"); I[151].Name = "Wave1"
  I[151]:SetAttribute("SimPath", "Wave1")
  soft(I[151], "CFrame", CFrame.new(1, 1.5, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[151], "Size", Vector3.new(18.4, 0.4, 18.4))
  soft(I[151], "Transparency", 1)
  I[151].Anchored = true; I[151].CanCollide = false; I[151].CanQuery = false; I[151].CanTouch = false; I[151].CastShadow = false
  I[151].Parent = folder
  I[152] = Instance.new("ParticleEmitter"); I[152].Name = "Fire"
  I[152]:SetAttribute("SimPath", "Wave1.Fire")
  soft(I[152], "Acceleration", Vector3.new(0, 6.272, 0))
  soft(I[152], "Brightness", 6)
  soft(I[152], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.35, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[152], "Enabled", true)
  soft(I[152], "Lifetime", NumberRange.new(0.33, 0.63))
  soft(I[152], "LightEmission", 0.3)
  soft(I[152], "LightInfluence", 0)
  soft(I[152], "Orientation", Enum.ParticleOrientation.FacingCameraWorldUp)
  soft(I[152], "Rate", 0)
  soft(I[152], "Rotation", NumberRange.new(-12, 12))
  soft(I[152], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[152], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[152], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.3, 2.4, 0.5), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[152], "Speed", NumberRange.new(0.1476, 0.7378))
  soft(I[152], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.8, 0)}))
  I[152].Texture = tex(assets, "sim:flame_tongue")
  soft(I[152], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.6, 0.25, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[152], "ZOffset", 1)
  I[152].Rate = 0
  I[152].Parent = I[151]
  I[153] = Instance.new("ParticleEmitter"); I[153].Name = "Spit"
  I[153]:SetAttribute("SimPath", "Wave1.Spit")
  soft(I[153], "Acceleration", Vector3.new(0, 13.59, 0))
  soft(I[153], "Brightness", 4)
  soft(I[153], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[153], "Enabled", true)
  soft(I[153], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[153], "LightEmission", 1)
  soft(I[153], "LightInfluence", 0)
  soft(I[153], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[153], "Rate", 0)
  soft(I[153], "Rotation", NumberRange.new(90, 90))
  soft(I[153], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[153], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[153], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[153], "Speed", NumberRange.new(2.9512, 8.8535))
  soft(I[153], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4, 0), NumberSequenceKeypoint.new(1, 1.4, 0)}))
  I[153].Texture = tex(assets, "sim:spark_needle")
  I[153].Rate = 0
  I[153].Parent = I[151]
  I[154] = meshPart(assets, "sim:rock_1"); I[154].Name = "Slab2_0"
  I[154]:SetAttribute("SimPath", "Slab2_0")
  soft(I[154], "CFrame", CFrame.new(1, -2.3076, -15.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[154], "Size", Vector3.new(2.7378, 2.3076, 1.6041))
  soft(I[154], "Color", Color3.new(1, 1, 1))
  soft(I[154], "Material", Enum.Material.SmoothPlastic)
  soft(I[154], "Transparency", 1)
  pcall(function() I[154].DoubleSided = true end)
  I[154].Anchored = true; I[154].CanCollide = false; I[154].CanQuery = false; I[154].CanTouch = false; I[154].CastShadow = false
  I[154].Parent = folder
  I[155] = Instance.new("SurfaceAppearance"); I[155].Name = "Look"
  I[155]:SetAttribute("SimPath", "Slab2_0.Look")
  soft(I[155], "Color", Color3.new(0.5, 0.44, 0.4))
  I[155].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[155], tex(assets, "sim:stone_cel__em"))
  soft(I[155], "EmissiveStrength", 0.3)
  soft(I[155], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[155].Parent = I[154]
  I[156] = meshPart(assets, "sim:rock_3"); I[156].Name = "Slab2_1"
  I[156]:SetAttribute("SimPath", "Slab2_1")
  soft(I[156], "CFrame", CFrame.new(5.5516, -1.8144, -15.0492, 0.9325, 0, -0.3612, 0, 1, 0, 0.3612, 0, 0.9325))
  soft(I[156], "Size", Vector3.new(3.0723, 1.8144, 2.6804))
  soft(I[156], "Color", Color3.new(1, 1, 1))
  soft(I[156], "Material", Enum.Material.SmoothPlastic)
  soft(I[156], "Transparency", 1)
  pcall(function() I[156].DoubleSided = true end)
  I[156].Anchored = true; I[156].CanCollide = false; I[156].CanQuery = false; I[156].CanTouch = false; I[156].CastShadow = false
  I[156].Parent = folder
  I[157] = Instance.new("SurfaceAppearance"); I[157].Name = "Look"
  I[157]:SetAttribute("SimPath", "Slab2_1.Look")
  soft(I[157], "Color", Color3.new(0.5, 0.44, 0.4))
  I[157].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[157], tex(assets, "sim:stone_cel__em"))
  soft(I[157], "EmissiveStrength", 0.3)
  soft(I[157], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[157].Parent = I[156]
  I[158] = meshPart(assets, "sim:rock_1"); I[158].Name = "Slab2_2"
  I[158]:SetAttribute("SimPath", "Slab2_2")
  soft(I[158], "CFrame", CFrame.new(9.4886, -2.3076, -12.6115, 0.739, 0, -0.6737, 0, 1, 0, 0.6737, 0, 0.739))
  soft(I[158], "Size", Vector3.new(2.7378, 2.3076, 1.6041))
  soft(I[158], "Color", Color3.new(1, 1, 1))
  soft(I[158], "Material", Enum.Material.SmoothPlastic)
  soft(I[158], "Transparency", 1)
  pcall(function() I[158].DoubleSided = true end)
  I[158].Anchored = true; I[158].CanCollide = false; I[158].CanQuery = false; I[158].CanTouch = false; I[158].CastShadow = false
  I[158].Parent = folder
  I[159] = Instance.new("SurfaceAppearance"); I[159].Name = "Look"
  I[159]:SetAttribute("SimPath", "Slab2_2.Look")
  soft(I[159], "Color", Color3.new(0.5, 0.44, 0.4))
  I[159].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[159], tex(assets, "sim:stone_cel__em"))
  soft(I[159], "EmissiveStrength", 0.3)
  soft(I[159], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[159].Parent = I[158]
  I[160] = meshPart(assets, "sim:rock_1"); I[160].Name = "Slab2_3"
  I[160]:SetAttribute("SimPath", "Slab2_3")
  soft(I[160], "CFrame", CFrame.new(12.2791, -2.3076, -8.9163, 0.4457, 0, -0.8952, 0, 1, 0, 0.8952, 0, 0.4457))
  soft(I[160], "Size", Vector3.new(2.7378, 2.3076, 1.6041))
  soft(I[160], "Color", Color3.new(1, 1, 1))
  soft(I[160], "Material", Enum.Material.SmoothPlastic)
  soft(I[160], "Transparency", 1)
  pcall(function() I[160].DoubleSided = true end)
  I[160].Anchored = true; I[160].CanCollide = false; I[160].CanQuery = false; I[160].CanTouch = false; I[160].CastShadow = false
  I[160].Parent = folder
  I[161] = Instance.new("SurfaceAppearance"); I[161].Name = "Look"
  I[161]:SetAttribute("SimPath", "Slab2_3.Look")
  soft(I[161], "Color", Color3.new(0.5, 0.44, 0.4))
  I[161].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[161], tex(assets, "sim:stone_cel__em"))
  soft(I[161], "EmissiveStrength", 0.3)
  soft(I[161], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[161].Parent = I[160]
  I[162] = meshPart(assets, "sim:rock_3"); I[162].Name = "Slab2_4"
  I[162]:SetAttribute("SimPath", "Slab2_4")
  soft(I[162], "CFrame", CFrame.new(13.5463, -1.8144, -4.4626, 0.0923, 0, -0.9957, 0, 1, 0, 0.9957, 0, 0.0923))
  soft(I[162], "Size", Vector3.new(3.0723, 1.8144, 2.6804))
  soft(I[162], "Color", Color3.new(1, 1, 1))
  soft(I[162], "Material", Enum.Material.SmoothPlastic)
  soft(I[162], "Transparency", 1)
  pcall(function() I[162].DoubleSided = true end)
  I[162].Anchored = true; I[162].CanCollide = false; I[162].CanQuery = false; I[162].CanTouch = false; I[162].CastShadow = false
  I[162].Parent = folder
  I[163] = Instance.new("SurfaceAppearance"); I[163].Name = "Look"
  I[163]:SetAttribute("SimPath", "Slab2_4.Look")
  soft(I[163], "Color", Color3.new(0.5, 0.44, 0.4))
  I[163].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[163], tex(assets, "sim:stone_cel__em"))
  soft(I[163], "EmissiveStrength", 0.3)
  soft(I[163], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[163].Parent = I[162]
  I[164] = meshPart(assets, "sim:rock_1"); I[164].Name = "Slab2_5"
  I[164]:SetAttribute("SimPath", "Slab2_5")
  soft(I[164], "CFrame", CFrame.new(13.119, -2.3076, 0.1482, -0.2737, 0, -0.9618, 0, 1, 0, 0.9618, 0, -0.2737))
  soft(I[164], "Size", Vector3.new(2.7378, 2.3076, 1.6041))
  soft(I[164], "Color", Color3.new(1, 1, 1))
  soft(I[164], "Material", Enum.Material.SmoothPlastic)
  soft(I[164], "Transparency", 1)
  pcall(function() I[164].DoubleSided = true end)
  I[164].Anchored = true; I[164].CanCollide = false; I[164].CanQuery = false; I[164].CanTouch = false; I[164].CastShadow = false
  I[164].Parent = folder
  I[165] = Instance.new("SurfaceAppearance"); I[165].Name = "Look"
  I[165]:SetAttribute("SimPath", "Slab2_5.Look")
  soft(I[165], "Color", Color3.new(0.5, 0.44, 0.4))
  I[165].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[165], tex(assets, "sim:stone_cel__em"))
  soft(I[165], "EmissiveStrength", 0.3)
  soft(I[165], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[165].Parent = I[164]
  I[166] = meshPart(assets, "sim:rock_1"); I[166].Name = "Slab2_6"
  I[166]:SetAttribute("SimPath", "Slab2_6")
  soft(I[166], "CFrame", CFrame.new(11.055, -2.3076, 4.2932, -0.6026, 0, -0.798, 0, 1, 0, 0.798, 0, -0.6026))
  soft(I[166], "Size", Vector3.new(2.7378, 2.3076, 1.6041))
  soft(I[166], "Color", Color3.new(1, 1, 1))
  soft(I[166], "Material", Enum.Material.SmoothPlastic)
  soft(I[166], "Transparency", 1)
  pcall(function() I[166].DoubleSided = true end)
  I[166].Anchored = true; I[166].CanCollide = false; I[166].CanQuery = false; I[166].CanTouch = false; I[166].CastShadow = false
  I[166].Parent = folder
  I[167] = Instance.new("SurfaceAppearance"); I[167].Name = "Look"
  I[167]:SetAttribute("SimPath", "Slab2_6.Look")
  soft(I[167], "Color", Color3.new(0.5, 0.44, 0.4))
  I[167].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[167], tex(assets, "sim:stone_cel__em"))
  soft(I[167], "EmissiveStrength", 0.3)
  soft(I[167], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[167].Parent = I[166]
  I[168] = meshPart(assets, "sim:rock_3"); I[168].Name = "Slab2_7"
  I[168]:SetAttribute("SimPath", "Slab2_7")
  soft(I[168], "CFrame", CFrame.new(7.633, -1.8144, 7.4127, -0.8502, 0, -0.5264, 0, 1, 0, 0.5264, 0, -0.8502))
  soft(I[168], "Size", Vector3.new(3.0723, 1.8144, 2.6804))
  soft(I[168], "Color", Color3.new(1, 1, 1))
  soft(I[168], "Material", Enum.Material.SmoothPlastic)
  soft(I[168], "Transparency", 1)
  pcall(function() I[168].DoubleSided = true end)
  I[168].Anchored = true; I[168].CanCollide = false; I[168].CanQuery = false; I[168].CanTouch = false; I[168].CastShadow = false
  I[168].Parent = folder
  I[169] = Instance.new("SurfaceAppearance"); I[169].Name = "Look"
  I[169]:SetAttribute("SimPath", "Slab2_7.Look")
  soft(I[169], "Color", Color3.new(0.5, 0.44, 0.4))
  I[169].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[169], tex(assets, "sim:stone_cel__em"))
  soft(I[169], "EmissiveStrength", 0.3)
  soft(I[169], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[169].Parent = I[168]
  I[170] = meshPart(assets, "sim:rock_1"); I[170].Name = "Slab2_8"
  I[170]:SetAttribute("SimPath", "Slab2_8")
  soft(I[170], "CFrame", CFrame.new(3.3152, -2.3076, 9.0855, -0.983, 0, -0.1837, 0, 1, 0, 0.1837, 0, -0.983))
  soft(I[170], "Size", Vector3.new(2.7378, 2.3076, 1.6041))
  soft(I[170], "Color", Color3.new(1, 1, 1))
  soft(I[170], "Material", Enum.Material.SmoothPlastic)
  soft(I[170], "Transparency", 1)
  pcall(function() I[170].DoubleSided = true end)
  I[170].Anchored = true; I[170].CanCollide = false; I[170].CanQuery = false; I[170].CanTouch = false; I[170].CastShadow = false
  I[170].Parent = folder
  I[171] = Instance.new("SurfaceAppearance"); I[171].Name = "Look"
  I[171]:SetAttribute("SimPath", "Slab2_8.Look")
  soft(I[171], "Color", Color3.new(0.5, 0.44, 0.4))
  I[171].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[171], tex(assets, "sim:stone_cel__em"))
  soft(I[171], "EmissiveStrength", 0.3)
  soft(I[171], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[171].Parent = I[170]
  I[172] = meshPart(assets, "sim:rock_1"); I[172].Name = "Slab2_9"
  I[172]:SetAttribute("SimPath", "Slab2_9")
  soft(I[172], "CFrame", CFrame.new(-1.3152, -2.3076, 9.0855, -0.983, 0, 0.1837, 0, 1, 0, -0.1837, 0, -0.983))
  soft(I[172], "Size", Vector3.new(2.7378, 2.3076, 1.6041))
  soft(I[172], "Color", Color3.new(1, 1, 1))
  soft(I[172], "Material", Enum.Material.SmoothPlastic)
  soft(I[172], "Transparency", 1)
  pcall(function() I[172].DoubleSided = true end)
  I[172].Anchored = true; I[172].CanCollide = false; I[172].CanQuery = false; I[172].CanTouch = false; I[172].CastShadow = false
  I[172].Parent = folder
  I[173] = Instance.new("SurfaceAppearance"); I[173].Name = "Look"
  I[173]:SetAttribute("SimPath", "Slab2_9.Look")
  soft(I[173], "Color", Color3.new(0.5, 0.44, 0.4))
  I[173].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[173], tex(assets, "sim:stone_cel__em"))
  soft(I[173], "EmissiveStrength", 0.3)
  soft(I[173], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[173].Parent = I[172]
  I[174] = meshPart(assets, "sim:rock_3"); I[174].Name = "Slab2_10"
  I[174]:SetAttribute("SimPath", "Slab2_10")
  soft(I[174], "CFrame", CFrame.new(-5.633, -1.8144, 7.4127, -0.8502, 0, 0.5264, 0, 1, 0, -0.5264, 0, -0.8502))
  soft(I[174], "Size", Vector3.new(3.0723, 1.8144, 2.6804))
  soft(I[174], "Color", Color3.new(1, 1, 1))
  soft(I[174], "Material", Enum.Material.SmoothPlastic)
  soft(I[174], "Transparency", 1)
  pcall(function() I[174].DoubleSided = true end)
  I[174].Anchored = true; I[174].CanCollide = false; I[174].CanQuery = false; I[174].CanTouch = false; I[174].CastShadow = false
  I[174].Parent = folder
  I[175] = Instance.new("SurfaceAppearance"); I[175].Name = "Look"
  I[175]:SetAttribute("SimPath", "Slab2_10.Look")
  soft(I[175], "Color", Color3.new(0.5, 0.44, 0.4))
  I[175].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[175], tex(assets, "sim:stone_cel__em"))
  soft(I[175], "EmissiveStrength", 0.3)
  soft(I[175], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[175].Parent = I[174]
  I[176] = meshPart(assets, "sim:rock_1"); I[176].Name = "Slab2_11"
  I[176]:SetAttribute("SimPath", "Slab2_11")
  soft(I[176], "CFrame", CFrame.new(-9.055, -2.3076, 4.2932, -0.6026, 0, 0.798, 0, 1, 0, -0.798, 0, -0.6026))
  soft(I[176], "Size", Vector3.new(2.7378, 2.3076, 1.6041))
  soft(I[176], "Color", Color3.new(1, 1, 1))
  soft(I[176], "Material", Enum.Material.SmoothPlastic)
  soft(I[176], "Transparency", 1)
  pcall(function() I[176].DoubleSided = true end)
  I[176].Anchored = true; I[176].CanCollide = false; I[176].CanQuery = false; I[176].CanTouch = false; I[176].CastShadow = false
  I[176].Parent = folder
  I[177] = Instance.new("SurfaceAppearance"); I[177].Name = "Look"
  I[177]:SetAttribute("SimPath", "Slab2_11.Look")
  soft(I[177], "Color", Color3.new(0.5, 0.44, 0.4))
  I[177].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[177], tex(assets, "sim:stone_cel__em"))
  soft(I[177], "EmissiveStrength", 0.3)
  soft(I[177], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[177].Parent = I[176]
  I[178] = meshPart(assets, "sim:rock_1"); I[178].Name = "Slab2_12"
  I[178]:SetAttribute("SimPath", "Slab2_12")
  soft(I[178], "CFrame", CFrame.new(-11.119, -2.3076, 0.1482, -0.2737, 0, 0.9618, 0, 1, 0, -0.9618, 0, -0.2737))
  soft(I[178], "Size", Vector3.new(2.7378, 2.3076, 1.6041))
  soft(I[178], "Color", Color3.new(1, 1, 1))
  soft(I[178], "Material", Enum.Material.SmoothPlastic)
  soft(I[178], "Transparency", 1)
  pcall(function() I[178].DoubleSided = true end)
  I[178].Anchored = true; I[178].CanCollide = false; I[178].CanQuery = false; I[178].CanTouch = false; I[178].CastShadow = false
  I[178].Parent = folder
  I[179] = Instance.new("SurfaceAppearance"); I[179].Name = "Look"
  I[179]:SetAttribute("SimPath", "Slab2_12.Look")
  soft(I[179], "Color", Color3.new(0.5, 0.44, 0.4))
  I[179].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[179], tex(assets, "sim:stone_cel__em"))
  soft(I[179], "EmissiveStrength", 0.3)
  soft(I[179], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[179].Parent = I[178]
  I[180] = meshPart(assets, "sim:rock_3"); I[180].Name = "Slab2_13"
  I[180]:SetAttribute("SimPath", "Slab2_13")
  soft(I[180], "CFrame", CFrame.new(-11.5463, -1.8144, -4.4626, 0.0923, 0, 0.9957, 0, 1, 0, -0.9957, 0, 0.0923))
  soft(I[180], "Size", Vector3.new(3.0723, 1.8144, 2.6804))
  soft(I[180], "Color", Color3.new(1, 1, 1))
  soft(I[180], "Material", Enum.Material.SmoothPlastic)
  soft(I[180], "Transparency", 1)
  pcall(function() I[180].DoubleSided = true end)
  I[180].Anchored = true; I[180].CanCollide = false; I[180].CanQuery = false; I[180].CanTouch = false; I[180].CastShadow = false
  I[180].Parent = folder
  I[181] = Instance.new("SurfaceAppearance"); I[181].Name = "Look"
  I[181]:SetAttribute("SimPath", "Slab2_13.Look")
  soft(I[181], "Color", Color3.new(0.5, 0.44, 0.4))
  I[181].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[181], tex(assets, "sim:stone_cel__em"))
  soft(I[181], "EmissiveStrength", 0.3)
  soft(I[181], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[181].Parent = I[180]
  I[182] = meshPart(assets, "sim:rock_1"); I[182].Name = "Slab2_14"
  I[182]:SetAttribute("SimPath", "Slab2_14")
  soft(I[182], "CFrame", CFrame.new(-10.2791, -2.3076, -8.9163, 0.4457, 0, 0.8952, 0, 1, 0, -0.8952, 0, 0.4457))
  soft(I[182], "Size", Vector3.new(2.7378, 2.3076, 1.6041))
  soft(I[182], "Color", Color3.new(1, 1, 1))
  soft(I[182], "Material", Enum.Material.SmoothPlastic)
  soft(I[182], "Transparency", 1)
  pcall(function() I[182].DoubleSided = true end)
  I[182].Anchored = true; I[182].CanCollide = false; I[182].CanQuery = false; I[182].CanTouch = false; I[182].CastShadow = false
  I[182].Parent = folder
  I[183] = Instance.new("SurfaceAppearance"); I[183].Name = "Look"
  I[183]:SetAttribute("SimPath", "Slab2_14.Look")
  soft(I[183], "Color", Color3.new(0.5, 0.44, 0.4))
  I[183].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[183], tex(assets, "sim:stone_cel__em"))
  soft(I[183], "EmissiveStrength", 0.3)
  soft(I[183], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[183].Parent = I[182]
  I[184] = meshPart(assets, "sim:rock_1"); I[184].Name = "Slab2_15"
  I[184]:SetAttribute("SimPath", "Slab2_15")
  soft(I[184], "CFrame", CFrame.new(-7.4886, -2.3076, -12.6115, 0.739, 0, 0.6737, 0, 1, 0, -0.6737, 0, 0.739))
  soft(I[184], "Size", Vector3.new(2.7378, 2.3076, 1.6041))
  soft(I[184], "Color", Color3.new(1, 1, 1))
  soft(I[184], "Material", Enum.Material.SmoothPlastic)
  soft(I[184], "Transparency", 1)
  pcall(function() I[184].DoubleSided = true end)
  I[184].Anchored = true; I[184].CanCollide = false; I[184].CanQuery = false; I[184].CanTouch = false; I[184].CastShadow = false
  I[184].Parent = folder
  I[185] = Instance.new("SurfaceAppearance"); I[185].Name = "Look"
  I[185]:SetAttribute("SimPath", "Slab2_15.Look")
  soft(I[185], "Color", Color3.new(0.5, 0.44, 0.4))
  I[185].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[185], tex(assets, "sim:stone_cel__em"))
  soft(I[185], "EmissiveStrength", 0.3)
  soft(I[185], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[185].Parent = I[184]
  I[186] = meshPart(assets, "sim:rock_3"); I[186].Name = "Slab2_16"
  I[186]:SetAttribute("SimPath", "Slab2_16")
  soft(I[186], "CFrame", CFrame.new(-3.5516, -1.8144, -15.0492, 0.9325, 0, 0.3612, 0, 1, 0, -0.3612, 0, 0.9325))
  soft(I[186], "Size", Vector3.new(3.0723, 1.8144, 2.6804))
  soft(I[186], "Color", Color3.new(1, 1, 1))
  soft(I[186], "Material", Enum.Material.SmoothPlastic)
  soft(I[186], "Transparency", 1)
  pcall(function() I[186].DoubleSided = true end)
  I[186].Anchored = true; I[186].CanCollide = false; I[186].CanQuery = false; I[186].CanTouch = false; I[186].CastShadow = false
  I[186].Parent = folder
  I[187] = Instance.new("SurfaceAppearance"); I[187].Name = "Look"
  I[187]:SetAttribute("SimPath", "Slab2_16.Look")
  soft(I[187], "Color", Color3.new(0.5, 0.44, 0.4))
  I[187].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[187], tex(assets, "sim:stone_cel__em"))
  soft(I[187], "EmissiveStrength", 0.3)
  soft(I[187], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[187].Parent = I[186]
  I[188] = Instance.new("Part"); I[188].Name = "Wave2"
  I[188]:SetAttribute("SimPath", "Wave2")
  soft(I[188], "CFrame", CFrame.new(1, 1.5, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[188], "Size", Vector3.new(25.2, 0.4, 25.2))
  soft(I[188], "Transparency", 1)
  I[188].Anchored = true; I[188].CanCollide = false; I[188].CanQuery = false; I[188].CanTouch = false; I[188].CastShadow = false
  I[188].Parent = folder
  I[189] = Instance.new("ParticleEmitter"); I[189].Name = "Fire"
  I[189]:SetAttribute("SimPath", "Wave2.Fire")
  soft(I[189], "Acceleration", Vector3.new(0, 6.272, 0))
  soft(I[189], "Brightness", 6)
  soft(I[189], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.35, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[189], "Enabled", true)
  soft(I[189], "Lifetime", NumberRange.new(0.33, 0.63))
  soft(I[189], "LightEmission", 0.3)
  soft(I[189], "LightInfluence", 0)
  soft(I[189], "Orientation", Enum.ParticleOrientation.FacingCameraWorldUp)
  soft(I[189], "Rate", 0)
  soft(I[189], "Rotation", NumberRange.new(-12, 12))
  soft(I[189], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[189], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[189], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.3, 2.7, 0.5), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[189], "Speed", NumberRange.new(0.1476, 0.7378))
  soft(I[189], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.8, 0)}))
  I[189].Texture = tex(assets, "sim:flame_tongue")
  soft(I[189], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.6, 0.25, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[189], "ZOffset", 1)
  I[189].Rate = 0
  I[189].Parent = I[188]
  I[190] = Instance.new("ParticleEmitter"); I[190].Name = "Spit"
  I[190]:SetAttribute("SimPath", "Wave2.Spit")
  soft(I[190], "Acceleration", Vector3.new(0, 13.59, 0))
  soft(I[190], "Brightness", 4)
  soft(I[190], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[190], "Enabled", true)
  soft(I[190], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[190], "LightEmission", 1)
  soft(I[190], "LightInfluence", 0)
  soft(I[190], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[190], "Rate", 0)
  soft(I[190], "Rotation", NumberRange.new(90, 90))
  soft(I[190], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[190], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[190], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[190], "Speed", NumberRange.new(2.9512, 8.8535))
  soft(I[190], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4, 0), NumberSequenceKeypoint.new(1, 1.4, 0)}))
  I[190].Texture = tex(assets, "sim:spark_needle")
  I[190].Rate = 0
  I[190].Parent = I[188]
  I[191] = meshPart(assets, "sim:of_gear_a"); I[191].Name = "Gear0"
  I[191]:SetAttribute("SimPath", "Gear0")
  soft(I[191], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[191], "Size", Vector3.new(1.8272, 0.3021, 1.8083))
  soft(I[191], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[191], "Material", Enum.Material.SmoothPlastic)
  soft(I[191], "Transparency", 1)
  pcall(function() I[191].DoubleSided = true end)
  I[191].Anchored = true; I[191].CanCollide = false; I[191].CanQuery = false; I[191].CanTouch = false; I[191].CastShadow = false
  I[191].Parent = folder
  I[192] = Instance.new("ParticleEmitter"); I[192].Name = "Tail"
  I[192]:SetAttribute("SimPath", "Gear0.Tail")
  soft(I[192], "Brightness", 3)
  soft(I[192], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[192], "Enabled", true)
  soft(I[192], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[192], "LightEmission", 1)
  soft(I[192], "LightInfluence", 0)
  soft(I[192], "Rate", 0)
  soft(I[192], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3661, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[192], "Speed", NumberRange.new(0, 0))
  I[192].Texture = tex(assets, "sim:glow_soft")
  I[192].Rate = 0
  I[192].Parent = I[191]
  I[193] = meshPart(assets, "sim:of_gear_a"); I[193].Name = "Gear0Glow"
  I[193]:SetAttribute("SimPath", "Gear0Glow")
  soft(I[193], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[193], "Size", Vector3.new(1.9185, 0.3172, 1.8987))
  soft(I[193], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[193], "Material", Enum.Material.Neon)
  soft(I[193], "Transparency", 1)
  pcall(function() I[193].DoubleSided = true end)
  I[193].Anchored = true; I[193].CanCollide = false; I[193].CanQuery = false; I[193].CanTouch = false; I[193].CastShadow = false
  I[193].Parent = folder
  I[194] = meshPart(assets, "sim:of_gear_b"); I[194].Name = "Gear1"
  I[194]:SetAttribute("SimPath", "Gear1")
  soft(I[194], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[194], "Size", Vector3.new(2.1092, 0.317, 2.1092))
  soft(I[194], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[194], "Material", Enum.Material.SmoothPlastic)
  soft(I[194], "Transparency", 1)
  pcall(function() I[194].DoubleSided = true end)
  I[194].Anchored = true; I[194].CanCollide = false; I[194].CanQuery = false; I[194].CanTouch = false; I[194].CastShadow = false
  I[194].Parent = folder
  I[195] = Instance.new("ParticleEmitter"); I[195].Name = "Tail"
  I[195]:SetAttribute("SimPath", "Gear1.Tail")
  soft(I[195], "Brightness", 3)
  soft(I[195], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[195], "Enabled", true)
  soft(I[195], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[195], "LightEmission", 1)
  soft(I[195], "LightInfluence", 0)
  soft(I[195], "Rate", 0)
  soft(I[195], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4227, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[195], "Speed", NumberRange.new(0, 0))
  I[195].Texture = tex(assets, "sim:glow_soft")
  I[195].Rate = 0
  I[195].Parent = I[194]
  I[196] = meshPart(assets, "sim:of_gear_b"); I[196].Name = "Gear1Glow"
  I[196]:SetAttribute("SimPath", "Gear1Glow")
  soft(I[196], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[196], "Size", Vector3.new(2.2147, 0.3329, 2.2147))
  soft(I[196], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[196], "Material", Enum.Material.Neon)
  soft(I[196], "Transparency", 1)
  pcall(function() I[196].DoubleSided = true end)
  I[196].Anchored = true; I[196].CanCollide = false; I[196].CanQuery = false; I[196].CanTouch = false; I[196].CastShadow = false
  I[196].Parent = folder
  I[197] = meshPart(assets, "sim:of_gear_a"); I[197].Name = "Gear2"
  I[197]:SetAttribute("SimPath", "Gear2")
  soft(I[197], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[197], "Size", Vector3.new(1.6658, 0.2754, 1.6486))
  soft(I[197], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[197], "Material", Enum.Material.SmoothPlastic)
  soft(I[197], "Transparency", 1)
  pcall(function() I[197].DoubleSided = true end)
  I[197].Anchored = true; I[197].CanCollide = false; I[197].CanQuery = false; I[197].CanTouch = false; I[197].CastShadow = false
  I[197].Parent = folder
  I[198] = Instance.new("ParticleEmitter"); I[198].Name = "Tail"
  I[198]:SetAttribute("SimPath", "Gear2.Tail")
  soft(I[198], "Brightness", 3)
  soft(I[198], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[198], "Enabled", true)
  soft(I[198], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[198], "LightEmission", 1)
  soft(I[198], "LightInfluence", 0)
  soft(I[198], "Rate", 0)
  soft(I[198], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3338, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[198], "Speed", NumberRange.new(0, 0))
  I[198].Texture = tex(assets, "sim:glow_soft")
  I[198].Rate = 0
  I[198].Parent = I[197]
  I[199] = meshPart(assets, "sim:of_gear_a"); I[199].Name = "Gear2Glow"
  I[199]:SetAttribute("SimPath", "Gear2Glow")
  soft(I[199], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[199], "Size", Vector3.new(1.7491, 0.2892, 1.731))
  soft(I[199], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[199], "Material", Enum.Material.Neon)
  soft(I[199], "Transparency", 1)
  pcall(function() I[199].DoubleSided = true end)
  I[199].Anchored = true; I[199].CanCollide = false; I[199].CanQuery = false; I[199].CanTouch = false; I[199].CastShadow = false
  I[199].Parent = folder
  I[200] = meshPart(assets, "sim:of_gear_b"); I[200].Name = "Gear3"
  I[200]:SetAttribute("SimPath", "Gear3")
  soft(I[200], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[200], "Size", Vector3.new(1.2797, 0.1923, 1.2797))
  soft(I[200], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[200], "Material", Enum.Material.SmoothPlastic)
  soft(I[200], "Transparency", 1)
  pcall(function() I[200].DoubleSided = true end)
  I[200].Anchored = true; I[200].CanCollide = false; I[200].CanQuery = false; I[200].CanTouch = false; I[200].CastShadow = false
  I[200].Parent = folder
  I[201] = Instance.new("ParticleEmitter"); I[201].Name = "Tail"
  I[201]:SetAttribute("SimPath", "Gear3.Tail")
  soft(I[201], "Brightness", 3)
  soft(I[201], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[201], "Enabled", true)
  soft(I[201], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[201], "LightEmission", 1)
  soft(I[201], "LightInfluence", 0)
  soft(I[201], "Rate", 0)
  soft(I[201], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2564, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[201], "Speed", NumberRange.new(0, 0))
  I[201].Texture = tex(assets, "sim:glow_soft")
  I[201].Rate = 0
  I[201].Parent = I[200]
  I[202] = meshPart(assets, "sim:of_gear_b"); I[202].Name = "Gear3Glow"
  I[202]:SetAttribute("SimPath", "Gear3Glow")
  soft(I[202], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[202], "Size", Vector3.new(1.3437, 0.202, 1.3437))
  soft(I[202], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[202], "Material", Enum.Material.Neon)
  soft(I[202], "Transparency", 1)
  pcall(function() I[202].DoubleSided = true end)
  I[202].Anchored = true; I[202].CanCollide = false; I[202].CanQuery = false; I[202].CanTouch = false; I[202].CastShadow = false
  I[202].Parent = folder
  I[203] = meshPart(assets, "sim:of_gear_a"); I[203].Name = "Gear4"
  I[203]:SetAttribute("SimPath", "Gear4")
  soft(I[203], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[203], "Size", Vector3.new(1.993, 0.3295, 1.9725))
  soft(I[203], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[203], "Material", Enum.Material.SmoothPlastic)
  soft(I[203], "Transparency", 1)
  pcall(function() I[203].DoubleSided = true end)
  I[203].Anchored = true; I[203].CanCollide = false; I[203].CanQuery = false; I[203].CanTouch = false; I[203].CastShadow = false
  I[203].Parent = folder
  I[204] = Instance.new("ParticleEmitter"); I[204].Name = "Tail"
  I[204]:SetAttribute("SimPath", "Gear4.Tail")
  soft(I[204], "Brightness", 3)
  soft(I[204], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[204], "Enabled", true)
  soft(I[204], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[204], "LightEmission", 1)
  soft(I[204], "LightInfluence", 0)
  soft(I[204], "Rate", 0)
  soft(I[204], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3994, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[204], "Speed", NumberRange.new(0, 0))
  I[204].Texture = tex(assets, "sim:glow_soft")
  I[204].Rate = 0
  I[204].Parent = I[203]
  I[205] = meshPart(assets, "sim:of_gear_a"); I[205].Name = "Gear4Glow"
  I[205]:SetAttribute("SimPath", "Gear4Glow")
  soft(I[205], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[205], "Size", Vector3.new(2.0927, 0.346, 2.0711))
  soft(I[205], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[205], "Material", Enum.Material.Neon)
  soft(I[205], "Transparency", 1)
  pcall(function() I[205].DoubleSided = true end)
  I[205].Anchored = true; I[205].CanCollide = false; I[205].CanQuery = false; I[205].CanTouch = false; I[205].CastShadow = false
  I[205].Parent = folder
  I[206] = meshPart(assets, "sim:of_gear_b"); I[206].Name = "Gear5"
  I[206]:SetAttribute("SimPath", "Gear5")
  soft(I[206], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[206], "Size", Vector3.new(1.8117, 0.2723, 1.8117))
  soft(I[206], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[206], "Material", Enum.Material.SmoothPlastic)
  soft(I[206], "Transparency", 1)
  pcall(function() I[206].DoubleSided = true end)
  I[206].Anchored = true; I[206].CanCollide = false; I[206].CanQuery = false; I[206].CanTouch = false; I[206].CastShadow = false
  I[206].Parent = folder
  I[207] = Instance.new("ParticleEmitter"); I[207].Name = "Tail"
  I[207]:SetAttribute("SimPath", "Gear5.Tail")
  soft(I[207], "Brightness", 3)
  soft(I[207], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[207], "Enabled", true)
  soft(I[207], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[207], "LightEmission", 1)
  soft(I[207], "LightInfluence", 0)
  soft(I[207], "Rate", 0)
  soft(I[207], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.363, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[207], "Speed", NumberRange.new(0, 0))
  I[207].Texture = tex(assets, "sim:glow_soft")
  I[207].Rate = 0
  I[207].Parent = I[206]
  I[208] = meshPart(assets, "sim:of_gear_b"); I[208].Name = "Gear5Glow"
  I[208]:SetAttribute("SimPath", "Gear5Glow")
  soft(I[208], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[208], "Size", Vector3.new(1.9023, 0.2859, 1.9023))
  soft(I[208], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[208], "Material", Enum.Material.Neon)
  soft(I[208], "Transparency", 1)
  pcall(function() I[208].DoubleSided = true end)
  I[208].Anchored = true; I[208].CanCollide = false; I[208].CanQuery = false; I[208].CanTouch = false; I[208].CastShadow = false
  I[208].Parent = folder
  I[209] = meshPart(assets, "sim:of_gear_a"); I[209].Name = "Gear6"
  I[209]:SetAttribute("SimPath", "Gear6")
  soft(I[209], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[209], "Size", Vector3.new(1.6688, 0.2759, 1.6515))
  soft(I[209], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[209], "Material", Enum.Material.SmoothPlastic)
  soft(I[209], "Transparency", 1)
  pcall(function() I[209].DoubleSided = true end)
  I[209].Anchored = true; I[209].CanCollide = false; I[209].CanQuery = false; I[209].CanTouch = false; I[209].CastShadow = false
  I[209].Parent = folder
  I[210] = Instance.new("ParticleEmitter"); I[210].Name = "Tail"
  I[210]:SetAttribute("SimPath", "Gear6.Tail")
  soft(I[210], "Brightness", 3)
  soft(I[210], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[210], "Enabled", true)
  soft(I[210], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[210], "LightEmission", 1)
  soft(I[210], "LightInfluence", 0)
  soft(I[210], "Rate", 0)
  soft(I[210], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3344, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[210], "Speed", NumberRange.new(0, 0))
  I[210].Texture = tex(assets, "sim:glow_soft")
  I[210].Rate = 0
  I[210].Parent = I[209]
  I[211] = meshPart(assets, "sim:of_gear_a"); I[211].Name = "Gear6Glow"
  I[211]:SetAttribute("SimPath", "Gear6Glow")
  soft(I[211], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[211], "Size", Vector3.new(1.7522, 0.2897, 1.7341))
  soft(I[211], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[211], "Material", Enum.Material.Neon)
  soft(I[211], "Transparency", 1)
  pcall(function() I[211].DoubleSided = true end)
  I[211].Anchored = true; I[211].CanCollide = false; I[211].CanQuery = false; I[211].CanTouch = false; I[211].CastShadow = false
  I[211].Parent = folder
  I[212] = meshPart(assets, "sim:of_gear_b"); I[212].Name = "Gear7"
  I[212]:SetAttribute("SimPath", "Gear7")
  soft(I[212], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[212], "Size", Vector3.new(2.2102, 0.3322, 2.2102))
  soft(I[212], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[212], "Material", Enum.Material.SmoothPlastic)
  soft(I[212], "Transparency", 1)
  pcall(function() I[212].DoubleSided = true end)
  I[212].Anchored = true; I[212].CanCollide = false; I[212].CanQuery = false; I[212].CanTouch = false; I[212].CastShadow = false
  I[212].Parent = folder
  I[213] = Instance.new("ParticleEmitter"); I[213].Name = "Tail"
  I[213]:SetAttribute("SimPath", "Gear7.Tail")
  soft(I[213], "Brightness", 3)
  soft(I[213], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[213], "Enabled", true)
  soft(I[213], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[213], "LightEmission", 1)
  soft(I[213], "LightInfluence", 0)
  soft(I[213], "Rate", 0)
  soft(I[213], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4429, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[213], "Speed", NumberRange.new(0, 0))
  I[213].Texture = tex(assets, "sim:glow_soft")
  I[213].Rate = 0
  I[213].Parent = I[212]
  I[214] = meshPart(assets, "sim:of_gear_b"); I[214].Name = "Gear7Glow"
  I[214]:SetAttribute("SimPath", "Gear7Glow")
  soft(I[214], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[214], "Size", Vector3.new(2.3207, 0.3488, 2.3207))
  soft(I[214], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[214], "Material", Enum.Material.Neon)
  soft(I[214], "Transparency", 1)
  pcall(function() I[214].DoubleSided = true end)
  I[214].Anchored = true; I[214].CanCollide = false; I[214].CanQuery = false; I[214].CanTouch = false; I[214].CastShadow = false
  I[214].Parent = folder
  I[215] = meshPart(assets, "sim:of_gear_a"); I[215].Name = "Gear8"
  I[215]:SetAttribute("SimPath", "Gear8")
  soft(I[215], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[215], "Size", Vector3.new(2.2277, 0.3683, 2.2047))
  soft(I[215], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[215], "Material", Enum.Material.SmoothPlastic)
  soft(I[215], "Transparency", 1)
  pcall(function() I[215].DoubleSided = true end)
  I[215].Anchored = true; I[215].CanCollide = false; I[215].CanQuery = false; I[215].CanTouch = false; I[215].CastShadow = false
  I[215].Parent = folder
  I[216] = Instance.new("ParticleEmitter"); I[216].Name = "Tail"
  I[216]:SetAttribute("SimPath", "Gear8.Tail")
  soft(I[216], "Brightness", 3)
  soft(I[216], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[216], "Enabled", true)
  soft(I[216], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[216], "LightEmission", 1)
  soft(I[216], "LightInfluence", 0)
  soft(I[216], "Rate", 0)
  soft(I[216], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4464, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[216], "Speed", NumberRange.new(0, 0))
  I[216].Texture = tex(assets, "sim:glow_soft")
  I[216].Rate = 0
  I[216].Parent = I[215]
  I[217] = meshPart(assets, "sim:of_gear_a"); I[217].Name = "Gear8Glow"
  I[217]:SetAttribute("SimPath", "Gear8Glow")
  soft(I[217], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[217], "Size", Vector3.new(2.3391, 0.3867, 2.315))
  soft(I[217], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[217], "Material", Enum.Material.Neon)
  soft(I[217], "Transparency", 1)
  pcall(function() I[217].DoubleSided = true end)
  I[217].Anchored = true; I[217].CanCollide = false; I[217].CanQuery = false; I[217].CanTouch = false; I[217].CastShadow = false
  I[217].Parent = folder
  I[218] = meshPart(assets, "sim:of_gear_b"); I[218].Name = "Gear9"
  I[218]:SetAttribute("SimPath", "Gear9")
  soft(I[218], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[218], "Size", Vector3.new(1.3599, 0.2044, 1.3599))
  soft(I[218], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[218], "Material", Enum.Material.SmoothPlastic)
  soft(I[218], "Transparency", 1)
  pcall(function() I[218].DoubleSided = true end)
  I[218].Anchored = true; I[218].CanCollide = false; I[218].CanQuery = false; I[218].CanTouch = false; I[218].CastShadow = false
  I[218].Parent = folder
  I[219] = Instance.new("ParticleEmitter"); I[219].Name = "Tail"
  I[219]:SetAttribute("SimPath", "Gear9.Tail")
  soft(I[219], "Brightness", 3)
  soft(I[219], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[219], "Enabled", true)
  soft(I[219], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[219], "LightEmission", 1)
  soft(I[219], "LightInfluence", 0)
  soft(I[219], "Rate", 0)
  soft(I[219], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2725, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[219], "Speed", NumberRange.new(0, 0))
  I[219].Texture = tex(assets, "sim:glow_soft")
  I[219].Rate = 0
  I[219].Parent = I[218]
  I[220] = meshPart(assets, "sim:of_gear_b"); I[220].Name = "Gear9Glow"
  I[220]:SetAttribute("SimPath", "Gear9Glow")
  soft(I[220], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[220], "Size", Vector3.new(1.4279, 0.2146, 1.4279))
  soft(I[220], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[220], "Material", Enum.Material.Neon)
  soft(I[220], "Transparency", 1)
  pcall(function() I[220].DoubleSided = true end)
  I[220].Anchored = true; I[220].CanCollide = false; I[220].CanQuery = false; I[220].CanTouch = false; I[220].CastShadow = false
  I[220].Parent = folder
  I[221] = meshPart(assets, "sim:of_bolt"); I[221].Name = "GearBolt0"
  I[221]:SetAttribute("SimPath", "GearBolt0")
  soft(I[221], "CFrame", CFrame.new(1.0531, 1.422, -3.1753, 0.9164, 0, 0.4002, -0.2843, -0.7039, 0.6509, 0.2817, -0.7103, -0.6451))
  soft(I[221], "Size", Vector3.new(0.3311, 0.5047, 0.3824))
  soft(I[221], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[221], "Material", Enum.Material.SmoothPlastic)
  soft(I[221], "Transparency", 1)
  pcall(function() I[221].DoubleSided = true end)
  I[221].Anchored = true; I[221].CanCollide = false; I[221].CanQuery = false; I[221].CanTouch = false; I[221].CastShadow = false
  I[221].Parent = folder
  I[222] = meshPart(assets, "sim:of_bolt"); I[222].Name = "GearBolt1"
  I[222]:SetAttribute("SimPath", "GearBolt1")
  soft(I[222], "CFrame", CFrame.new(1.0278, 1.6448, -3.0943, 0.0517, 0, -0.9987, -0.391, 0.9202, -0.0202, 0.9189, 0.3916, 0.0476))
  soft(I[222], "Size", Vector3.new(0.4512, 0.6877, 0.521))
  soft(I[222], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[222], "Material", Enum.Material.SmoothPlastic)
  soft(I[222], "Transparency", 1)
  pcall(function() I[222].DoubleSided = true end)
  I[222].Anchored = true; I[222].CanCollide = false; I[222].CanQuery = false; I[222].CanTouch = false; I[222].CastShadow = false
  I[222].Parent = folder
  I[223] = meshPart(assets, "sim:of_bolt"); I[223].Name = "GearBolt2"
  I[223]:SetAttribute("SimPath", "GearBolt2")
  soft(I[223], "CFrame", CFrame.new(1.5227, 1.7273, -3.7831, 0.2059, 0, 0.9786, 0.738, 0.6567, -0.1553, -0.6427, 0.7541, 0.1352))
  soft(I[223], "Size", Vector3.new(0.3705, 0.5647, 0.4278))
  soft(I[223], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[223], "Material", Enum.Material.SmoothPlastic)
  soft(I[223], "Transparency", 1)
  pcall(function() I[223].DoubleSided = true end)
  I[223].Anchored = true; I[223].CanCollide = false; I[223].CanQuery = false; I[223].CanTouch = false; I[223].CastShadow = false
  I[223].Parent = folder
  I[224] = meshPart(assets, "sim:of_bolt"); I[224].Name = "GearBolt3"
  I[224]:SetAttribute("SimPath", "GearBolt3")
  soft(I[224], "CFrame", CFrame.new(1.4277, 1.7946, -3.0945, 0.6405, 0, -0.768, -0.6563, 0.5193, -0.5474, 0.3988, 0.8546, 0.3326))
  soft(I[224], "Size", Vector3.new(0.4628, 0.7054, 0.5344))
  soft(I[224], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[224], "Material", Enum.Material.SmoothPlastic)
  soft(I[224], "Transparency", 1)
  pcall(function() I[224].DoubleSided = true end)
  I[224].Anchored = true; I[224].CanCollide = false; I[224].CanQuery = false; I[224].CanTouch = false; I[224].CastShadow = false
  I[224].Parent = folder
  I[225] = meshPart(assets, "sim:of_bolt"); I[225].Name = "GearBolt4"
  I[225]:SetAttribute("SimPath", "GearBolt4")
  soft(I[225], "CFrame", CFrame.new(1.3607, 1.4463, -3.7191, 0.1178, 0, -0.993, -0.9555, -0.2723, -0.1133, -0.2704, 0.9622, -0.0321))
  soft(I[225], "Size", Vector3.new(0.3026, 0.4613, 0.3495))
  soft(I[225], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[225], "Material", Enum.Material.SmoothPlastic)
  soft(I[225], "Transparency", 1)
  pcall(function() I[225].DoubleSided = true end)
  I[225].Anchored = true; I[225].CanCollide = false; I[225].CanQuery = false; I[225].CanTouch = false; I[225].CastShadow = false
  I[225].Parent = folder
  I[226] = meshPart(assets, "sim:of_bolt"); I[226].Name = "GearBolt5"
  I[226]:SetAttribute("SimPath", "GearBolt5")
  soft(I[226], "CFrame", CFrame.new(1.1197, 1.2188, -3.6631, -0.7686, 0, -0.6397, -0.3497, -0.8373, 0.4202, -0.5356, 0.5467, 0.6436))
  soft(I[226], "Size", Vector3.new(0.3004, 0.458, 0.3469))
  soft(I[226], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[226], "Material", Enum.Material.SmoothPlastic)
  soft(I[226], "Transparency", 1)
  pcall(function() I[226].DoubleSided = true end)
  I[226].Anchored = true; I[226].CanCollide = false; I[226].CanQuery = false; I[226].CanTouch = false; I[226].CastShadow = false
  I[226].Parent = folder
  I[227] = meshPart(assets, "sim:of_bolt"); I[227].Name = "GearBolt6"
  I[227]:SetAttribute("SimPath", "GearBolt6")
  soft(I[227], "CFrame", CFrame.new(1.1442, 1.7644, -3.2916, -0.1855, 0, -0.9827, -0.4117, -0.908, 0.0777, -0.8922, 0.419, 0.1684))
  soft(I[227], "Size", Vector3.new(0.3923, 0.598, 0.453))
  soft(I[227], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[227], "Material", Enum.Material.SmoothPlastic)
  soft(I[227], "Transparency", 1)
  pcall(function() I[227].DoubleSided = true end)
  I[227].Anchored = true; I[227].CanCollide = false; I[227].CanQuery = false; I[227].CanTouch = false; I[227].CastShadow = false
  I[227].Parent = folder
  I[228] = meshPart(assets, "sim:of_bolt"); I[228].Name = "GearBolt7"
  I[228]:SetAttribute("SimPath", "GearBolt7")
  soft(I[228], "CFrame", CFrame.new(1.1528, 1.4798, -3.0849, -0.2672, 0, -0.9636, -0.7703, -0.6008, 0.2136, -0.579, 0.7994, 0.1605))
  soft(I[228], "Size", Vector3.new(0.2972, 0.453, 0.3432))
  soft(I[228], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[228], "Material", Enum.Material.SmoothPlastic)
  soft(I[228], "Transparency", 1)
  pcall(function() I[228].DoubleSided = true end)
  I[228].Anchored = true; I[228].CanCollide = false; I[228].CanQuery = false; I[228].CanTouch = false; I[228].CastShadow = false
  I[228].Parent = folder
  I[229] = meshPart(assets, "sim:of_bolt"); I[229].Name = "GearBolt8"
  I[229]:SetAttribute("SimPath", "GearBolt8")
  soft(I[229], "CFrame", CFrame.new(1.1147, 1.3802, -3.4474, 0.9857, 0, 0.1683, -0.1667, 0.1395, 0.9761, -0.0235, -0.9902, 0.1375))
  soft(I[229], "Size", Vector3.new(0.3561, 0.5428, 0.4112))
  soft(I[229], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[229], "Material", Enum.Material.SmoothPlastic)
  soft(I[229], "Transparency", 1)
  pcall(function() I[229].DoubleSided = true end)
  I[229].Anchored = true; I[229].CanCollide = false; I[229].CanQuery = false; I[229].CanTouch = false; I[229].CastShadow = false
  I[229].Parent = folder
  I[230] = meshPart(assets, "sim:of_bolt"); I[230].Name = "GearBolt9"
  I[230]:SetAttribute("SimPath", "GearBolt9")
  soft(I[230], "CFrame", CFrame.new(1.4002, 1.4631, -2.8734, -0.5183, 0, 0.8552, 0.7476, 0.4857, 0.453, -0.4154, 0.8741, -0.2517))
  soft(I[230], "Size", Vector3.new(0.3494, 0.5325, 0.4034))
  soft(I[230], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[230], "Material", Enum.Material.SmoothPlastic)
  soft(I[230], "Transparency", 1)
  pcall(function() I[230].DoubleSided = true end)
  I[230].Anchored = true; I[230].CanCollide = false; I[230].CanQuery = false; I[230].CanTouch = false; I[230].CastShadow = false
  I[230].Parent = folder
  I[231] = Instance.new("Part"); I[231].Name = "Lamp"
  I[231]:SetAttribute("SimPath", "Lamp")
  soft(I[231], "CFrame", CFrame.new(1, 4, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[231], "Size", Vector3.new(1, 1, 1))
  soft(I[231], "Transparency", 1)
  I[231].Anchored = true; I[231].CanCollide = false; I[231].CanQuery = false; I[231].CanTouch = false; I[231].CastShadow = false
  I[231].Parent = folder
  I[232] = Instance.new("PointLight"); I[232].Name = "L"
  I[232]:SetAttribute("SimPath", "Lamp.L")
  soft(I[232], "Brightness", 0)
  soft(I[232], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[232], "Enabled", true)
  soft(I[232], "Range", 34)
  I[232].Parent = I[231]
  I[233] = Instance.new("Part"); I[233].Name = "Late0"
  I[233]:SetAttribute("SimPath", "Late0")
  soft(I[233], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[233], "Size", Vector3.new(9, 2.4, 9))
  soft(I[233], "Transparency", 1)
  I[233].Anchored = true; I[233].CanCollide = false; I[233].CanQuery = false; I[233].CanTouch = false; I[233].CastShadow = false
  I[233].Parent = folder
  I[234] = Instance.new("ParticleEmitter"); I[234].Name = "Mote"
  I[234]:SetAttribute("SimPath", "Late0.Mote")
  soft(I[234], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[234], "Brightness", 6)
  soft(I[234], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[234], "Drag", 0.6)
  soft(I[234], "Enabled", true)
  soft(I[234], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[234], "LightEmission", 1)
  soft(I[234], "LightInfluence", 0)
  soft(I[234], "Rate", 0)
  soft(I[234], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[234], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.21, 0.08), NumberSequenceKeypoint.new(0.7, 0.15, 0.06), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[234], "Speed", NumberRange.new(0.4, 1.6))
  I[234].Texture = tex(assets, "sim:glow_soft")
  I[234].Rate = 0
  I[234].Parent = I[233]
  I[235] = Instance.new("ParticleEmitter"); I[235].Name = "Wink"
  I[235]:SetAttribute("SimPath", "Late0.Wink")
  soft(I[235], "Brightness", 4)
  soft(I[235], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[235], "Enabled", true)
  soft(I[235], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[235], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[235], "FlipbookStartRandom", true)
  soft(I[235], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[235], "LightEmission", 0.9)
  soft(I[235], "LightInfluence", 0)
  soft(I[235], "Rate", 0)
  soft(I[235], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[235], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[235], "Speed", NumberRange.new(0.1, 0.1))
  I[235].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[235], "ZOffset", 2)
  I[235].Rate = 0
  I[235].Parent = I[233]
  I[236] = Instance.new("Part"); I[236].Name = "Late0Floor"
  I[236]:SetAttribute("SimPath", "Late0Floor")
  soft(I[236], "CFrame", CFrame.new(1, 0.4, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[236], "Size", Vector3.new(1, 1, 1))
  soft(I[236], "Transparency", 1)
  I[236].Anchored = true; I[236].CanCollide = false; I[236].CanQuery = false; I[236].CanTouch = false; I[236].CastShadow = false
  I[236].Parent = folder
  I[237] = Instance.new("Attachment"); I[237].Name = "A"
  I[237]:SetAttribute("SimPath", "Late0Floor.A")
  soft(I[237], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[237].Parent = I[236]
  I[238] = Instance.new("ParticleEmitter"); I[238].Name = "Ring"
  I[238]:SetAttribute("SimPath", "Late0Floor.A.Ring")
  soft(I[238], "Brightness", 4)
  soft(I[238], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[238], "Enabled", true)
  soft(I[238], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[238], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[238], "FlipbookBlendFrames", false)
  soft(I[238], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[238], "LightEmission", 0.4)
  soft(I[238], "LightInfluence", 0)
  soft(I[238], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[238], "Rate", 0)
  soft(I[238], "Rotation", NumberRange.new(0, 360))
  soft(I[238], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(0.4, 8.5, 0), NumberSequenceKeypoint.new(1, 12, 0)}))
  soft(I[238], "Speed", NumberRange.new(0.01, 0.01))
  I[238].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[238], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[238].Rate = 0
  I[238].Parent = I[237]
  I[239] = Instance.new("ParticleEmitter"); I[239].Name = "Pool"
  I[239]:SetAttribute("SimPath", "Late0Floor.A.Pool")
  soft(I[239], "Brightness", 2)
  soft(I[239], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[239], "Enabled", true)
  soft(I[239], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[239], "LightEmission", 0.8)
  soft(I[239], "LightInfluence", 0)
  soft(I[239], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[239], "Rate", 0)
  soft(I[239], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6, 0), NumberSequenceKeypoint.new(1, 8.5, 0)}))
  soft(I[239], "Speed", NumberRange.new(0.01, 0.01))
  I[239].Texture = tex(assets, "sim:glow_falloff")
  soft(I[239], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[239].Rate = 0
  I[239].Parent = I[237]
  I[240] = Instance.new("Part"); I[240].Name = "Late1"
  I[240]:SetAttribute("SimPath", "Late1")
  soft(I[240], "CFrame", CFrame.new(0, 1.2, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[240], "Size", Vector3.new(9, 2.4, 9))
  soft(I[240], "Transparency", 1)
  I[240].Anchored = true; I[240].CanCollide = false; I[240].CanQuery = false; I[240].CanTouch = false; I[240].CastShadow = false
  I[240].Parent = folder
  I[241] = Instance.new("ParticleEmitter"); I[241].Name = "Mote"
  I[241]:SetAttribute("SimPath", "Late1.Mote")
  soft(I[241], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[241], "Brightness", 6)
  soft(I[241], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[241], "Drag", 0.6)
  soft(I[241], "Enabled", true)
  soft(I[241], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[241], "LightEmission", 1)
  soft(I[241], "LightInfluence", 0)
  soft(I[241], "Rate", 0)
  soft(I[241], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[241], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.21, 0.08), NumberSequenceKeypoint.new(0.7, 0.15, 0.06), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[241], "Speed", NumberRange.new(0.4, 1.6))
  I[241].Texture = tex(assets, "sim:glow_soft")
  I[241].Rate = 0
  I[241].Parent = I[240]
  I[242] = Instance.new("ParticleEmitter"); I[242].Name = "Wink"
  I[242]:SetAttribute("SimPath", "Late1.Wink")
  soft(I[242], "Brightness", 4)
  soft(I[242], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[242], "Enabled", true)
  soft(I[242], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[242], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[242], "FlipbookStartRandom", true)
  soft(I[242], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[242], "LightEmission", 0.9)
  soft(I[242], "LightInfluence", 0)
  soft(I[242], "Rate", 0)
  soft(I[242], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[242], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[242], "Speed", NumberRange.new(0.1, 0.1))
  I[242].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[242], "ZOffset", 2)
  I[242].Rate = 0
  I[242].Parent = I[240]
  I[243] = Instance.new("Part"); I[243].Name = "Late1Floor"
  I[243]:SetAttribute("SimPath", "Late1Floor")
  soft(I[243], "CFrame", CFrame.new(0, 0.4, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[243], "Size", Vector3.new(1, 1, 1))
  soft(I[243], "Transparency", 1)
  I[243].Anchored = true; I[243].CanCollide = false; I[243].CanQuery = false; I[243].CanTouch = false; I[243].CastShadow = false
  I[243].Parent = folder
  I[244] = Instance.new("Attachment"); I[244].Name = "A"
  I[244]:SetAttribute("SimPath", "Late1Floor.A")
  soft(I[244], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[244].Parent = I[243]
  I[245] = Instance.new("ParticleEmitter"); I[245].Name = "Ring"
  I[245]:SetAttribute("SimPath", "Late1Floor.A.Ring")
  soft(I[245], "Brightness", 4)
  soft(I[245], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[245], "Enabled", true)
  soft(I[245], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[245], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[245], "FlipbookBlendFrames", false)
  soft(I[245], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[245], "LightEmission", 0.4)
  soft(I[245], "LightInfluence", 0)
  soft(I[245], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[245], "Rate", 0)
  soft(I[245], "Rotation", NumberRange.new(0, 360))
  soft(I[245], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(0.4, 8.5, 0), NumberSequenceKeypoint.new(1, 12, 0)}))
  soft(I[245], "Speed", NumberRange.new(0.01, 0.01))
  I[245].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[245], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[245].Rate = 0
  I[245].Parent = I[244]
  I[246] = Instance.new("ParticleEmitter"); I[246].Name = "Pool"
  I[246]:SetAttribute("SimPath", "Late1Floor.A.Pool")
  soft(I[246], "Brightness", 2)
  soft(I[246], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[246], "Enabled", true)
  soft(I[246], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[246], "LightEmission", 0.8)
  soft(I[246], "LightInfluence", 0)
  soft(I[246], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[246], "Rate", 0)
  soft(I[246], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6, 0), NumberSequenceKeypoint.new(1, 8.5, 0)}))
  soft(I[246], "Speed", NumberRange.new(0.01, 0.01))
  I[246].Texture = tex(assets, "sim:glow_falloff")
  soft(I[246], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[246].Rate = 0
  I[246].Parent = I[244]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fall.T0" then I[6].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fall.T1" then I[6].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[24].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[24].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[25].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[25].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[26].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[26].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(17.5, 12.5, 12.5), Vector3.new(0.3, 2.2, -3.6)); cam.FieldOfView = 62 end
  task.delay(0.0979, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Rate = 60.23 end)
  task.delay(0.0979, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = true task.delay(0.5131, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.3934, function() local x = find(h, "Fall"); local P = {Vector3.new(1.73, 7.955, -2.184), Vector3.new(1.699, 8.341, 0.3), Vector3.new(1.394, 5.858, -3.87), Vector3.new(1.1, 0.7, -3.3)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.495, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.3934, function() local x = find(h, "Fall.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.8884, function() local x = find(h, "Fall.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.8884, function() local x = find(h, "Hit.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8884, function() local x = find(h, "Hit.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8884, function() local x = find(h, "Hit.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8884, function() local x = find(h, "Hit.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8884, function() local x = find(h, "Hit.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(34) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8884, function() local x = find(h, "HitSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(50) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8884, function() local x = find(h, "HitSky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(50) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8884, function() local x = find(h, "Floor.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8884, function() local x = find(h, "Floor.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(54) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8884, function() local x = find(h, "FloorDome"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(0.8884, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(36, 12.96, 36)}):Play() end)
  task.delay(0.8884, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1, 6.53, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1, 6.53, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.8884, function() local x = find(h, "FloorShell"); if not x then return end; x.Transparency = 0.86 end)
  task.delay(0.8884, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(33.12, 11.9232, 33.12)}):Play() end)
  task.delay(0.8884, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1, 6.0116, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1, 6.0116, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.8884, function() local x = find(h, "Gear0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8884, function() local x = find(h, "Gear0"); local P = {Vector3.new(1, 1.2, -3.3), Vector3.new(0.835, 2.939, -4.294), Vector3.new(0.67, 4.016, -5.287), Vector3.new(0.505, 4.433, -6.281), Vector3.new(0.34, 4.187, -7.275), Vector3.new(0.174, 3.281, -8.269), Vector3.new(0.009, 1.713, -9.262), Vector3.new(-0.101, 0.3, -9.925)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0194, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4394); local ang = math.rad(373.977 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4394 then c:Disconnect() end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear0Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.8884, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(1, 1.2, -3.3), Vector3.new(0.835, 2.939, -4.294), Vector3.new(0.67, 4.016, -5.287), Vector3.new(0.505, 4.433, -6.281), Vector3.new(0.34, 4.187, -7.275), Vector3.new(0.174, 3.281, -8.269), Vector3.new(0.009, 1.713, -9.262), Vector3.new(-0.101, 0.3, -9.925)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0194, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4394); local ang = math.rad(373.977 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4394 then c:Disconnect() end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.8884, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Enabled = true task.delay(0.6896, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.8884, function() local x = find(h, "Gear1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8884, function() local x = find(h, "Gear1"); local P = {Vector3.new(1, 1.2, -3.3), Vector3.new(1.49, 2.238, -3.874), Vector3.new(1.981, 2.863, -4.447), Vector3.new(2.471, 3.073, -5.021), Vector3.new(2.961, 2.869, -5.594), Vector3.new(3.452, 2.251, -6.168), Vector3.new(3.942, 1.218, -6.741), Vector3.new(4.269, 0.3, -7.124)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9473, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.3673); local ang = math.rad(375.011 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.3673 then c:Disconnect() end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear1Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.8884, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(1, 1.2, -3.3), Vector3.new(1.49, 2.238, -3.874), Vector3.new(1.981, 2.863, -4.447), Vector3.new(2.471, 3.073, -5.021), Vector3.new(2.961, 2.869, -5.594), Vector3.new(3.452, 2.251, -6.168), Vector3.new(3.942, 1.218, -6.741), Vector3.new(4.269, 0.3, -7.124)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9473, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.3673); local ang = math.rad(375.011 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.3673 then c:Disconnect() end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.8884, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Enabled = true task.delay(0.6391, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.8884, function() local x = find(h, "Gear2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8884, function() local x = find(h, "Gear2"); local P = {Vector3.new(1, 1.2, -3.3), Vector3.new(1.754, 4.167, -3.679), Vector3.new(2.508, 6.04, -4.057), Vector3.new(3.262, 6.817, -4.436), Vector3.new(4.016, 6.5, -4.814), Vector3.new(4.77, 5.087, -5.193), Vector3.new(5.524, 2.58, -5.572), Vector3.new(6.027, 0.3, -5.824)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1459, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5659); local ang = math.rad(372.379 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5659 then c:Disconnect() end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear2Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.8884, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(1, 1.2, -3.3), Vector3.new(1.754, 4.167, -3.679), Vector3.new(2.508, 6.04, -4.057), Vector3.new(3.262, 6.817, -4.436), Vector3.new(4.016, 6.5, -4.814), Vector3.new(4.77, 5.087, -5.193), Vector3.new(5.524, 2.58, -5.572), Vector3.new(6.027, 0.3, -5.824)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1459, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5659); local ang = math.rad(372.379 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5659 then c:Disconnect() end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.8884, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Enabled = true task.delay(0.7781, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.8884, function() local x = find(h, "Gear3"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8884, function() local x = find(h, "Gear3"); local P = {Vector3.new(1, 1.2, -3.3), Vector3.new(1.84, 3.467, -2.813), Vector3.new(2.681, 4.887, -2.325), Vector3.new(3.521, 5.458, -1.838), Vector3.new(4.362, 5.182, -1.35), Vector3.new(5.202, 4.058, -0.863), Vector3.new(6.042, 2.086, -0.376), Vector3.new(6.603, 0.3, -0.051)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0738, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear3"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4938); local ang = math.rad(373.259 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4938 then c:Disconnect() end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear3Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.8884, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(1, 1.2, -3.3), Vector3.new(1.84, 3.467, -2.813), Vector3.new(2.681, 4.887, -2.325), Vector3.new(3.521, 5.458, -1.838), Vector3.new(4.362, 5.182, -1.35), Vector3.new(5.202, 4.058, -0.863), Vector3.new(6.042, 2.086, -0.376), Vector3.new(6.603, 0.3, -0.051)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0738, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear3Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4938); local ang = math.rad(373.259 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4938 then c:Disconnect() end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.8884, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Enabled = true task.delay(0.7277, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.8884, function() local x = find(h, "Gear4"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8884, function() local x = find(h, "Gear4"); local P = {Vector3.new(1, 1.2, -3.3), Vector3.new(1.609, 3.24, -2.292), Vector3.new(2.219, 4.512, -1.283), Vector3.new(2.828, 5.017, -0.275), Vector3.new(3.438, 4.754, 0.734), Vector3.new(4.047, 3.723, 1.742), Vector3.new(4.657, 1.925, 2.751), Vector3.new(5.063, 0.3, 3.423)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0504, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear4"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4704); local ang = math.rad(373.555 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4704 then c:Disconnect() end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear4Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.8884, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(1, 1.2, -3.3), Vector3.new(1.609, 3.24, -2.292), Vector3.new(2.219, 4.512, -1.283), Vector3.new(2.828, 5.017, -0.275), Vector3.new(3.438, 4.754, 0.734), Vector3.new(4.047, 3.723, 1.742), Vector3.new(4.657, 1.925, 2.751), Vector3.new(5.063, 0.3, 3.423)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0504, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear4Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4704); local ang = math.rad(373.555 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4704 then c:Disconnect() end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.8884, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Enabled = true task.delay(0.7113, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.8884, function() local x = find(h, "Gear5"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8884, function() local x = find(h, "Gear5"); local P = {Vector3.new(1, 1.2, -3.3), Vector3.new(0.919, 3.701, -2.551), Vector3.new(0.838, 5.272, -1.801), Vector3.new(0.757, 5.912, -1.052), Vector3.new(0.676, 5.622, -0.302), Vector3.new(0.595, 4.402, 0.447), Vector3.new(0.514, 2.251, 1.197), Vector3.new(0.46, 0.3, 1.696)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0979, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear5"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5179); local ang = math.rad(372.954 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5179 then c:Disconnect() end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear5Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.8884, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(1, 1.2, -3.3), Vector3.new(0.919, 3.701, -2.551), Vector3.new(0.838, 5.272, -1.801), Vector3.new(0.757, 5.912, -1.052), Vector3.new(0.676, 5.622, -0.302), Vector3.new(0.595, 4.402, 0.447), Vector3.new(0.514, 2.251, 1.197), Vector3.new(0.46, 0.3, 1.696)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0979, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear5Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5179); local ang = math.rad(372.954 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5179 then c:Disconnect() end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.8884, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Enabled = true task.delay(0.7445, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.8884, function() local x = find(h, "Gear6"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8884, function() local x = find(h, "Gear6"); local P = {Vector3.new(1, 1.2, -3.3), Vector3.new(0.645, 3.912, -2.655), Vector3.new(0.289, 5.619, -2.01), Vector3.new(-0.066, 6.321, -1.365), Vector3.new(-0.421, 6.019, -0.72), Vector3.new(-0.776, 4.712, -0.075), Vector3.new(-1.132, 2.4, 0.57), Vector3.new(-1.368, 0.3, 1)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1196, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear6"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5396); local ang = math.rad(372.688 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5396 then c:Disconnect() end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear6Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.8884, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(1, 1.2, -3.3), Vector3.new(0.645, 3.912, -2.655), Vector3.new(0.289, 5.619, -2.01), Vector3.new(-0.066, 6.321, -1.365), Vector3.new(-0.421, 6.019, -0.72), Vector3.new(-0.776, 4.712, -0.075), Vector3.new(-1.132, 2.4, 0.57), Vector3.new(-1.368, 0.3, 1)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1196, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear6Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5396); local ang = math.rad(372.688 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5396 then c:Disconnect() end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.8884, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Enabled = true task.delay(0.7597, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.8884, function() local x = find(h, "Gear7"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8884, function() local x = find(h, "Gear7"); local P = {Vector3.new(1, 1.2, -3.3), Vector3.new(-0.166, 3.615, -3.092), Vector3.new(-1.331, 5.129, -2.884), Vector3.new(-2.497, 5.744, -2.676), Vector3.new(-3.662, 5.459, -2.468), Vector3.new(-4.828, 4.275, -2.26), Vector3.new(-5.994, 2.19, -2.051), Vector3.new(-6.771, 0.3, -1.913)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.089, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear7"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.509); local ang = math.rad(373.061 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.509 then c:Disconnect() end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear7Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.8884, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(1, 1.2, -3.3), Vector3.new(-0.166, 3.615, -3.092), Vector3.new(-1.331, 5.129, -2.884), Vector3.new(-2.497, 5.744, -2.676), Vector3.new(-3.662, 5.459, -2.468), Vector3.new(-4.828, 4.275, -2.26), Vector3.new(-5.994, 2.19, -2.051), Vector3.new(-6.771, 0.3, -1.913)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.089, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear7Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.509); local ang = math.rad(373.061 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.509 then c:Disconnect() end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.8884, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Enabled = true task.delay(0.7383, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.8884, function() local x = find(h, "Gear8"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8884, function() local x = find(h, "Gear8"); local P = {Vector3.new(1, 1.2, -3.3), Vector3.new(-0.108, 3.086, -3.581), Vector3.new(-1.216, 4.258, -3.861), Vector3.new(-2.324, 4.717, -4.142), Vector3.new(-3.431, 4.463, -4.423), Vector3.new(-4.539, 3.496, -4.704), Vector3.new(-5.647, 1.816, -4.984), Vector3.new(-6.386, 0.3, -5.171)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0345, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear8"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4545); local ang = math.rad(373.771 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4545 then c:Disconnect() end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear8Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.8884, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(1, 1.2, -3.3), Vector3.new(-0.108, 3.086, -3.581), Vector3.new(-1.216, 4.258, -3.861), Vector3.new(-2.324, 4.717, -4.142), Vector3.new(-3.431, 4.463, -4.423), Vector3.new(-4.539, 3.496, -4.704), Vector3.new(-5.647, 1.816, -4.984), Vector3.new(-6.386, 0.3, -5.171)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0345, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear8Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4545); local ang = math.rad(373.771 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4545 then c:Disconnect() end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear8.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.8884, function() local x = find(h, "Gear8.Tail"); if not x then return end; x.Enabled = true task.delay(0.7002, function() local x = find(h, "Gear8.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.8884, function() local x = find(h, "Gear9"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8884, function() local x = find(h, "Gear9"); local P = {Vector3.new(1, 1.2, -3.3), Vector3.new(0.707, 2.479, -4.013), Vector3.new(0.413, 3.26, -4.727), Vector3.new(0.12, 3.541, -5.44), Vector3.new(-0.174, 3.323, -6.154), Vector3.new(-0.467, 2.605, -6.867), Vector3.new(-0.761, 1.388, -7.581), Vector3.new(-0.957, 0.3, -8.056)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9721, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear9"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.3921); local ang = math.rad(374.647 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.3921 then c:Disconnect() end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear9Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.8884, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(1, 1.2, -3.3), Vector3.new(0.707, 2.479, -4.013), Vector3.new(0.413, 3.26, -4.727), Vector3.new(0.12, 3.541, -5.44), Vector3.new(-0.174, 3.323, -6.154), Vector3.new(-0.467, 2.605, -6.867), Vector3.new(-0.761, 1.388, -7.581), Vector3.new(-0.957, 0.3, -8.056)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9721, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear9Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.3921); local ang = math.rad(374.647 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.3921 then c:Disconnect() end end) end)
  task.delay(0.8884, function() local x = find(h, "Gear9.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.8884, function() local x = find(h, "Gear9.Tail"); if not x then return end; x.Enabled = true task.delay(0.6565, function() local x = find(h, "Gear9.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.8884, function() local x = find(h, "GearBolt0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8884, function() local x = find(h, "GearBolt0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-21.84, 36.73, 2.16); x.AssemblyAngularVelocity = Vector3.new(-0.330, 1.942, -4.878) end)
  task.delay(0.8884, function() local x = find(h, "GearBolt1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8884, function() local x = find(h, "GearBolt1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(11.33, 37.58, 10.05); x.AssemblyAngularVelocity = Vector3.new(2.990, 5.880, -1.467) end)
  task.delay(0.8884, function() local x = find(h, "GearBolt2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8884, function() local x = find(h, "GearBolt2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-14.8, 27.02, -4.91); x.AssemblyAngularVelocity = Vector3.new(1.188, 1.176, 5.644) end)
  task.delay(0.8884, function() local x = find(h, "GearBolt3"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8884, function() local x = find(h, "GearBolt3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(11.44, 31.47, -2.65); x.AssemblyAngularVelocity = Vector3.new(-3.003, -6.095, 4.942) end)
  task.delay(0.8884, function() local x = find(h, "GearBolt4"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8884, function() local x = find(h, "GearBolt4"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-5.11, 37.62, 17.61); x.AssemblyAngularVelocity = Vector3.new(6.711, 0.076, 6.960) end)
  task.delay(0.8884, function() local x = find(h, "GearBolt5"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8884, function() local x = find(h, "GearBolt5"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-19.76, 27.56, -8.38); x.AssemblyAngularVelocity = Vector3.new(-0.553, 0.280, 2.009) end)
  task.delay(0.8884, function() local x = find(h, "GearBolt6"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8884, function() local x = find(h, "GearBolt6"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(2.13, 28.3, -15.99); x.AssemblyAngularVelocity = Vector3.new(1.117, -6.701, 1.617) end)
  task.delay(0.8884, function() local x = find(h, "GearBolt7"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8884, function() local x = find(h, "GearBolt7"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(19.24, 29.13, -9.65); x.AssemblyAngularVelocity = Vector3.new(1.294, -2.513, -1.900) end)
  task.delay(0.8884, function() local x = find(h, "GearBolt8"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8884, function() local x = find(h, "GearBolt8"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-19.16, 23.75, 3.34); x.AssemblyAngularVelocity = Vector3.new(-0.904, 2.766, -5.559) end)
  task.delay(0.8884, function() local x = find(h, "GearBolt9"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8884, function() local x = find(h, "GearBolt9"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-10.44, 23.82, 1.65); x.AssemblyAngularVelocity = Vector3.new(4.283, 4.726, -4.418) end)
  task.delay(0.8884, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 2 end)
  task.delay(0.8884, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.2 end)
  task.delay(0.9019, function() local x = find(h, "Hit.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(24) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9019, function() local x = find(h, "ScarCrack0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9019, function() local x = find(h, "ScarCrack0"); TweenService:Create(x, TweenInfo.new(0.162, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(34, 0.05, 34)}):Play() end)
  task.delay(0.9019, function() local x = find(h, "ScarCrack1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9019, function() local x = find(h, "ScarCrack1"); TweenService:Create(x, TweenInfo.new(0.2295, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(24.48, 0.05, 24.48)}):Play() end)
  task.delay(0.9019, function() local x = find(h, "ScarCrack2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9019, function() local x = find(h, "ScarCrack2"); TweenService:Create(x, TweenInfo.new(0.309, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(17, 0.05, 17)}):Play() end)
  task.delay(0.9019, function() local x = find(h, "ScarCrack3"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(0.9019, function() local x = find(h, "ScarCrack3"); TweenService:Create(x, TweenInfo.new(0.3965, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(32.3, 0.05, 32.3)}):Play() end)
  task.delay(0.9154, function() local x = find(h, "PillarOut"); if not x then return end; x.Enabled = true end)
  task.delay(0.9154, function() local x = find(h, "PillarOut"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 4.2}):Play() end)
  task.delay(0.9154, function() local x = find(h, "PillarOut"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1485, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 1.47}):Play() end)
  task.delay(0.9154, function() local x = find(h, "PillarMid"); if not x then return end; x.Enabled = true end)
  task.delay(0.9154, function() local x = find(h, "PillarMid"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 2.352}):Play() end)
  task.delay(0.9154, function() local x = find(h, "PillarMid"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1485, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.8232}):Play() end)
  task.delay(0.9154, function() local x = find(h, "PillarCore"); if not x then return end; x.Enabled = true end)
  task.delay(0.9154, function() local x = find(h, "PillarCore"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.84}):Play() end)
  task.delay(0.9154, function() local x = find(h, "PillarCore"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1485, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.294}):Play() end)
  task.delay(0.9154, function() local x = find(h, "FloorDust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9154, function() local x = find(h, "ScarRim"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() local x = find(h, "ScarRim"); x.Size = Vector3.new(7.0036, 0.05, 7.2758); TweenService:Create(x, TweenInfo.new(0.243, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(11.6727, 2.4286, 12.1264)}):Play() end)
  task.delay(0.9154, function() local x = find(h, "ScarRim"); TweenService:Create(x, TweenInfo.new(0.243, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.0387, 0.5072, -3.3421, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907) or CFrame.new(1.0387, 0.5072, -3.3421, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907)}):Play() end)
  task.delay(0.9154, function() local x = find(h, "ScarChip0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-27.96, 23.8, 4.98); x.AssemblyAngularVelocity = Vector3.new(-5.499, -3.988, 5.969) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(19.3, 23.91, -24.61); x.AssemblyAngularVelocity = Vector3.new(-0.369, -5.734, 6.068) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-8.58, 37.88, -18.54); x.AssemblyAngularVelocity = Vector3.new(-6.378, -6.335, 1.764) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip3"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-25.87, 32.29, -20.28); x.AssemblyAngularVelocity = Vector3.new(5.645, -5.571, -6.121) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip4"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip4"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(9.15, 20.4, 31.31); x.AssemblyAngularVelocity = Vector3.new(-2.946, 6.507, 3.843) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip5"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip5"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-15, 23.73, -8.41); x.AssemblyAngularVelocity = Vector3.new(3.962, -1.917, -2.927) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip6"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip6"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-1.31, 22.69, -22.25); x.AssemblyAngularVelocity = Vector3.new(0.408, 3.823, -1.266) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip7"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip7"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-4.43, 24.58, 21.96); x.AssemblyAngularVelocity = Vector3.new(-3.749, 5.162, -5.003) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip8"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip8"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-11.84, 39.79, 17.92); x.AssemblyAngularVelocity = Vector3.new(5.928, -2.282, 2.191) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip9"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip9"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(6.76, 20.98, 36.82); x.AssemblyAngularVelocity = Vector3.new(5.571, -5.199, 6.542) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip10"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip10"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-2.93, 37.82, 35.5); x.AssemblyAngularVelocity = Vector3.new(3.951, 5.276, 0.707) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip11"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip11"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(15.32, 33.38, -22.7); x.AssemblyAngularVelocity = Vector3.new(-5.044, -1.919, 3.736) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip12"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip12"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-3.14, 22.52, -37.4); x.AssemblyAngularVelocity = Vector3.new(1.689, 5.380, 0.174) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip13"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip13"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-30.89, 23.28, 17.65); x.AssemblyAngularVelocity = Vector3.new(-0.080, -2.254, 0.585) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip14"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip14"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(20.11, 41.69, 14.14); x.AssemblyAngularVelocity = Vector3.new(1.769, 2.468, 1.529) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip15"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip15"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(24.48, 22.93, 3.26); x.AssemblyAngularVelocity = Vector3.new(-5.829, -4.972, 4.315) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip16"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip16"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(19.74, 20.51, -13.55); x.AssemblyAngularVelocity = Vector3.new(-6.701, 6.275, 4.605) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip17"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip17"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-20.66, 36.39, 22.9); x.AssemblyAngularVelocity = Vector3.new(1.646, 4.625, -2.753) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip18"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip18"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(15.12, 37.98, 20.54); x.AssemblyAngularVelocity = Vector3.new(-3.019, -1.235, -6.797) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip19"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip19"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(2.79, 26.87, 36.44); x.AssemblyAngularVelocity = Vector3.new(-5.706, -3.380, -3.879) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip6.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip6.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip6.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip8.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip8.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip8.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip10.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip10.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip10.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip12.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip12.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip12.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip14.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip14.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip14.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip16.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip16.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip16.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip18.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip18.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip18.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.9334, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(0.9384, function() local x = find(h, "Late0Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9694, function() local x = find(h, "Hit.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9694, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.504, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.9694, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.504, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.9694, function() local x = find(h, "ScarFlame0.Fire"); if not x then return end; x.Rate = 45.17 end)
  task.delay(0.9694, function() local x = find(h, "ScarFlame0.Fire"); if not x then return end; x.Enabled = true task.delay(2.8898, function() local x = find(h, "ScarFlame0.Fire"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.9694, function() local x = find(h, "ScarFlame1.Fire"); if not x then return end; x.Rate = 30.12 end)
  task.delay(0.9694, function() local x = find(h, "ScarFlame1.Fire"); if not x then return end; x.Enabled = true task.delay(2.8898, function() local x = find(h, "ScarFlame1.Fire"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.9694, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(2.044, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(0.9829, function() local x = find(h, "Hit.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9829, function() local x = find(h, "Slab0_0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9829, function() local x = find(h, "Slab0_0"); TweenService:Create(x, TweenInfo.new(0.1755, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1, 1.1036, -8.9, 0.9877, 0.1564, 0, -0.1297, 0.8188, -0.5592, -0.0875, 0.5523, 0.829) or CFrame.new(1, 1.1036, -8.9, 0.9877, 0.1564, 0, -0.1297, 0.8188, -0.5592, -0.0875, 0.5523, 0.829)}):Play() end)
  task.delay(0.9829, function() local x = find(h, "Slab0_1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9829, function() local x = find(h, "Slab0_1"); TweenService:Create(x, TweenInfo.new(0.1755, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(4.5996, 0.8678, -7.5898, 0.766, 0, -0.6428, -0.3594, 0.829, -0.4284, 0.5329, 0.5592, 0.6351) or CFrame.new(4.5996, 0.8678, -7.5898, 0.766, 0, -0.6428, -0.3594, 0.829, -0.4284, 0.5329, 0.5592, 0.6351)}):Play() end)
  task.delay(0.9829, function() local x = find(h, "Slab0_2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9829, function() local x = find(h, "Slab0_2"); TweenService:Create(x, TweenInfo.new(0.1755, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(6.5149, 1.1036, -4.2724, 0.1715, -0.0272, -0.9848, -0.4142, 0.905, -0.0971, 0.8939, 0.4246, 0.144) or CFrame.new(6.5149, 1.1036, -4.2724, 0.1715, -0.0272, -0.9848, -0.4142, 0.905, -0.0971, 0.8939, 0.4246, 0.144)}):Play() end)
  task.delay(0.9829, function() local x = find(h, "Slab0_3"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9829, function() local x = find(h, "Slab0_3"); TweenService:Create(x, TweenInfo.new(0.1755, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(5.8497, 1.1036, -0.5, -0.4938, -0.0782, -0.866, -0.608, 0.7431, 0.2796, 0.6217, 0.6646, -0.4145) or CFrame.new(5.8497, 1.1036, -0.5, -0.4938, -0.0782, -0.866, -0.608, 0.7431, 0.2796, 0.6217, 0.6646, -0.4145)}):Play() end)
  task.delay(0.9829, function() local x = find(h, "Slab0_4"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9829, function() local x = find(h, "Slab0_4"); TweenService:Create(x, TweenInfo.new(0.1755, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.9153, 0.8678, 1.9623, -0.9397, 0, -0.342, -0.1913, 0.829, 0.5255, 0.2835, 0.5592, -0.779) or CFrame.new(2.9153, 0.8678, 1.9623, -0.9397, 0, -0.342, -0.1913, 0.829, 0.5255, 0.2835, 0.5592, -0.779)}):Play() end)
  task.delay(0.9829, function() local x = find(h, "Slab0_5"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9829, function() local x = find(h, "Slab0_5"); TweenService:Create(x, TweenInfo.new(0.1755, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.9153, 1.1036, 1.9623, -0.9281, 0.147, 0.342, 0.3186, 0.7889, 0.5255, -0.1926, 0.5967, -0.779) or CFrame.new(-0.9153, 1.1036, 1.9623, -0.9281, 0.147, 0.342, 0.3186, 0.7889, 0.5255, -0.1926, 0.5967, -0.779)}):Play() end)
  task.delay(0.9829, function() local x = find(h, "Slab0_6"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9829, function() local x = find(h, "Slab0_6"); TweenService:Create(x, TweenInfo.new(0.1755, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.8497, 1.1036, -0.5, -0.4938, -0.0782, 0.866, 0.3486, 0.8946, 0.2796, -0.7966, 0.44, -0.4145) or CFrame.new(-3.8497, 1.1036, -0.5, -0.4938, -0.0782, 0.866, 0.3486, 0.8946, 0.2796, -0.7966, 0.44, -0.4145)}):Play() end)
  task.delay(0.9829, function() local x = find(h, "Slab0_7"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9829, function() local x = find(h, "Slab0_7"); TweenService:Create(x, TweenInfo.new(0.1755, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-4.5149, 0.8678, -4.2724, 0.1736, 0, 0.9848, 0.5507, 0.829, -0.0971, -0.8164, 0.5592, 0.144) or CFrame.new(-4.5149, 0.8678, -4.2724, 0.1736, 0, 0.9848, 0.5507, 0.829, -0.0971, -0.8164, 0.5592, 0.144)}):Play() end)
  task.delay(0.9829, function() local x = find(h, "Slab0_8"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9829, function() local x = find(h, "Slab0_8"); TweenService:Create(x, TweenInfo.new(0.1755, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.5996, 1.1036, -7.5898, 0.7566, -0.1198, 0.6428, 0.4847, 0.7626, -0.4284, -0.4389, 0.6357, 0.6351) or CFrame.new(-2.5996, 1.1036, -7.5898, 0.7566, -0.1198, 0.6428, 0.4847, 0.7626, -0.4284, -0.4389, 0.6357, 0.6351)}):Play() end)
  task.delay(0.9829, function() local x = find(h, "Wave0.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9829, function() local x = find(h, "Wave0.Spit"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9829, function() if h.screen == false then return end; camfx("shake", {amp = 0.5, freq = 24, time = 0.308}) end)
  task.delay(0.9964, function() local x = find(h, "HitSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(25) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0084, function() local x = find(h, "Late0.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0234, function() local x = find(h, "Floor.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0484, function() local x = find(h, "Late0Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0504, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Rate = 33.88 end)
  task.delay(1.0504, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Enabled = true task.delay(3.3513, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.0639, function() local x = find(h, "Wave0.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0774, function() local x = find(h, "Hit.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1449, function() local x = find(h, "Slab1_0"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1449, function() local x = find(h, "Slab1_0"); TweenService:Create(x, TweenInfo.new(0.2235, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.2017, 1.214, -12.2327, 0.959, 0.1519, -0.2393, -0.2619, 0.7979, -0.5429, 0.1085, 0.5833, 0.8049) or CFrame.new(3.2017, 1.214, -12.2327, 0.959, 0.1519, -0.2393, -0.2619, 0.7979, -0.5429, 0.1085, 0.5833, 0.8049)}):Play() end)
  task.delay(1.1449, function() local x = find(h, "Slab1_1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1449, function() local x = find(h, "Slab1_1"); TweenService:Create(x, TweenInfo.new(0.2235, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(7.1007, 0.9546, -10.1863, 0.7485, 0, -0.6631, -0.3708, 0.829, -0.4186, 0.5498, 0.5592, 0.6205) or CFrame.new(7.1007, 0.9546, -10.1863, 0.7485, 0, -0.6631, -0.3708, 0.829, -0.4186, 0.5498, 0.5592, 0.6205)}):Play() end)
  task.delay(1.1449, function() local x = find(h, "Slab1_2"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1449, function() local x = find(h, "Slab1_2"); TweenService:Create(x, TweenInfo.new(0.2235, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(9.6021, 1.214, -6.5624, 0.3502, -0.0555, -0.935, -0.3867, 0.9006, -0.1983, 0.8531, 0.431, 0.294) or CFrame.new(9.6021, 1.214, -6.5624, 0.3502, -0.0555, -0.935, -0.3867, 0.9006, -0.1983, 0.8531, 0.431, 0.294)}):Play() end)
  task.delay(1.1449, function() local x = find(h, "Slab1_3"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1449, function() local x = find(h, "Slab1_3"); TweenService:Create(x, TweenInfo.new(0.2235, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(10.1329, 1.214, -2.1911, -0.1191, -0.0189, -0.9927, -0.678, 0.732, 0.0674, 0.7254, 0.6811, -0.0999) or CFrame.new(10.1329, 1.214, -2.1911, -0.1191, -0.0189, -0.9927, -0.678, 0.732, 0.0674, 0.7254, 0.6811, -0.0999)}):Play() end)
  task.delay(1.1449, function() local x = find(h, "Slab1_4"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1449, function() local x = find(h, "Slab1_4"); TweenService:Create(x, TweenInfo.new(0.2235, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(8.5715, 0.9546, 1.9262, -0.5681, 0, -0.823, -0.4602, 0.829, 0.3177, 0.6823, 0.5592, -0.4709) or CFrame.new(8.5715, 0.9546, 1.9262, -0.5681, 0, -0.823, -0.4602, 0.829, 0.3177, 0.6823, 0.5592, -0.4709)}):Play() end)
  task.delay(1.1449, function() local x = find(h, "Slab1_5"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1449, function() local x = find(h, "Slab1_5"); TweenService:Create(x, TweenInfo.new(0.2235, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(5.2755, 1.214, 4.8462, -0.8746, 0.1385, -0.4647, -0.127, 0.8595, 0.4951, 0.468, 0.492, -0.7341) or CFrame.new(5.2755, 1.214, 4.8462, -0.8746, 0.1385, -0.4647, -0.127, 0.8595, 0.4951, 0.468, 0.492, -0.7341)}):Play() end)
  task.delay(1.1449, function() local x = find(h, "Slab1_6"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1449, function() local x = find(h, "Slab1_6"); TweenService:Create(x, TweenInfo.new(0.2235, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1, 1.214, 5.9, -0.9877, -0.1564, 0, -0.1297, 0.8188, 0.5592, -0.0875, 0.5523, -0.829) or CFrame.new(1, 1.214, 5.9, -0.9877, -0.1564, 0, -0.1297, 0.8188, 0.5592, -0.0875, 0.5523, -0.829)}):Play() end)
  task.delay(1.1449, function() local x = find(h, "Slab1_7"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1449, function() local x = find(h, "Slab1_7"); TweenService:Create(x, TweenInfo.new(0.2235, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.2755, 0.9546, 4.8462, -0.8855, 0, 0.4647, 0.2599, 0.829, 0.4951, -0.3853, 0.5592, -0.7341) or CFrame.new(-3.2755, 0.9546, 4.8462, -0.8855, 0, 0.4647, 0.2599, 0.829, 0.4951, -0.3853, 0.5592, -0.7341)}):Play() end)
  task.delay(1.1449, function() local x = find(h, "Slab1_8"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1449, function() local x = find(h, "Slab1_8"); TweenService:Create(x, TweenInfo.new(0.2235, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-6.5715, 1.214, 1.9262, -0.5611, 0.0889, 0.823, 0.5842, 0.7468, 0.3177, -0.5864, 0.659, -0.4709) or CFrame.new(-6.5715, 1.214, 1.9262, -0.5611, 0.0889, 0.823, 0.5842, 0.7468, 0.3177, -0.5864, 0.659, -0.4709)}):Play() end)
  task.delay(1.1449, function() local x = find(h, "Slab1_9"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1449, function() local x = find(h, "Slab1_9"); TweenService:Create(x, TweenInfo.new(0.2235, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-8.1329, 1.214, -2.1911, -0.1191, -0.0189, 0.9927, 0.4186, 0.9057, 0.0674, -0.9003, 0.4236, -0.0999) or CFrame.new(-8.1329, 1.214, -2.1911, -0.1191, -0.0189, 0.9927, 0.4186, 0.9057, 0.0674, -0.9003, 0.4236, -0.0999)}):Play() end)
  task.delay(1.1449, function() local x = find(h, "Slab1_10"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1449, function() local x = find(h, "Slab1_10"); TweenService:Create(x, TweenInfo.new(0.2235, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-7.6021, 0.9546, -6.5624, 0.3546, 0, 0.935, 0.5229, 0.829, -0.1983, -0.7752, 0.5592, 0.294) or CFrame.new(-7.6021, 0.9546, -6.5624, 0.3546, 0, 0.935, 0.5229, 0.829, -0.1983, -0.7752, 0.5592, 0.294)}):Play() end)
  task.delay(1.1449, function() local x = find(h, "Slab1_11"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1449, function() local x = find(h, "Slab1_11"); TweenService:Create(x, TweenInfo.new(0.2235, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-5.1007, 1.214, -10.1863, 0.7393, -0.1171, 0.6631, 0.4959, 0.7608, -0.4186, -0.4555, 0.6383, 0.6205) or CFrame.new(-5.1007, 1.214, -10.1863, 0.7393, -0.1171, 0.6631, 0.4959, 0.7608, -0.4186, -0.4555, 0.6383, 0.6205)}):Play() end)
  task.delay(1.1449, function() local x = find(h, "Slab1_12"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1449, function() local x = find(h, "Slab1_12"); TweenService:Create(x, TweenInfo.new(0.2235, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.2017, 1.214, -12.2327, 0.959, 0.1519, 0.2393, 0.0025, 0.8398, -0.5429, -0.2834, 0.5213, 0.8049) or CFrame.new(-1.2017, 1.214, -12.2327, 0.959, 0.1519, 0.2393, 0.0025, 0.8398, -0.5429, -0.2834, 0.5213, 0.8049)}):Play() end)
  task.delay(1.1449, function() local x = find(h, "Wave1.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1449, function() local x = find(h, "Wave1.Spit"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1449, function() if h.screen == false then return end; camfx("shake", {amp = 0.4, freq = 24, time = 0.308}) end)
  task.delay(1.1584, function() local x = find(h, "Floor.A.Ring2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1759, function() local x = find(h, "Hit.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2109, function() local x = find(h, "PillarOut"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.2109, function() local x = find(h, "PillarOut"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.2109, function() local x = find(h, "PillarMid"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.2109, function() local x = find(h, "PillarMid"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.2109, function() local x = find(h, "PillarCore"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.2109, function() local x = find(h, "PillarCore"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.2384, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(1.2384, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.2459, function() local x = find(h, "Wave1.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(20) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2809, function() local x = find(h, "Slab0_0"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1, 0.2408, -8.9, 0.9962, 0.0872, 0, -0.0838, 0.9576, -0.2756, -0.024, 0.2746, 0.9613) or CFrame.new(1, 0.2408, -8.9, 0.9962, 0.0872, 0, -0.0838, 0.9576, -0.2756, -0.024, 0.2746, 0.9613)}):Play() end)
  task.delay(1.2809, function() local x = find(h, "Slab0_1"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(4.5996, 0.1893, -7.5898, 0.766, 0, -0.6428, -0.1772, 0.9613, -0.2112, 0.6179, 0.2756, 0.7364) or CFrame.new(4.5996, 0.1893, -7.5898, 0.766, 0, -0.6428, -0.1772, 0.9613, -0.2112, 0.6179, 0.2756, 0.7364)}):Play() end)
  task.delay(1.2809, function() local x = find(h, "Slab0_2"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(6.5149, 0.2408, -4.2724, 0.173, -0.0151, -0.9848, -0.1866, 0.9813, -0.0479, 0.9671, 0.1921, 0.1669) or CFrame.new(6.5149, 0.2408, -4.2724, 0.173, -0.0151, -0.9848, -0.1866, 0.9813, -0.0479, 0.9671, 0.1921, 0.1669)}):Play() end)
  task.delay(1.2809, function() local x = find(h, "Slab0_3"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(5.8497, 0.2408, -0.5, -0.4981, -0.0436, -0.866, -0.3216, 0.9368, 0.1378, 0.8053, 0.3471, -0.4806) or CFrame.new(5.8497, 0.2408, -0.5, -0.4981, -0.0436, -0.866, -0.3216, 0.9368, 0.1378, 0.8053, 0.3471, -0.4806)}):Play() end)
  task.delay(1.2809, function() local x = find(h, "Slab0_4"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.9153, 0.1893, 1.9623, -0.9397, 0, -0.342, -0.0943, 0.9613, 0.259, 0.3288, 0.2756, -0.9033) or CFrame.new(2.9153, 0.1893, 1.9623, -0.9397, 0, -0.342, -0.0943, 0.9613, 0.259, 0.3288, 0.2756, -0.9033)}):Play() end)
  task.delay(1.2809, function() local x = find(h, "Slab0_5"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.9153, 0.2408, 1.9623, -0.9361, 0.0819, 0.342, 0.1777, 0.9494, 0.259, -0.3035, 0.3032, -0.9033) or CFrame.new(-0.9153, 0.2408, 1.9623, -0.9361, 0.0819, 0.342, 0.1777, 0.9494, 0.259, -0.3035, 0.3032, -0.9033)}):Play() end)
  task.delay(1.2809, function() local x = find(h, "Slab0_6"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.8497, 0.2408, -0.5, -0.4981, -0.0436, 0.866, 0.154, 0.9784, 0.1378, -0.8533, 0.202, -0.4806) or CFrame.new(-3.8497, 0.2408, -0.5, -0.4981, -0.0436, 0.866, 0.154, 0.9784, 0.1378, -0.8533, 0.202, -0.4806)}):Play() end)
  task.delay(1.2809, function() local x = find(h, "Slab0_7"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-4.5149, 0.1893, -4.2724, 0.1736, 0, 0.9848, 0.2714, 0.9613, -0.0479, -0.9467, 0.2756, 0.1669) or CFrame.new(-4.5149, 0.1893, -4.2724, 0.1736, 0, 0.9848, 0.2714, 0.9613, -0.0479, -0.9467, 0.2756, 0.1669)}):Play() end)
  task.delay(1.2809, function() local x = find(h, "Slab0_8"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.5996, 0.2408, -7.5898, 0.7631, -0.0668, 0.6428, 0.2603, 0.9422, -0.2112, -0.5915, 0.3284, 0.7364) or CFrame.new(-2.5996, 0.2408, -7.5898, 0.7631, -0.0668, 0.6428, 0.2603, 0.9422, -0.2112, -0.5915, 0.3284, 0.7364)}):Play() end)
  task.delay(1.2984, function() local x = find(h, "Hit.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3509, function() local x = find(h, "Slab2_0"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3509, function() local x = find(h, "Slab2_0"); TweenService:Create(x, TweenInfo.new(0.2275, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1, 1.2692, -15.9, 0.9877, 0.1564, 0, -0.1297, 0.8188, -0.5592, -0.0875, 0.5523, 0.829) or CFrame.new(1, 1.2692, -15.9, 0.9877, 0.1564, 0, -0.1297, 0.8188, -0.5592, -0.0875, 0.5523, 0.829)}):Play() end)
  task.delay(1.3509, function() local x = find(h, "Slab2_1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3509, function() local x = find(h, "Slab2_1"); TweenService:Create(x, TweenInfo.new(0.2275, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(5.5516, 0.9979, -15.0492, 0.9325, 0, -0.3612, -0.202, 0.829, -0.5214, 0.2995, 0.5592, 0.7731) or CFrame.new(5.5516, 0.9979, -15.0492, 0.9325, 0, -0.3612, -0.202, 0.829, -0.5214, 0.2995, 0.5592, 0.7731)}):Play() end)
  task.delay(1.3509, function() local x = find(h, "Slab2_2"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3509, function() local x = find(h, "Slab2_2"); TweenService:Create(x, TweenInfo.new(0.2275, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(9.4886, 1.2692, -12.6115, 0.7299, -0.1156, -0.6737, -0.2424, 0.8778, -0.4132, 0.6391, 0.4649, 0.6127) or CFrame.new(9.4886, 1.2692, -12.6115, 0.7299, -0.1156, -0.6737, -0.2424, 0.8778, -0.4132, 0.6391, 0.4649, 0.6127)}):Play() end)
  task.delay(1.3509, function() local x = find(h, "Slab2_3"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3509, function() local x = find(h, "Slab2_3"); TweenService:Create(x, TweenInfo.new(0.2275, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(12.2791, 1.2692, -8.9163, 0.4403, 0.0697, -0.8952, -0.6241, 0.7405, -0.2493, 0.6455, 0.6684, 0.3695) or CFrame.new(12.2791, 1.2692, -8.9163, 0.4403, 0.0697, -0.8952, -0.6241, 0.7405, -0.2493, 0.6455, 0.6684, 0.3695)}):Play() end)
  task.delay(1.3509, function() local x = find(h, "Slab2_4"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3509, function() local x = find(h, "Slab2_4"); TweenService:Create(x, TweenInfo.new(0.2275, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(13.5463, 0.9979, -4.4626, 0.0923, 0, -0.9957, -0.5568, 0.829, -0.0516, 0.8255, 0.5592, 0.0765) or CFrame.new(13.5463, 0.9979, -4.4626, 0.0923, 0, -0.9957, -0.5568, 0.829, -0.0516, 0.8255, 0.5592, 0.0765)}):Play() end)
  task.delay(1.3509, function() local x = find(h, "Slab2_5"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3509, function() local x = find(h, "Slab2_5"); TweenService:Create(x, TweenInfo.new(0.2275, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(13.119, 1.2692, 0.1482, -0.2703, 0.0428, -0.9618, -0.4015, 0.903, 0.153, 0.875, 0.4276, -0.2269) or CFrame.new(13.119, 1.2692, 0.1482, -0.2703, 0.0428, -0.9618, -0.4015, 0.903, 0.153, 0.875, 0.4276, -0.2269)}):Play() end)
  task.delay(1.3509, function() local x = find(h, "Slab2_6"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3509, function() local x = find(h, "Slab2_6"); TweenService:Create(x, TweenInfo.new(0.2275, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(11.055, 1.2692, 4.2932, -0.5952, -0.0943, -0.798, -0.5704, 0.749, 0.337, 0.566, 0.6558, -0.4996) or CFrame.new(11.055, 1.2692, 4.2932, -0.5952, -0.0943, -0.798, -0.5704, 0.749, 0.337, 0.566, 0.6558, -0.4996)}):Play() end)
  task.delay(1.3509, function() local x = find(h, "Slab2_7"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3509, function() local x = find(h, "Slab2_7"); TweenService:Create(x, TweenInfo.new(0.2275, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(7.633, 0.9979, 7.4127, -0.8502, 0, -0.5264, -0.2944, 0.829, 0.4754, 0.4364, 0.5592, -0.7049) or CFrame.new(7.633, 0.9979, 7.4127, -0.8502, 0, -0.5264, -0.2944, 0.829, 0.4754, 0.4364, 0.5592, -0.7049)}):Play() end)
  task.delay(1.3509, function() local x = find(h, "Slab2_8"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3509, function() local x = find(h, "Slab2_8"); TweenService:Create(x, TweenInfo.new(0.2275, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.3152, 1.2692, 9.0855, -0.9709, 0.1538, -0.1837, 0.0282, 0.8349, 0.5497, 0.2379, 0.5285, -0.8149) or CFrame.new(3.3152, 1.2692, 9.0855, -0.9709, 0.1538, -0.1837, 0.0282, 0.8349, 0.5497, 0.2379, 0.5285, -0.8149)}):Play() end)
  task.delay(1.3509, function() local x = find(h, "Slab2_9"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3509, function() local x = find(h, "Slab2_9"); TweenService:Create(x, TweenInfo.new(0.2275, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.3152, 1.2692, 9.0855, -0.9709, -0.1538, 0.1837, -0.0282, 0.8349, 0.5497, -0.2379, 0.5285, -0.8149) or CFrame.new(-1.3152, 1.2692, 9.0855, -0.9709, -0.1538, 0.1837, -0.0282, 0.8349, 0.5497, -0.2379, 0.5285, -0.8149)}):Play() end)
  task.delay(1.3509, function() local x = find(h, "Slab2_10"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3509, function() local x = find(h, "Slab2_10"); TweenService:Create(x, TweenInfo.new(0.2275, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-5.633, 0.9979, 7.4127, -0.8502, 0, 0.5264, 0.2944, 0.829, 0.4754, -0.4364, 0.5592, -0.7049) or CFrame.new(-5.633, 0.9979, 7.4127, -0.8502, 0, 0.5264, 0.2944, 0.829, 0.4754, -0.4364, 0.5592, -0.7049)}):Play() end)
  task.delay(1.3509, function() local x = find(h, "Slab2_11"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3509, function() local x = find(h, "Slab2_11"); TweenService:Create(x, TweenInfo.new(0.2275, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-9.055, 1.2692, 4.2932, -0.5952, 0.0943, 0.798, 0.5704, 0.749, 0.337, -0.566, 0.6558, -0.4996) or CFrame.new(-9.055, 1.2692, 4.2932, -0.5952, 0.0943, 0.798, 0.5704, 0.749, 0.337, -0.566, 0.6558, -0.4996)}):Play() end)
  task.delay(1.3509, function() local x = find(h, "Slab2_12"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3509, function() local x = find(h, "Slab2_12"); TweenService:Create(x, TweenInfo.new(0.2275, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-11.119, 1.2692, 0.1482, -0.2703, -0.0428, 0.9618, 0.4015, 0.903, 0.153, -0.875, 0.4276, -0.2269) or CFrame.new(-11.119, 1.2692, 0.1482, -0.2703, -0.0428, 0.9618, 0.4015, 0.903, 0.153, -0.875, 0.4276, -0.2269)}):Play() end)
  task.delay(1.3509, function() local x = find(h, "Slab2_13"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3509, function() local x = find(h, "Slab2_13"); TweenService:Create(x, TweenInfo.new(0.2275, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-11.5463, 0.9979, -4.4626, 0.0923, 0, 0.9957, 0.5568, 0.829, -0.0516, -0.8255, 0.5592, 0.0765) or CFrame.new(-11.5463, 0.9979, -4.4626, 0.0923, 0, 0.9957, 0.5568, 0.829, -0.0516, -0.8255, 0.5592, 0.0765)}):Play() end)
  task.delay(1.3509, function() local x = find(h, "Slab2_14"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3509, function() local x = find(h, "Slab2_14"); TweenService:Create(x, TweenInfo.new(0.2275, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-10.2791, 1.2692, -8.9163, 0.4403, -0.0697, 0.8952, 0.6241, 0.7405, -0.2493, -0.6455, 0.6684, 0.3695) or CFrame.new(-10.2791, 1.2692, -8.9163, 0.4403, -0.0697, 0.8952, 0.6241, 0.7405, -0.2493, -0.6455, 0.6684, 0.3695)}):Play() end)
  task.delay(1.3509, function() local x = find(h, "Slab2_15"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3509, function() local x = find(h, "Slab2_15"); TweenService:Create(x, TweenInfo.new(0.2275, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-7.4886, 1.2692, -12.6115, 0.7299, 0.1156, 0.6737, 0.2424, 0.8778, -0.4132, -0.6391, 0.4649, 0.6127) or CFrame.new(-7.4886, 1.2692, -12.6115, 0.7299, 0.1156, 0.6737, 0.2424, 0.8778, -0.4132, -0.6391, 0.4649, 0.6127)}):Play() end)
  task.delay(1.3509, function() local x = find(h, "Slab2_16"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3509, function() local x = find(h, "Slab2_16"); TweenService:Create(x, TweenInfo.new(0.2275, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.5516, 0.9979, -15.0492, 0.9325, 0, 0.3612, 0.202, 0.829, -0.5214, -0.2995, 0.5592, 0.7731) or CFrame.new(-3.5516, 0.9979, -15.0492, 0.9325, 0, 0.3612, 0.202, 0.829, -0.5214, -0.2995, 0.5592, 0.7731)}):Play() end)
  task.delay(1.3509, function() local x = find(h, "Wave2.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(38) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3509, function() local x = find(h, "Wave2.Spit"); if x then if x:IsA("ParticleEmitter") then x:Emit(28) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3509, function() if h.screen == false then return end; camfx("shake", {amp = 0.3, freq = 24, time = 0.308}) end)
  task.delay(1.4559, function() local x = find(h, "Wave2.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4909, function() local x = find(h, "Slab1_0"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.2017, 0.2649, -12.2327, 0.9672, 0.0846, -0.2393, -0.1495, 0.9519, -0.2676, 0.2051, 0.2946, 0.9333) or CFrame.new(3.2017, 0.2649, -12.2327, 0.9672, 0.0846, -0.2393, -0.1495, 0.9519, -0.2676, 0.2051, 0.2946, 0.9333)}):Play() end)
  task.delay(1.4909, function() local x = find(h, "Slab1_1"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(7.1007, 0.2083, -10.1863, 0.7485, 0, -0.6631, -0.1828, 0.9613, -0.2063, 0.6374, 0.2756, 0.7195) or CFrame.new(7.1007, 0.2083, -10.1863, 0.7485, 0, -0.6631, -0.1828, 0.9613, -0.2063, 0.6374, 0.2756, 0.7195)}):Play() end)
  task.delay(1.4909, function() local x = find(h, "Slab1_2"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(9.6021, 0.2649, -6.5624, 0.3533, -0.0309, -0.935, -0.173, 0.9801, -0.0977, 0.9194, 0.1963, 0.3409) or CFrame.new(9.6021, 0.2649, -6.5624, 0.3533, -0.0309, -0.935, -0.173, 0.9801, -0.0977, 0.9194, 0.1963, 0.3409)}):Play() end)
  task.delay(1.4909, function() local x = find(h, "Slab1_3"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(10.1329, 0.2649, -2.1911, -0.1201, -0.0105, -0.9927, -0.3564, 0.9338, 0.0332, 0.9266, 0.3578, -0.1159) or CFrame.new(10.1329, 0.2649, -2.1911, -0.1201, -0.0105, -0.9927, -0.3564, 0.9338, 0.0332, 0.9266, 0.3578, -0.1159)}):Play() end)
  task.delay(1.4909, function() local x = find(h, "Slab1_4"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(8.5715, 0.2083, 1.9262, -0.5681, 0, -0.823, -0.2268, 0.9613, 0.1566, 0.7911, 0.2756, -0.5461) or CFrame.new(8.5715, 0.2083, 1.9262, -0.5681, 0, -0.823, -0.2268, 0.9613, 0.1566, 0.7911, 0.2756, -0.5461)}):Play() end)
  task.delay(1.4909, function() local x = find(h, "Slab1_5"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(5.2755, 0.2649, 4.8462, -0.8821, 0.0772, -0.4647, -0.0438, 0.9688, 0.2441, 0.469, 0.2357, -0.8512) or CFrame.new(5.2755, 0.2649, 4.8462, -0.8821, 0.0772, -0.4647, -0.0438, 0.9688, 0.2441, 0.469, 0.2357, -0.8512)}):Play() end)
  task.delay(1.4909, function() local x = find(h, "Slab1_6"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1, 0.2649, 5.9, -0.9962, -0.0872, 0, -0.0838, 0.9576, 0.2756, -0.024, 0.2746, -0.9613) or CFrame.new(1, 0.2649, 5.9, -0.9962, -0.0872, 0, -0.0838, 0.9576, 0.2756, -0.024, 0.2746, -0.9613)}):Play() end)
  task.delay(1.4909, function() local x = find(h, "Slab1_7"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.2755, 0.2083, 4.8462, -0.8855, 0, 0.4647, 0.1281, 0.9613, 0.2441, -0.4467, 0.2756, -0.8512) or CFrame.new(-3.2755, 0.2083, 4.8462, -0.8855, 0, 0.4647, 0.1281, 0.9613, 0.2441, -0.4467, 0.2756, -0.8512)}):Play() end)
  task.delay(1.4909, function() local x = find(h, "Slab1_8"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-6.5715, 0.2649, 1.9262, -0.5659, 0.0495, 0.823, 0.3098, 0.9378, 0.1566, -0.7641, 0.3435, -0.5461) or CFrame.new(-6.5715, 0.2649, 1.9262, -0.5659, 0.0495, 0.823, 0.3098, 0.9378, 0.1566, -0.7641, 0.3435, -0.5461)}):Play() end)
  task.delay(1.4909, function() local x = find(h, "Slab1_9"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-8.1329, 0.2649, -2.1911, -0.1201, -0.0105, 0.9927, 0.1888, 0.9815, 0.0332, -0.9746, 0.1914, -0.1159) or CFrame.new(-8.1329, 0.2649, -2.1911, -0.1201, -0.0105, 0.9927, 0.1888, 0.9815, 0.0332, -0.9746, 0.1914, -0.1159)}):Play() end)
  task.delay(1.4909, function() local x = find(h, "Slab1_10"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-7.6021, 0.2083, -6.5624, 0.3546, 0, 0.935, 0.2577, 0.9613, -0.0977, -0.8988, 0.2756, 0.3409) or CFrame.new(-7.6021, 0.2083, -6.5624, 0.3546, 0, 0.935, 0.2577, 0.9613, -0.0977, -0.8988, 0.2756, 0.3409)}):Play() end)
  task.delay(1.4909, function() local x = find(h, "Slab1_11"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-5.1007, 0.2649, -10.1863, 0.7457, -0.0652, 0.6631, 0.2659, 0.9417, -0.2063, -0.611, 0.3301, 0.7195) or CFrame.new(-5.1007, 0.2649, -10.1863, 0.7457, -0.0652, 0.6631, 0.2659, 0.9417, -0.2063, -0.611, 0.3301, 0.7195)}):Play() end)
  task.delay(1.4909, function() local x = find(h, "Slab1_12"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.2017, 0.2649, -12.2327, 0.9672, 0.0846, 0.2393, -0.0181, 0.9634, -0.2676, -0.2532, 0.2545, 0.9333) or CFrame.new(-1.2017, 0.2649, -12.2327, 0.9672, 0.0846, 0.2393, -0.0181, 0.9634, -0.2676, -0.2532, 0.2545, 0.9333)}):Play() end)
  task.delay(1.7009, function() local x = find(h, "Slab2_0"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1, 0.2769, -15.9, 0.9962, 0.0872, 0, -0.0838, 0.9576, -0.2756, -0.024, 0.2746, 0.9613) or CFrame.new(1, 0.2769, -15.9, 0.9962, 0.0872, 0, -0.0838, 0.9576, -0.2756, -0.024, 0.2746, 0.9613)}):Play() end)
  task.delay(1.7009, function() local x = find(h, "Slab2_1"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(5.5516, 0.2177, -15.0492, 0.9325, 0, -0.3612, -0.0996, 0.9613, -0.257, 0.3472, 0.2756, 0.8963) or CFrame.new(5.5516, 0.2177, -15.0492, 0.9325, 0, -0.3612, -0.0996, 0.9613, -0.257, 0.3472, 0.2756, 0.8963)}):Play() end)
  task.delay(1.7009, function() local x = find(h, "Slab2_2"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(9.4886, 0.2769, -12.6115, 0.7362, -0.0644, -0.6737, -0.1012, 0.9738, -0.2037, 0.6692, 0.2181, 0.7104) or CFrame.new(9.4886, 0.2769, -12.6115, 0.7362, -0.0644, -0.6737, -0.1012, 0.9738, -0.2037, 0.6692, 0.2181, 0.7104)}):Play() end)
  task.delay(1.7009, function() local x = find(h, "Slab2_3"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(12.2791, 0.2769, -8.9163, 0.444, 0.0388, -0.8952, -0.3296, 0.9361, -0.1229, 0.8332, 0.3496, 0.4285) or CFrame.new(12.2791, 0.2769, -8.9163, 0.444, 0.0388, -0.8952, -0.3296, 0.9361, -0.1229, 0.8332, 0.3496, 0.4285)}):Play() end)
  task.delay(1.7009, function() local x = find(h, "Slab2_4"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(13.5463, 0.2177, -4.4626, 0.0923, 0, -0.9957, -0.2745, 0.9613, -0.0254, 0.9572, 0.2756, 0.0887) or CFrame.new(13.5463, 0.2177, -4.4626, 0.0923, 0, -0.9957, -0.2745, 0.9613, -0.0254, 0.9572, 0.2756, 0.0887)}):Play() end)
  task.delay(1.7009, function() local x = find(h, "Slab2_5"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(13.119, 0.2769, 0.1482, -0.2726, 0.0239, -0.9618, -0.1803, 0.9807, 0.0754, 0.9451, 0.194, -0.2631) or CFrame.new(13.119, 0.2769, 0.1482, -0.2726, 0.0239, -0.9618, -0.1803, 0.9807, 0.0754, 0.9451, 0.194, -0.2631)}):Play() end)
  task.delay(1.7009, function() local x = find(h, "Slab2_6"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(11.055, 0.2769, 4.2932, -0.6003, -0.0525, -0.798, -0.3029, 0.9384, 0.1661, 0.7402, 0.3414, -0.5793) or CFrame.new(11.055, 0.2769, 4.2932, -0.6003, -0.0525, -0.798, -0.3029, 0.9384, 0.1661, 0.7402, 0.3414, -0.5793)}):Play() end)
  task.delay(1.7009, function() local x = find(h, "Slab2_7"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(7.633, 0.2177, 7.4127, -0.8502, 0, -0.5264, -0.1451, 0.9613, 0.2344, 0.506, 0.2756, -0.8173) or CFrame.new(7.633, 0.2177, 7.4127, -0.8502, 0, -0.5264, -0.1451, 0.9613, 0.2344, 0.506, 0.2756, -0.8173)}):Play() end)
  task.delay(1.7009, function() local x = find(h, "Slab2_8"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.3152, 0.2769, 9.0855, -0.9792, 0.0857, -0.1837, 0.0333, 0.962, 0.2709, 0.2, 0.2592, -0.9449) or CFrame.new(3.3152, 0.2769, 9.0855, -0.9792, 0.0857, -0.1837, 0.0333, 0.962, 0.2709, 0.2, 0.2592, -0.9449)}):Play() end)
  task.delay(1.7009, function() local x = find(h, "Slab2_9"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.3152, 0.2769, 9.0855, -0.9792, -0.0857, 0.1837, -0.0333, 0.962, 0.2709, -0.2, 0.2592, -0.9449) or CFrame.new(-1.3152, 0.2769, 9.0855, -0.9792, -0.0857, 0.1837, -0.0333, 0.962, 0.2709, -0.2, 0.2592, -0.9449)}):Play() end)
  task.delay(1.7009, function() local x = find(h, "Slab2_10"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-5.633, 0.2177, 7.4127, -0.8502, 0, 0.5264, 0.1451, 0.9613, 0.2344, -0.506, 0.2756, -0.8173) or CFrame.new(-5.633, 0.2177, 7.4127, -0.8502, 0, 0.5264, 0.1451, 0.9613, 0.2344, -0.506, 0.2756, -0.8173)}):Play() end)
  task.delay(1.7009, function() local x = find(h, "Slab2_11"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-9.055, 0.2769, 4.2932, -0.6003, 0.0525, 0.798, 0.3029, 0.9384, 0.1661, -0.7402, 0.3414, -0.5793) or CFrame.new(-9.055, 0.2769, 4.2932, -0.6003, 0.0525, 0.798, 0.3029, 0.9384, 0.1661, -0.7402, 0.3414, -0.5793)}):Play() end)
  task.delay(1.7009, function() local x = find(h, "Slab2_12"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-11.119, 0.2769, 0.1482, -0.2726, -0.0239, 0.9618, 0.1803, 0.9807, 0.0754, -0.9451, 0.194, -0.2631) or CFrame.new(-11.119, 0.2769, 0.1482, -0.2726, -0.0239, 0.9618, 0.1803, 0.9807, 0.0754, -0.9451, 0.194, -0.2631)}):Play() end)
  task.delay(1.7009, function() local x = find(h, "Slab2_13"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-11.5463, 0.2177, -4.4626, 0.0923, 0, 0.9957, 0.2745, 0.9613, -0.0254, -0.9572, 0.2756, 0.0887) or CFrame.new(-11.5463, 0.2177, -4.4626, 0.0923, 0, 0.9957, 0.2745, 0.9613, -0.0254, -0.9572, 0.2756, 0.0887)}):Play() end)
  task.delay(1.7009, function() local x = find(h, "Slab2_14"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-10.2791, 0.2769, -8.9163, 0.444, -0.0388, 0.8952, 0.3296, 0.9361, -0.1229, -0.8332, 0.3496, 0.4285) or CFrame.new(-10.2791, 0.2769, -8.9163, 0.444, -0.0388, 0.8952, 0.3296, 0.9361, -0.1229, -0.8332, 0.3496, 0.4285)}):Play() end)
  task.delay(1.7009, function() local x = find(h, "Slab2_15"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-7.4886, 0.2769, -12.6115, 0.7362, 0.0644, 0.6737, 0.1012, 0.9738, -0.2037, -0.6692, 0.2181, 0.7104) or CFrame.new(-7.4886, 0.2769, -12.6115, 0.7362, 0.0644, 0.6737, 0.1012, 0.9738, -0.2037, -0.6692, 0.2181, 0.7104)}):Play() end)
  task.delay(1.7009, function() local x = find(h, "Slab2_16"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.5516, 0.2177, -15.0492, 0.9325, 0, 0.3612, 0.0996, 0.9613, -0.257, -0.3472, 0.2756, 0.8963) or CFrame.new(-3.5516, 0.2177, -15.0492, 0.9325, 0, 0.3612, 0.0996, 0.9613, -0.257, -0.3472, 0.2756, 0.8963)}):Play() end)
  task.delay(1.8059, function() local x = find(h, "PillarOut"); if not x then return end; x.Enabled = false end)
  task.delay(1.8059, function() local x = find(h, "PillarMid"); if not x then return end; x.Enabled = false end)
  task.delay(1.8059, function() local x = find(h, "PillarCore"); if not x then return end; x.Enabled = false end)
  task.delay(1.8357, function() local x = find(h, "Gear1"); local P = {Vector3.new(4.269, 0.3, -7.124), Vector3.new(4.473, 1.125, -7.363), Vector3.new(4.677, 1.4, -7.602), Vector3.new(4.882, 1.125, -7.841), Vector3.new(5.086, 0.3, -8.08)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8357, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(4.269, 0.3, -7.124), Vector3.new(4.473, 1.125, -7.363), Vector3.new(4.677, 1.4, -7.602), Vector3.new(4.882, 1.125, -7.841), Vector3.new(5.086, 0.3, -8.08)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8605, function() local x = find(h, "Gear9"); local P = {Vector3.new(-0.957, 0.3, -8.056), Vector3.new(-1.079, 1.125, -8.354), Vector3.new(-1.201, 1.4, -8.651), Vector3.new(-1.323, 1.125, -8.948), Vector3.new(-1.446, 0.3, -9.245)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8605, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-0.957, 0.3, -8.056), Vector3.new(-1.079, 1.125, -8.354), Vector3.new(-1.201, 1.4, -8.651), Vector3.new(-1.323, 1.125, -8.948), Vector3.new(-1.446, 0.3, -9.245)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9078, function() local x = find(h, "Gear0"); local P = {Vector3.new(-0.101, 0.3, -9.925), Vector3.new(-0.169, 1.125, -10.339), Vector3.new(-0.238, 1.4, -10.753), Vector3.new(-0.307, 1.125, -11.167), Vector3.new(-0.376, 0.3, -11.581)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9078, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-0.101, 0.3, -9.925), Vector3.new(-0.169, 1.125, -10.339), Vector3.new(-0.238, 1.4, -10.753), Vector3.new(-0.307, 1.125, -11.167), Vector3.new(-0.376, 0.3, -11.581)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9228, function() local x = find(h, "Gear8"); local P = {Vector3.new(-6.386, 0.3, -5.171), Vector3.new(-6.847, 1.125, -5.288), Vector3.new(-7.309, 1.4, -5.405), Vector3.new(-7.771, 1.125, -5.522), Vector3.new(-8.232, 0.3, -5.639)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9228, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-6.386, 0.3, -5.171), Vector3.new(-6.847, 1.125, -5.288), Vector3.new(-7.309, 1.4, -5.405), Vector3.new(-7.771, 1.125, -5.522), Vector3.new(-8.232, 0.3, -5.639)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9387, function() local x = find(h, "Gear4"); local P = {Vector3.new(5.063, 0.3, 3.423), Vector3.new(5.317, 1.125, 3.843), Vector3.new(5.571, 1.4, 4.264), Vector3.new(5.825, 1.125, 4.684), Vector3.new(6.079, 0.3, 5.104)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9387, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(5.063, 0.3, 3.423), Vector3.new(5.317, 1.125, 3.843), Vector3.new(5.571, 1.4, 4.264), Vector3.new(5.825, 1.125, 4.684), Vector3.new(6.079, 0.3, 5.104)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9622, function() local x = find(h, "Gear3"); local P = {Vector3.new(6.603, 0.3, -0.051), Vector3.new(6.953, 1.125, 0.152), Vector3.new(7.303, 1.4, 0.356), Vector3.new(7.653, 1.125, 0.559), Vector3.new(8.003, 0.3, 0.762)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9622, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(6.603, 0.3, -0.051), Vector3.new(6.953, 1.125, 0.152), Vector3.new(7.303, 1.4, 0.356), Vector3.new(7.653, 1.125, 0.559), Vector3.new(8.003, 0.3, 0.762)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9667, function() local x = find(h, "Late1Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9772, function() local x = find(h, "Gear7"); local P = {Vector3.new(-6.771, 0.3, -1.913), Vector3.new(-7.256, 1.125, -1.826), Vector3.new(-7.742, 1.4, -1.739), Vector3.new(-8.228, 1.125, -1.653), Vector3.new(-8.713, 0.3, -1.566)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9772, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-6.771, 0.3, -1.913), Vector3.new(-7.256, 1.125, -1.826), Vector3.new(-7.742, 1.4, -1.739), Vector3.new(-8.228, 1.125, -1.653), Vector3.new(-8.713, 0.3, -1.566)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9862, function() local x = find(h, "Gear5"); local P = {Vector3.new(0.46, 0.3, 1.696), Vector3.new(0.426, 1.125, 2.009), Vector3.new(0.392, 1.4, 2.321), Vector3.new(0.359, 1.125, 2.633), Vector3.new(0.325, 0.3, 2.945)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9862, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(0.46, 0.3, 1.696), Vector3.new(0.426, 1.125, 2.009), Vector3.new(0.392, 1.4, 2.321), Vector3.new(0.359, 1.125, 2.633), Vector3.new(0.325, 0.3, 2.945)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0079, function() local x = find(h, "Gear6"); local P = {Vector3.new(-1.368, 0.3, 1), Vector3.new(-1.516, 1.125, 1.269), Vector3.new(-1.664, 1.4, 1.538), Vector3.new(-1.813, 1.125, 1.806), Vector3.new(-1.961, 0.3, 2.075)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0079, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-1.368, 0.3, 1), Vector3.new(-1.516, 1.125, 1.269), Vector3.new(-1.664, 1.4, 1.538), Vector3.new(-1.813, 1.125, 1.806), Vector3.new(-1.961, 0.3, 2.075)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0343, function() local x = find(h, "Gear2"); local P = {Vector3.new(6.027, 0.3, -5.824), Vector3.new(6.341, 1.125, -5.982), Vector3.new(6.655, 1.4, -6.14), Vector3.new(6.969, 1.125, -6.297), Vector3.new(7.283, 0.3, -6.455)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0343, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(6.027, 0.3, -5.824), Vector3.new(6.341, 1.125, -5.982), Vector3.new(6.655, 1.4, -6.14), Vector3.new(6.969, 1.125, -6.297), Vector3.new(7.283, 0.3, -6.455)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0367, function() local x = find(h, "Late1.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0767, function() local x = find(h, "Late1Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2557, function() local x = find(h, "Gear1"); local P = {Vector3.new(5.086, 0.794, -8.08), Vector3.new(5.138, 0.794, -8.141)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2557, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(5.086, 0.794, -8.08), Vector3.new(5.138, 0.794, -8.141)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2667, function() local x = find(h, "Late1.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(2.2667, function() local x = find(h, "Late1.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late1.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2805, function() local x = find(h, "Gear9"); local P = {Vector3.new(-1.446, 0.597, -9.245), Vector3.new(-1.476, 0.597, -9.319)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2805, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-1.446, 0.597, -9.245), Vector3.new(-1.476, 0.597, -9.319)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3278, function() local x = find(h, "Gear0"); local P = {Vector3.new(-0.376, 0.733, -11.581), Vector3.new(-0.389, 0.733, -11.66)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3278, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-0.376, 0.733, -11.581), Vector3.new(-0.389, 0.733, -11.66)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3428, function() local x = find(h, "Gear8"); local P = {Vector3.new(-8.232, 0.841, -5.639), Vector3.new(-8.31, 0.841, -5.659)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3428, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-8.232, 0.841, -5.639), Vector3.new(-8.31, 0.841, -5.659)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3519, function() local x = find(h, "Gear1"); local P = {Vector3.new(5.138, 0.636, -8.141), Vector3.new(5.19, 0.636, -8.201)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3519, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(5.138, 0.636, -8.141), Vector3.new(5.19, 0.636, -8.201)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3587, function() local x = find(h, "Gear4"); local P = {Vector3.new(6.079, 0.778, 5.104), Vector3.new(6.12, 0.778, 5.173)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3587, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(6.079, 0.778, 5.104), Vector3.new(6.12, 0.778, 5.173)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3768, function() local x = find(h, "Gear9"); local P = {Vector3.new(-1.476, 0.495, -9.319), Vector3.new(-1.507, 0.495, -9.393)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3768, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-1.476, 0.495, -9.319), Vector3.new(-1.507, 0.495, -9.393)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3822, function() local x = find(h, "Gear3"); local P = {Vector3.new(8.003, 0.576, 0.762), Vector3.new(8.073, 0.576, 0.802)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3822, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(8.003, 0.576, 0.762), Vector3.new(8.073, 0.576, 0.802)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3972, function() local x = find(h, "Gear7"); local P = {Vector3.new(-8.713, 0.82, -1.566), Vector3.new(-8.792, 0.82, -1.552)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3972, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-8.713, 0.82, -1.566), Vector3.new(-8.792, 0.82, -1.552)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4062, function() local x = find(h, "Gear5"); local P = {Vector3.new(0.325, 0.715, 2.945), Vector3.new(0.316, 0.715, 3.025)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4062, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(0.325, 0.715, 2.945), Vector3.new(0.316, 0.715, 3.025)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4240, function() local x = find(h, "Gear0"); local P = {Vector3.new(-0.389, 0.597, -11.66), Vector3.new(-0.402, 0.597, -11.739)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4240, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-0.389, 0.597, -11.66), Vector3.new(-0.402, 0.597, -11.739)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4279, function() local x = find(h, "Gear6"); local P = {Vector3.new(-1.961, 0.691, 2.075), Vector3.new(-1.999, 0.691, 2.145)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4279, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-1.961, 0.691, 2.075), Vector3.new(-1.999, 0.691, 2.145)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4391, function() local x = find(h, "Gear8"); local P = {Vector3.new(-8.31, 0.675, -5.659), Vector3.new(-8.387, 0.675, -5.679)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4391, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-8.31, 0.675, -5.659), Vector3.new(-8.387, 0.675, -5.679)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4482, function() local x = find(h, "Gear1"); local P = {Vector3.new(5.19, 0.528, -8.201), Vector3.new(5.242, 0.528, -8.262)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4482, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(5.19, 0.528, -8.201), Vector3.new(5.242, 0.528, -8.262)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4543, function() local x = find(h, "Gear2"); local P = {Vector3.new(7.283, 0.69, -6.455), Vector3.new(7.355, 0.69, -6.491)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4543, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(7.283, 0.69, -6.455), Vector3.new(7.355, 0.69, -6.491)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4550, function() local x = find(h, "Gear4"); local P = {Vector3.new(6.12, 0.629, 5.173), Vector3.new(6.161, 0.629, 5.241)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4550, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(6.12, 0.629, 5.173), Vector3.new(6.161, 0.629, 5.241)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4730, function() local x = find(h, "Gear9"); local P = {Vector3.new(-1.507, 0.425, -9.393), Vector3.new(-1.537, 0.425, -9.467)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4730, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-1.507, 0.425, -9.393), Vector3.new(-1.537, 0.425, -9.467)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4784, function() local x = find(h, "Gear3"); local P = {Vector3.new(8.073, 0.48, 0.802), Vector3.new(8.142, 0.48, 0.842)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4784, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(8.073, 0.48, 0.802), Vector3.new(8.142, 0.48, 0.842)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4935, function() local x = find(h, "Gear7"); local P = {Vector3.new(-8.792, 0.655, -1.552), Vector3.new(-8.871, 0.655, -1.538)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4935, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-8.792, 0.655, -1.552), Vector3.new(-8.871, 0.655, -1.538)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5024, function() local x = find(h, "Gear5"); local P = {Vector3.new(0.316, 0.58, 3.025), Vector3.new(0.308, 0.58, 3.104)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5024, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(0.316, 0.58, 3.025), Vector3.new(0.308, 0.58, 3.104)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5203, function() local x = find(h, "Gear0"); local P = {Vector3.new(-0.402, 0.502, -11.739), Vector3.new(-0.415, 0.502, -11.818)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5203, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-0.402, 0.502, -11.739), Vector3.new(-0.415, 0.502, -11.818)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5241, function() local x = find(h, "Gear6"); local P = {Vector3.new(-1.999, 0.566, 2.145), Vector3.new(-2.038, 0.566, 2.215)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5241, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-1.999, 0.566, 2.145), Vector3.new(-2.038, 0.566, 2.215)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5353, function() local x = find(h, "Gear8"); local P = {Vector3.new(-8.387, 0.56, -5.679), Vector3.new(-8.465, 0.56, -5.698)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5353, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-8.387, 0.56, -5.679), Vector3.new(-8.465, 0.56, -5.698)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5444, function() local x = find(h, "Gear1"); local P = {Vector3.new(5.242, 0.399, -8.262), Vector3.new(5.294, 0.399, -8.323)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5444, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(5.242, 0.399, -8.262), Vector3.new(5.294, 0.399, -8.323)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5505, function() local x = find(h, "Gear2"); local P = {Vector3.new(7.355, 0.565, -6.491), Vector3.new(7.426, 0.565, -6.527)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5505, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(7.355, 0.565, -6.491), Vector3.new(7.426, 0.565, -6.527)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5512, function() local x = find(h, "Gear4"); local P = {Vector3.new(6.161, 0.526, 5.241), Vector3.new(6.203, 0.526, 5.309)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5512, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(6.161, 0.526, 5.241), Vector3.new(6.203, 0.526, 5.309)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5693, function() local x = find(h, "Gear9"); local P = {Vector3.new(-1.537, 0.342, -9.467), Vector3.new(-1.567, 0.342, -9.541)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5693, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-1.537, 0.342, -9.467), Vector3.new(-1.567, 0.342, -9.541)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5747, function() local x = find(h, "Gear3"); local P = {Vector3.new(8.142, 0.414, 0.842), Vector3.new(8.211, 0.414, 0.882)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5747, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(8.142, 0.414, 0.842), Vector3.new(8.211, 0.414, 0.882)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5897, function() local x = find(h, "Gear7"); local P = {Vector3.new(-8.871, 0.541, -1.538), Vector3.new(-8.949, 0.541, -1.524)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5897, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-8.871, 0.541, -1.538), Vector3.new(-8.949, 0.541, -1.524)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5987, function() local x = find(h, "Gear5"); local P = {Vector3.new(0.308, 0.486, 3.104), Vector3.new(0.299, 0.486, 3.184)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5987, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(0.308, 0.486, 3.104), Vector3.new(0.299, 0.486, 3.184)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6165, function() local x = find(h, "Gear0"); local P = {Vector3.new(-0.415, 0.391, -11.818), Vector3.new(-0.428, 0.391, -11.897)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6165, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-0.415, 0.391, -11.818), Vector3.new(-0.428, 0.391, -11.897)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6204, function() local x = find(h, "Gear6"); local P = {Vector3.new(-2.038, 0.48, 2.215), Vector3.new(-2.076, 0.48, 2.285)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6204, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-2.038, 0.48, 2.215), Vector3.new(-2.076, 0.48, 2.285)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6316, function() local x = find(h, "Gear8"); local P = {Vector3.new(-8.465, 0.424, -5.698), Vector3.new(-8.542, 0.424, -5.718)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6316, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-8.465, 0.424, -5.698), Vector3.new(-8.542, 0.424, -5.718)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6468, function() local x = find(h, "Gear2"); local P = {Vector3.new(7.426, 0.48, -6.527), Vector3.new(7.498, 0.48, -6.563)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6468, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(7.426, 0.48, -6.527), Vector3.new(7.498, 0.48, -6.563)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6475, function() local x = find(h, "Gear4"); local P = {Vector3.new(6.203, 0.405, 5.309), Vector3.new(6.244, 0.405, 5.378)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6475, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(6.203, 0.405, 5.309), Vector3.new(6.244, 0.405, 5.378)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6709, function() local x = find(h, "Gear3"); local P = {Vector3.new(8.211, 0.336, 0.882), Vector3.new(8.28, 0.336, 0.922)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6709, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(8.211, 0.336, 0.882), Vector3.new(8.28, 0.336, 0.922)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6860, function() local x = find(h, "Gear7"); local P = {Vector3.new(-8.949, 0.406, -1.524), Vector3.new(-9.028, 0.406, -1.51)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6860, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-8.949, 0.406, -1.524), Vector3.new(-9.028, 0.406, -1.51)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6949, function() local x = find(h, "Gear5"); local P = {Vector3.new(0.299, 0.376, 3.184), Vector3.new(0.29, 0.376, 3.263)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6949, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(0.299, 0.376, 3.184), Vector3.new(0.29, 0.376, 3.263)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.7166, function() local x = find(h, "Gear6"); local P = {Vector3.new(-2.076, 0.378, 2.285), Vector3.new(-2.115, 0.378, 2.355)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.7166, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-2.076, 0.378, 2.285), Vector3.new(-2.115, 0.378, 2.355)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.7430, function() local x = find(h, "Gear2"); local P = {Vector3.new(7.498, 0.378, -6.563), Vector3.new(7.569, 0.378, -6.599)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.7430, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(7.498, 0.378, -6.563), Vector3.new(7.569, 0.378, -6.599)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5116, function() local x = find(h, "GearBolt9"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0175, 0.0266, 0.0202)}):Play() end)
  task.delay(3.5335, function() local x = find(h, "GearBolt4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0151, 0.0231, 0.0175)}):Play() end)
  task.delay(3.5356, function() local x = find(h, "GearBolt7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0149, 0.0227, 0.0172)}):Play() end)
  task.delay(3.5421, function() local x = find(h, "GearBolt8"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0178, 0.0271, 0.0206)}):Play() end)
  task.delay(3.7337, function() local x = find(h, "GearBolt5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.015, 0.0229, 0.0173)}):Play() end)
  task.delay(3.7593, function() local x = find(h, "GearBolt6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0196, 0.0299, 0.0227)}):Play() end)
  task.delay(3.7610, function() local x = find(h, "GearBolt0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0166, 0.0252, 0.0191)}):Play() end)
  task.delay(3.7941, function() local x = find(h, "GearBolt2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0185, 0.0282, 0.0214)}):Play() end)
  task.delay(3.8417, function() local x = find(h, "ScarRim"); TweenService:Create(x, TweenInfo.new(2.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.0387, -2.4071, -3.3421, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907) or CFrame.new(1.0387, -2.4071, -3.3421, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907)}):Play() end)
  task.delay(3.8417, function() local x = find(h, "Slab0_0"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1, -2.4079, -8.9, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1, -2.4079, -8.9, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(3.8417, function() local x = find(h, "Slab0_1"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(4.5996, -1.8934, -7.5898, 0.766, 0, -0.6428, 0, 1, 0, 0.6428, 0, 0.766) or CFrame.new(4.5996, -1.8934, -7.5898, 0.766, 0, -0.6428, 0, 1, 0, 0.6428, 0, 0.766)}):Play() end)
  task.delay(3.8417, function() local x = find(h, "Slab0_2"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(6.5149, -2.4079, -4.2724, 0.1736, 0, -0.9848, 0, 1, 0, 0.9848, 0, 0.1736) or CFrame.new(6.5149, -2.4079, -4.2724, 0.1736, 0, -0.9848, 0, 1, 0, 0.9848, 0, 0.1736)}):Play() end)
  task.delay(3.8417, function() local x = find(h, "Slab0_3"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(5.8497, -2.4079, -0.5, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) or CFrame.new(5.8497, -2.4079, -0.5, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5)}):Play() end)
  task.delay(3.8417, function() local x = find(h, "Slab0_4"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.9153, -1.8934, 1.9623, -0.9397, 0, -0.342, 0, 1, 0, 0.342, 0, -0.9397) or CFrame.new(2.9153, -1.8934, 1.9623, -0.9397, 0, -0.342, 0, 1, 0, 0.342, 0, -0.9397)}):Play() end)
  task.delay(3.8417, function() local x = find(h, "Slab0_5"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.9153, -2.4079, 1.9623, -0.9397, 0, 0.342, 0, 1, 0, -0.342, 0, -0.9397) or CFrame.new(-0.9153, -2.4079, 1.9623, -0.9397, 0, 0.342, 0, 1, 0, -0.342, 0, -0.9397)}):Play() end)
  task.delay(3.8417, function() local x = find(h, "Slab0_6"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.8497, -2.4079, -0.5, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) or CFrame.new(-3.8497, -2.4079, -0.5, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5)}):Play() end)
  task.delay(3.8417, function() local x = find(h, "Slab0_7"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-4.5149, -1.8934, -4.2724, 0.1736, 0, 0.9848, 0, 1, 0, -0.9848, 0, 0.1736) or CFrame.new(-4.5149, -1.8934, -4.2724, 0.1736, 0, 0.9848, 0, 1, 0, -0.9848, 0, 0.1736)}):Play() end)
  task.delay(3.8417, function() local x = find(h, "Slab0_8"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.5996, -2.4079, -7.5898, 0.766, 0, 0.6428, 0, 1, 0, -0.6428, 0, 0.766) or CFrame.new(-2.5996, -2.4079, -7.5898, 0.766, 0, 0.6428, 0, 1, 0, -0.6428, 0, 0.766)}):Play() end)
  task.delay(3.8417, function() local x = find(h, "Gear0"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0914, 0.0151, 0.0904)}):Play() end)
  task.delay(3.8417, function() local x = find(h, "Gear0Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0914, 0.0151, 0.0904)}):Play() end)
  task.delay(3.8774, function() local x = find(h, "GearBolt1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0226, 0.0344, 0.0261)}):Play() end)
  task.delay(3.8776, function() local x = find(h, "ScarChip7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0934, 0.0452, 0.0572)}):Play() end)
  task.delay(3.9096, function() local x = find(h, "ScarChip5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0976, 0.0842, 0.0804)}):Play() end)
  task.delay(3.9117, function() local x = find(h, "Gear1"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1055, 0.0159, 0.1055)}):Play() end)
  task.delay(3.9117, function() local x = find(h, "Gear1Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1055, 0.0159, 0.1055)}):Play() end)
  task.delay(3.9661, function() local x = find(h, "ScarChip15"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0957, 0.0826, 0.0788)}):Play() end)
  task.delay(3.9705, function() local x = find(h, "ScarChip18"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0573, 0.0736, 0.081)}):Play() end)
  task.delay(3.9817, function() local x = find(h, "Gear2"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0833, 0.0138, 0.0824)}):Play() end)
  task.delay(3.9817, function() local x = find(h, "Gear2Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0833, 0.0138, 0.0824)}):Play() end)
  task.delay(4.0018, function() local x = find(h, "ScarChip3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0647, 0.0832, 0.0915)}):Play() end)
  task.delay(4.0095, function() local x = find(h, "GearBolt3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0231, 0.0353, 0.0267)}):Play() end)
  task.delay(4.0380, function() local x = find(h, "ScarChip2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0995, 0.0482, 0.061)}):Play() end)
  task.delay(4.0517, function() local x = find(h, "Slab1_0"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.2017, -2.6486, -12.2327, 0.9709, 0, -0.2393, 0, 1, 0, 0.2393, 0, 0.9709) or CFrame.new(3.2017, -2.6486, -12.2327, 0.9709, 0, -0.2393, 0, 1, 0, 0.2393, 0, 0.9709)}):Play() end)
  task.delay(4.0517, function() local x = find(h, "Slab1_1"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(7.1007, -2.0827, -10.1863, 0.7485, 0, -0.6631, 0, 1, 0, 0.6631, 0, 0.7485) or CFrame.new(7.1007, -2.0827, -10.1863, 0.7485, 0, -0.6631, 0, 1, 0, 0.6631, 0, 0.7485)}):Play() end)
  task.delay(4.0517, function() local x = find(h, "Slab1_2"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(9.6021, -2.6486, -6.5624, 0.3546, 0, -0.935, 0, 1, 0, 0.935, 0, 0.3546) or CFrame.new(9.6021, -2.6486, -6.5624, 0.3546, 0, -0.935, 0, 1, 0, 0.935, 0, 0.3546)}):Play() end)
  task.delay(4.0517, function() local x = find(h, "Slab1_3"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(10.1329, -2.6486, -2.1911, -0.1205, 0, -0.9927, 0, 1, 0, 0.9927, 0, -0.1205) or CFrame.new(10.1329, -2.6486, -2.1911, -0.1205, 0, -0.9927, 0, 1, 0, 0.9927, 0, -0.1205)}):Play() end)
  task.delay(4.0517, function() local x = find(h, "Slab1_4"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(8.5715, -2.0827, 1.9262, -0.5681, 0, -0.823, 0, 1, 0, 0.823, 0, -0.5681) or CFrame.new(8.5715, -2.0827, 1.9262, -0.5681, 0, -0.823, 0, 1, 0, 0.823, 0, -0.5681)}):Play() end)
  task.delay(4.0517, function() local x = find(h, "Slab1_5"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(5.2755, -2.6486, 4.8462, -0.8855, 0, -0.4647, 0, 1, 0, 0.4647, 0, -0.8855) or CFrame.new(5.2755, -2.6486, 4.8462, -0.8855, 0, -0.4647, 0, 1, 0, 0.4647, 0, -0.8855)}):Play() end)
  task.delay(4.0517, function() local x = find(h, "Slab1_6"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1, -2.6486, 5.9, -1, 0, 0, 0, 1, 0, 0, 0, -1) or CFrame.new(1, -2.6486, 5.9, -1, 0, 0, 0, 1, 0, 0, 0, -1)}):Play() end)
  task.delay(4.0517, function() local x = find(h, "Slab1_7"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.2755, -2.0827, 4.8462, -0.8855, 0, 0.4647, 0, 1, 0, -0.4647, 0, -0.8855) or CFrame.new(-3.2755, -2.0827, 4.8462, -0.8855, 0, 0.4647, 0, 1, 0, -0.4647, 0, -0.8855)}):Play() end)
  task.delay(4.0517, function() local x = find(h, "Slab1_8"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-6.5715, -2.6486, 1.9262, -0.5681, 0, 0.823, 0, 1, 0, -0.823, 0, -0.5681) or CFrame.new(-6.5715, -2.6486, 1.9262, -0.5681, 0, 0.823, 0, 1, 0, -0.823, 0, -0.5681)}):Play() end)
  task.delay(4.0517, function() local x = find(h, "Slab1_9"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-8.1329, -2.6486, -2.1911, -0.1205, 0, 0.9927, 0, 1, 0, -0.9927, 0, -0.1205) or CFrame.new(-8.1329, -2.6486, -2.1911, -0.1205, 0, 0.9927, 0, 1, 0, -0.9927, 0, -0.1205)}):Play() end)
  task.delay(4.0517, function() local x = find(h, "Slab1_10"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-7.6021, -2.0827, -6.5624, 0.3546, 0, 0.935, 0, 1, 0, -0.935, 0, 0.3546) or CFrame.new(-7.6021, -2.0827, -6.5624, 0.3546, 0, 0.935, 0, 1, 0, -0.935, 0, 0.3546)}):Play() end)
  task.delay(4.0517, function() local x = find(h, "Slab1_11"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-5.1007, -2.6486, -10.1863, 0.7485, 0, 0.6631, 0, 1, 0, -0.6631, 0, 0.7485) or CFrame.new(-5.1007, -2.6486, -10.1863, 0.7485, 0, 0.6631, 0, 1, 0, -0.6631, 0, 0.7485)}):Play() end)
  task.delay(4.0517, function() local x = find(h, "Slab1_12"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.2017, -2.6486, -12.2327, 0.9709, 0, 0.2393, 0, 1, 0, -0.2393, 0, 0.9709) or CFrame.new(-1.2017, -2.6486, -12.2327, 0.9709, 0, 0.2393, 0, 1, 0, -0.2393, 0, 0.9709)}):Play() end)
  task.delay(4.0517, function() local x = find(h, "Gear3"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.064, 0.0096, 0.064)}):Play() end)
  task.delay(4.0517, function() local x = find(h, "Gear3Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.064, 0.0096, 0.064)}):Play() end)
  task.delay(4.0610, function() local x = find(h, "ScarChip14"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1277, 0.0434, 0.1165)}):Play() end)
  task.delay(4.1217, function() local x = find(h, "Gear4"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0997, 0.0165, 0.0986)}):Play() end)
  task.delay(4.1217, function() local x = find(h, "Gear4Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0997, 0.0165, 0.0986)}):Play() end)
  task.delay(4.1290, function() local x = find(h, "ScarChip4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1331, 0.0452, 0.1214)}):Play() end)
  task.delay(4.1455, function() local x = find(h, "ScarChip12"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0523, 0.0253, 0.032)}):Play() end)
  task.delay(4.1917, function() local x = find(h, "ScarCrack0"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.1917, function() local x = find(h, "ScarCrack1"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.1917, function() local x = find(h, "ScarCrack2"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.1917, function() local x = find(h, "ScarCrack3"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.1917, function() local x = find(h, "Gear5"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0906, 0.0136, 0.0906)}):Play() end)
  task.delay(4.1917, function() local x = find(h, "Gear5Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0906, 0.0136, 0.0906)}):Play() end)
  task.delay(4.2078, function() local x = find(h, "ScarChip11"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0601, 0.0476, 0.0564)}):Play() end)
  task.delay(4.2617, function() local x = find(h, "Slab2_0"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1, -2.7691, -15.9, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1, -2.7691, -15.9, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(4.2617, function() local x = find(h, "Slab2_1"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(5.5516, -2.1773, -15.0492, 0.9325, 0, -0.3612, 0, 1, 0, 0.3612, 0, 0.9325) or CFrame.new(5.5516, -2.1773, -15.0492, 0.9325, 0, -0.3612, 0, 1, 0, 0.3612, 0, 0.9325)}):Play() end)
  task.delay(4.2617, function() local x = find(h, "Slab2_2"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(9.4886, -2.7691, -12.6115, 0.739, 0, -0.6737, 0, 1, 0, 0.6737, 0, 0.739) or CFrame.new(9.4886, -2.7691, -12.6115, 0.739, 0, -0.6737, 0, 1, 0, 0.6737, 0, 0.739)}):Play() end)
  task.delay(4.2617, function() local x = find(h, "Slab2_3"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(12.2791, -2.7691, -8.9163, 0.4457, 0, -0.8952, 0, 1, 0, 0.8952, 0, 0.4457) or CFrame.new(12.2791, -2.7691, -8.9163, 0.4457, 0, -0.8952, 0, 1, 0, 0.8952, 0, 0.4457)}):Play() end)
  task.delay(4.2617, function() local x = find(h, "Slab2_4"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(13.5463, -2.1773, -4.4626, 0.0923, 0, -0.9957, 0, 1, 0, 0.9957, 0, 0.0923) or CFrame.new(13.5463, -2.1773, -4.4626, 0.0923, 0, -0.9957, 0, 1, 0, 0.9957, 0, 0.0923)}):Play() end)
  task.delay(4.2617, function() local x = find(h, "Slab2_5"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(13.119, -2.7691, 0.1482, -0.2737, 0, -0.9618, 0, 1, 0, 0.9618, 0, -0.2737) or CFrame.new(13.119, -2.7691, 0.1482, -0.2737, 0, -0.9618, 0, 1, 0, 0.9618, 0, -0.2737)}):Play() end)
  task.delay(4.2617, function() local x = find(h, "Slab2_6"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(11.055, -2.7691, 4.2932, -0.6026, 0, -0.798, 0, 1, 0, 0.798, 0, -0.6026) or CFrame.new(11.055, -2.7691, 4.2932, -0.6026, 0, -0.798, 0, 1, 0, 0.798, 0, -0.6026)}):Play() end)
  task.delay(4.2617, function() local x = find(h, "Slab2_7"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(7.633, -2.1773, 7.4127, -0.8502, 0, -0.5264, 0, 1, 0, 0.5264, 0, -0.8502) or CFrame.new(7.633, -2.1773, 7.4127, -0.8502, 0, -0.5264, 0, 1, 0, 0.5264, 0, -0.8502)}):Play() end)
  task.delay(4.2617, function() local x = find(h, "Slab2_8"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.3152, -2.7691, 9.0855, -0.983, 0, -0.1837, 0, 1, 0, 0.1837, 0, -0.983) or CFrame.new(3.3152, -2.7691, 9.0855, -0.983, 0, -0.1837, 0, 1, 0, 0.1837, 0, -0.983)}):Play() end)
  task.delay(4.2617, function() local x = find(h, "Slab2_9"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.3152, -2.7691, 9.0855, -0.983, 0, 0.1837, 0, 1, 0, -0.1837, 0, -0.983) or CFrame.new(-1.3152, -2.7691, 9.0855, -0.983, 0, 0.1837, 0, 1, 0, -0.1837, 0, -0.983)}):Play() end)
  task.delay(4.2617, function() local x = find(h, "Slab2_10"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-5.633, -2.1773, 7.4127, -0.8502, 0, 0.5264, 0, 1, 0, -0.5264, 0, -0.8502) or CFrame.new(-5.633, -2.1773, 7.4127, -0.8502, 0, 0.5264, 0, 1, 0, -0.5264, 0, -0.8502)}):Play() end)
  task.delay(4.2617, function() local x = find(h, "Slab2_11"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-9.055, -2.7691, 4.2932, -0.6026, 0, 0.798, 0, 1, 0, -0.798, 0, -0.6026) or CFrame.new(-9.055, -2.7691, 4.2932, -0.6026, 0, 0.798, 0, 1, 0, -0.798, 0, -0.6026)}):Play() end)
  task.delay(4.2617, function() local x = find(h, "Slab2_12"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-11.119, -2.7691, 0.1482, -0.2737, 0, 0.9618, 0, 1, 0, -0.9618, 0, -0.2737) or CFrame.new(-11.119, -2.7691, 0.1482, -0.2737, 0, 0.9618, 0, 1, 0, -0.9618, 0, -0.2737)}):Play() end)
  task.delay(4.2617, function() local x = find(h, "Slab2_13"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-11.5463, -2.1773, -4.4626, 0.0923, 0, 0.9957, 0, 1, 0, -0.9957, 0, 0.0923) or CFrame.new(-11.5463, -2.1773, -4.4626, 0.0923, 0, 0.9957, 0, 1, 0, -0.9957, 0, 0.0923)}):Play() end)
  task.delay(4.2617, function() local x = find(h, "Slab2_14"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-10.2791, -2.7691, -8.9163, 0.4457, 0, 0.8952, 0, 1, 0, -0.8952, 0, 0.4457) or CFrame.new(-10.2791, -2.7691, -8.9163, 0.4457, 0, 0.8952, 0, 1, 0, -0.8952, 0, 0.4457)}):Play() end)
  task.delay(4.2617, function() local x = find(h, "Slab2_15"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-7.4886, -2.7691, -12.6115, 0.739, 0, 0.6737, 0, 1, 0, -0.6737, 0, 0.739) or CFrame.new(-7.4886, -2.7691, -12.6115, 0.739, 0, 0.6737, 0, 1, 0, -0.6737, 0, 0.739)}):Play() end)
  task.delay(4.2617, function() local x = find(h, "Slab2_16"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.5516, -2.1773, -15.0492, 0.9325, 0, 0.3612, 0, 1, 0, -0.3612, 0, 0.9325) or CFrame.new(-3.5516, -2.1773, -15.0492, 0.9325, 0, 0.3612, 0, 1, 0, -0.3612, 0, 0.9325)}):Play() end)
  task.delay(4.2617, function() local x = find(h, "Gear6"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0834, 0.0138, 0.0826)}):Play() end)
  task.delay(4.2617, function() local x = find(h, "Gear6Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0834, 0.0138, 0.0826)}):Play() end)
  task.delay(4.3088, function() local x = find(h, "ScarChip9"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.121, 0.0411, 0.1104)}):Play() end)
  task.delay(4.3317, function() local x = find(h, "Gear7"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1105, 0.0166, 0.1105)}):Play() end)
  task.delay(4.3317, function() local x = find(h, "Gear7Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1105, 0.0166, 0.1105)}):Play() end)
  task.delay(4.3667, function() local x = find(h, "Gear0"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.3667, function() local x = find(h, "Gear0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.4013, function() local x = find(h, "ScarChip8"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0875, 0.1124, 0.1237)}):Play() end)
  task.delay(4.4017, function() local x = find(h, "Gear8"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1114, 0.0184, 0.1102)}):Play() end)
  task.delay(4.4017, function() local x = find(h, "Gear8Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1114, 0.0184, 0.1102)}):Play() end)
  task.delay(4.4024, function() local x = find(h, "ScarChip16"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1138, 0.09, 0.1067)}):Play() end)
  task.delay(4.4220, function() local x = find(h, "ScarChip0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0524, 0.0452, 0.0431)}):Play() end)
  task.delay(4.4367, function() local x = find(h, "Gear1"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.4367, function() local x = find(h, "Gear1Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.4475, function() local x = find(h, "ScarChip1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1065, 0.0842, 0.0999)}):Play() end)
  task.delay(4.4568, function() local x = find(h, "ScarChip10"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0412, 0.0355, 0.0339)}):Play() end)
  task.delay(4.4717, function() local x = find(h, "Gear9"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.068, 0.0102, 0.068)}):Play() end)
  task.delay(4.4717, function() local x = find(h, "Gear9Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.068, 0.0102, 0.068)}):Play() end)
  task.delay(4.4745, function() local x = find(h, "ScarChip13"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0834, 0.1072, 0.1179)}):Play() end)
  task.delay(4.4911, function() local x = find(h, "ScarChip17"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1224, 0.0593, 0.0749)}):Play() end)
  task.delay(4.4915, function() local x = find(h, "ScarChip19"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1109, 0.0377, 0.1012)}):Play() end)
  task.delay(4.5067, function() local x = find(h, "Gear2"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.5067, function() local x = find(h, "Gear2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.5331, function() local x = find(h, "ScarChip6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1199, 0.0948, 0.1125)}):Play() end)
  task.delay(4.5767, function() local x = find(h, "Gear3"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.5767, function() local x = find(h, "Gear3Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.6467, function() local x = find(h, "Gear4"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.6467, function() local x = find(h, "Gear4Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.7167, function() local x = find(h, "Gear5"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.7167, function() local x = find(h, "Gear5Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.7517, function() local x = find(h, "Slab0_0"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.7517, function() local x = find(h, "Slab0_1"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.7517, function() local x = find(h, "Slab0_2"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.7517, function() local x = find(h, "Slab0_3"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.7517, function() local x = find(h, "Slab0_4"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.7517, function() local x = find(h, "Slab0_5"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.7517, function() local x = find(h, "Slab0_6"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.7517, function() local x = find(h, "Slab0_7"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.7517, function() local x = find(h, "Slab0_8"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.7867, function() local x = find(h, "Gear6"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.7867, function() local x = find(h, "Gear6Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.8567, function() local x = find(h, "Gear7"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.8567, function() local x = find(h, "Gear7Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9267, function() local x = find(h, "Gear8"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9267, function() local x = find(h, "Gear8Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9617, function() local x = find(h, "Slab1_0"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9617, function() local x = find(h, "Slab1_1"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9617, function() local x = find(h, "Slab1_2"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9617, function() local x = find(h, "Slab1_3"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9617, function() local x = find(h, "Slab1_4"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9617, function() local x = find(h, "Slab1_5"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9617, function() local x = find(h, "Slab1_6"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9617, function() local x = find(h, "Slab1_7"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9617, function() local x = find(h, "Slab1_8"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9617, function() local x = find(h, "Slab1_9"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9617, function() local x = find(h, "Slab1_10"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9617, function() local x = find(h, "Slab1_11"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9617, function() local x = find(h, "Slab1_12"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9967, function() local x = find(h, "Gear9"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9967, function() local x = find(h, "Gear9Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1717, function() local x = find(h, "Slab2_0"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1717, function() local x = find(h, "Slab2_1"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1717, function() local x = find(h, "Slab2_2"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1717, function() local x = find(h, "Slab2_3"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1717, function() local x = find(h, "Slab2_4"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1717, function() local x = find(h, "Slab2_5"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1717, function() local x = find(h, "Slab2_6"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1717, function() local x = find(h, "Slab2_7"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1717, function() local x = find(h, "Slab2_8"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1717, function() local x = find(h, "Slab2_9"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1717, function() local x = find(h, "Slab2_10"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1717, function() local x = find(h, "Slab2_11"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1717, function() local x = find(h, "Slab2_12"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1717, function() local x = find(h, "Slab2_13"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1717, function() local x = find(h, "Slab2_14"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1717, function() local x = find(h, "Slab2_15"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1717, function() local x = find(h, "Slab2_16"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.2417, function() local x = find(h, "GearBolt0"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.2417, function() local x = find(h, "GearBolt1"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.2417, function() local x = find(h, "GearBolt2"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.2417, function() local x = find(h, "GearBolt3"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.2417, function() local x = find(h, "GearBolt4"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.2417, function() local x = find(h, "GearBolt5"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.2417, function() local x = find(h, "GearBolt6"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.2417, function() local x = find(h, "GearBolt7"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.2417, function() local x = find(h, "GearBolt8"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.2417, function() local x = find(h, "GearBolt9"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7667, function() local x = find(h, "ScarChip0"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7667, function() local x = find(h, "ScarChip1"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7667, function() local x = find(h, "ScarChip2"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7667, function() local x = find(h, "ScarChip3"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7667, function() local x = find(h, "ScarChip4"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7667, function() local x = find(h, "ScarChip5"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7667, function() local x = find(h, "ScarChip6"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7667, function() local x = find(h, "ScarChip7"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7667, function() local x = find(h, "ScarChip8"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7667, function() local x = find(h, "ScarChip9"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7667, function() local x = find(h, "ScarChip10"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7667, function() local x = find(h, "ScarChip11"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7667, function() local x = find(h, "ScarChip12"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7667, function() local x = find(h, "ScarChip13"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7667, function() local x = find(h, "ScarChip14"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7667, function() local x = find(h, "ScarChip15"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7667, function() local x = find(h, "ScarChip16"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7667, function() local x = find(h, "ScarChip17"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7667, function() local x = find(h, "ScarChip18"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7667, function() local x = find(h, "ScarChip19"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.9417, function() local x = find(h, "ScarRim"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.29 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M