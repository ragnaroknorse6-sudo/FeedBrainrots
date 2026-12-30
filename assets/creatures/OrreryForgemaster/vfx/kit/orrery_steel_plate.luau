-- SteelPlate: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "SteelPlate", DURATION = 6.292}
M.NEEDS = {textures = {"sim:beam_paint__vt", "sim:bolt_2x2", "sim:crack_glow", "sim:crack_glow__em", "sim:fire_cel_4x4", "sim:glow_falloff", "sim:glow_falloff__em", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:of_clock_gear", "sim:of_clock_gear__em", "sim:of_clock_ring", "sim:of_clock_ring__em", "sim:ring_paint_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle", "sim:stone_cel", "sim:stone_cel__em"}, meshes = {"sim:dome", "sim:of_hoop", "sim:of_plate", "sim:of_plate_rim", "sim:plane", "sim:rock_0", "sim:rock_1", "sim:rock_2", "sim:rock_3", "sim:rock_4"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[SteelPlate] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[SteelPlate] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[SteelPlate] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[SteelPlate] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[SteelPlate] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  I[1] = Instance.new("Part"); I[1].Name = "Hit"
  I[1]:SetAttribute("SimPath", "Hit")
  soft(I[1], "CFrame", CFrame.new(1, 0.9, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(0.96, 0.96, 0.96))
  soft(I[1], "Transparency", 1)
  soft(I[1], "Shape", Enum.PartType.Ball)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("Attachment"); I[2].Name = "A"
  I[2]:SetAttribute("SimPath", "Hit.A")
  soft(I[2], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[2].Parent = I[1]
  I[3] = Instance.new("ParticleEmitter"); I[3].Name = "Flash"
  I[3]:SetAttribute("SimPath", "Hit.A.Flash")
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
  soft(I[3], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 2.7, 0)}))
  soft(I[3], "Speed", NumberRange.new(0, 0))
  I[3].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[3], "ZOffset", 6)
  I[3].Rate = 0
  I[3].Parent = I[2]
  I[4] = Instance.new("ParticleEmitter"); I[4].Name = "Burst"
  I[4]:SetAttribute("SimPath", "Hit.A.Burst")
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
  soft(I[4], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[4], "Speed", NumberRange.new(0, 0))
  I[4].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[4], "ZOffset", 3)
  I[4].Rate = 0
  I[4].Parent = I[2]
  I[5] = Instance.new("ParticleEmitter"); I[5].Name = "Dark"
  I[5]:SetAttribute("SimPath", "Hit.A.Dark")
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
  soft(I[5], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.4, 0), NumberSequenceKeypoint.new(1, 5.1, 0)}))
  soft(I[5], "Speed", NumberRange.new(0, 0))
  I[5].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[5], "ZOffset", 0.5)
  I[5].Rate = 0
  I[5].Parent = I[2]
  I[6] = Instance.new("ParticleEmitter"); I[6].Name = "Bolt"
  I[6]:SetAttribute("SimPath", "Hit.A.Bolt")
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
  soft(I[6], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.1, 0.6), NumberSequenceKeypoint.new(1, 3.6, 0.9)}))
  soft(I[6], "Speed", NumberRange.new(0, 0))
  I[6].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[6], "ZOffset", 4)
  I[6].Rate = 0
  I[6].Parent = I[2]
  I[7] = Instance.new("ParticleEmitter"); I[7].Name = "Needles"
  I[7]:SetAttribute("SimPath", "Hit.Needles")
  soft(I[7], "Brightness", 4.5)
  soft(I[7], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[7], "Drag", 3.689)
  soft(I[7], "Enabled", true)
  soft(I[7], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[7], "LightEmission", 0.5)
  soft(I[7], "LightInfluence", 0)
  soft(I[7], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[7], "Rate", 0)
  soft(I[7], "Rotation", NumberRange.new(90, 90))
  soft(I[7], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[7], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.75, 0.27), NumberSequenceKeypoint.new(0.6, 0.51, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[7], "Speed", NumberRange.new(18.5923, 36.2992))
  soft(I[7], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[7].Texture = tex(assets, "sim:spark_needle")
  soft(I[7], "ZOffset", 2)
  I[7].Rate = 0
  I[7].Parent = I[1]
  I[8] = Instance.new("ParticleEmitter"); I[8].Name = "Fire"
  I[8]:SetAttribute("SimPath", "Hit.Fire")
  soft(I[8], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[8], "Brightness", 7)
  soft(I[8], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[8], "Drag", 2.951)
  soft(I[8], "Enabled", true)
  soft(I[8], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[8], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[8], "FlipbookBlendFrames", false)
  soft(I[8], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[8], "LightInfluence", 0)
  soft(I[8], "Rate", 0)
  soft(I[8], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[8], "Rotation", NumberRange.new(0, 360))
  soft(I[8], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[8], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.48, 0), NumberSequenceKeypoint.new(0.3, 1.5, 0.42), NumberSequenceKeypoint.new(1, 0.36, 0)}))
  soft(I[8], "Speed", NumberRange.new(3.9841, 10.6241))
  I[8].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[8], "ZOffset", 1.5)
  I[8].Rate = 0
  I[8].Parent = I[1]
  I[9] = Instance.new("ParticleEmitter"); I[9].Name = "Smoke"
  I[9]:SetAttribute("SimPath", "Hit.Smoke")
  soft(I[9], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[9], "Brightness", 3)
  soft(I[9], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[9], "Drag", 2.213)
  soft(I[9], "Enabled", true)
  soft(I[9], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[9], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[9], "FlipbookBlendFrames", false)
  soft(I[9], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[9], "LightInfluence", 0.1)
  soft(I[9], "Rate", 0)
  soft(I[9], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[9], "Rotation", NumberRange.new(0, 360))
  soft(I[9], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[9], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(1, 1.95, 0.45)}))
  soft(I[9], "Speed", NumberRange.new(2.656, 6.6401))
  I[9].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[9], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[9], "ZOffset", -1)
  I[9].Rate = 0
  I[9].Parent = I[1]
  I[10] = Instance.new("Part"); I[10].Name = "HitSky"
  I[10]:SetAttribute("SimPath", "HitSky")
  soft(I[10], "CFrame", CFrame.new(1, 0.9, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[10], "Size", Vector3.new(1, 1, 1))
  soft(I[10], "Transparency", 1)
  I[10].Anchored = true; I[10].CanCollide = false; I[10].CanQuery = false; I[10].CanTouch = false; I[10].CastShadow = false
  I[10].Parent = folder
  I[11] = Instance.new("Attachment"); I[11].Name = "A"
  I[11]:SetAttribute("SimPath", "HitSky.A")
  soft(I[11], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[11].Parent = I[10]
  I[12] = Instance.new("ParticleEmitter"); I[12].Name = "Up"
  I[12]:SetAttribute("SimPath", "HitSky.A.Up")
  soft(I[12], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[12], "Brightness", 4)
  soft(I[12], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[12], "Drag", 1.623)
  soft(I[12], "Enabled", true)
  soft(I[12], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[12], "LightEmission", 1)
  soft(I[12], "LightInfluence", 0)
  soft(I[12], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[12], "Rate", 0)
  soft(I[12], "Rotation", NumberRange.new(90, 90))
  soft(I[12], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.72, 0.4), NumberSequenceKeypoint.new(0.4, 0.45, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[12], "Speed", NumberRange.new(15.0509, 32.7578))
  soft(I[12], "SpreadAngle", Vector2.new(40, 40))
  soft(I[12], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[12].Texture = tex(assets, "sim:spark_needle")
  soft(I[12], "ZOffset", 1)
  I[12].Rate = 0
  I[12].Parent = I[11]
  I[13] = Instance.new("ParticleEmitter"); I[13].Name = "Drops"
  I[13]:SetAttribute("SimPath", "HitSky.A.Drops")
  soft(I[13], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[13], "Brightness", 9)
  soft(I[13], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[13], "Drag", 0.738)
  soft(I[13], "Enabled", true)
  soft(I[13], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[13], "LightEmission", 1)
  soft(I[13], "LightInfluence", 0)
  soft(I[13], "Rate", 0)
  soft(I[13], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[13], "Speed", NumberRange.new(7.0828, 20.3629))
  soft(I[13], "SpreadAngle", Vector2.new(65, 65))
  I[13].Texture = tex(assets, "sim:glow_soft")
  I[13].Rate = 0
  I[13].Parent = I[11]
  I[14] = Instance.new("Part"); I[14].Name = "Floor"
  I[14]:SetAttribute("SimPath", "Floor")
  soft(I[14], "CFrame", CFrame.new(1, 0.45, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[14], "Size", Vector3.new(2.4, 0.1, 2.4))
  soft(I[14], "Transparency", 1)
  I[14].Anchored = true; I[14].CanCollide = false; I[14].CanQuery = false; I[14].CanTouch = false; I[14].CastShadow = false
  I[14].Parent = folder
  I[15] = Instance.new("Attachment"); I[15].Name = "A"
  I[15]:SetAttribute("SimPath", "Floor.A")
  soft(I[15], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[15].Parent = I[14]
  I[16] = Instance.new("ParticleEmitter"); I[16].Name = "Ring0"
  I[16]:SetAttribute("SimPath", "Floor.A.Ring0")
  soft(I[16], "Brightness", 5)
  soft(I[16], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[16], "Enabled", true)
  soft(I[16], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[16], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[16], "FlipbookBlendFrames", false)
  soft(I[16], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[16], "LightEmission", 0.2)
  soft(I[16], "LightInfluence", 0)
  soft(I[16], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[16], "Rate", 0)
  soft(I[16], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2, 0), NumberSequenceKeypoint.new(1, 10, 0)}))
  soft(I[16], "Speed", NumberRange.new(0.0074, 0.0074))
  I[16].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[16], "ZOffset", 0.3)
  I[16].Rate = 0
  I[16].Parent = I[15]
  I[17] = Instance.new("ParticleEmitter"); I[17].Name = "Ring1"
  I[17]:SetAttribute("SimPath", "Floor.A.Ring1")
  soft(I[17], "Brightness", 5)
  soft(I[17], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[17], "Enabled", true)
  soft(I[17], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[17], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[17], "FlipbookBlendFrames", false)
  soft(I[17], "Lifetime", NumberRange.new(0.78, 0.78))
  soft(I[17], "LightEmission", 0.2)
  soft(I[17], "LightInfluence", 0)
  soft(I[17], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[17], "Rate", 0)
  soft(I[17], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2, 0), NumberSequenceKeypoint.new(1, 7.8, 0)}))
  soft(I[17], "Speed", NumberRange.new(0.0074, 0.0074))
  I[17].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[17], "ZOffset", 0.25)
  I[17].Rate = 0
  I[17].Parent = I[15]
  I[18] = Instance.new("ParticleEmitter"); I[18].Name = "Race"
  I[18]:SetAttribute("SimPath", "Floor.Race")
  soft(I[18], "Brightness", 4)
  soft(I[18], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[18], "Drag", 3.689)
  soft(I[18], "Enabled", true)
  soft(I[18], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[18], "LightEmission", 0.6)
  soft(I[18], "LightInfluence", 0)
  soft(I[18], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[18], "Rate", 0)
  soft(I[18], "Rotation", NumberRange.new(90, 90))
  soft(I[18], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[18], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[18], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.28, 0.48), NumberSequenceKeypoint.new(0.5, 0.96, 0.32), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[18], "Speed", NumberRange.new(17.7069, 38.9552))
  soft(I[18], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[18].Texture = tex(assets, "sim:spark_needle")
  I[18].Rate = 0
  I[18].Parent = I[14]
  I[19] = Instance.new("Part"); I[19].Name = "FloorDust"
  I[19]:SetAttribute("SimPath", "FloorDust")
  soft(I[19], "CFrame", CFrame.new(1, 2.3, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[19], "Size", Vector3.new(3.2, 0.5, 3.2))
  soft(I[19], "Transparency", 1)
  I[19].Anchored = true; I[19].CanCollide = false; I[19].CanQuery = false; I[19].CanTouch = false; I[19].CastShadow = false
  I[19].Parent = folder
  I[20] = Instance.new("ParticleEmitter"); I[20].Name = "Puffs"
  I[20]:SetAttribute("SimPath", "FloorDust.Puffs")
  soft(I[20], "Brightness", 4)
  soft(I[20], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[20], "Drag", 2.213)
  soft(I[20], "Enabled", true)
  soft(I[20], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[20], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[20], "FlipbookBlendFrames", false)
  soft(I[20], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[20], "LightInfluence", 0.2)
  soft(I[20], "Rate", 0)
  soft(I[20], "Rotation", NumberRange.new(0, 360))
  soft(I[20], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[20], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[20], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.56, 0.16), NumberSequenceKeypoint.new(1, 1.52, 0.32)}))
  soft(I[20], "Speed", NumberRange.new(8.2632, 16.5265))
  I[20].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[20], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[20].Rate = 0
  I[20].Parent = I[19]
  I[21] = meshPart(assets, "sim:dome"); I[21].Name = "FloorDome"
  I[21]:SetAttribute("SimPath", "FloorDome")
  soft(I[21], "CFrame", CFrame.new(1, 0.1, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[21], "Size", Vector3.new(2, 1, 2))
  soft(I[21], "Color", Color3.new(1, 1, 1))
  soft(I[21], "Material", Enum.Material.SmoothPlastic)
  soft(I[21], "Transparency", 1)
  pcall(function() I[21].DoubleSided = true end)
  I[21].Anchored = true; I[21].CanCollide = false; I[21].CanQuery = false; I[21].CanTouch = false; I[21].CastShadow = false
  I[21].Parent = folder
  I[22] = Instance.new("SurfaceAppearance"); I[22].Name = "Look"
  I[22]:SetAttribute("SimPath", "FloorDome.Look")
  soft(I[22], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[22], "Color", Color3.new(1, 0.62, 0.12))
  I[22].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[22], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[22], "EmissiveStrength", 2.5)
  soft(I[22], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[22].Parent = I[21]
  I[23] = meshPart(assets, "sim:dome"); I[23].Name = "FloorShell"
  I[23]:SetAttribute("SimPath", "FloorShell")
  soft(I[23], "CFrame", CFrame.new(1, 0.1, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[23], "Size", Vector3.new(2, 1, 2))
  soft(I[23], "Color", Color3.new(0.75, 0.2, 0.01))
  soft(I[23], "Material", Enum.Material.Neon)
  soft(I[23], "Transparency", 1)
  pcall(function() I[23].DoubleSided = true end)
  I[23].Anchored = true; I[23].CanCollide = false; I[23].CanQuery = false; I[23].CanTouch = false; I[23].CastShadow = false
  I[23].Parent = folder
  I[24] = meshPart(assets, "sim:plane"); I[24].Name = "ScarCrack0"
  I[24]:SetAttribute("SimPath", "ScarCrack0")
  soft(I[24], "CFrame", CFrame.new(1, 0.24, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[24], "Size", Vector3.new(3.25, 0.05, 3.25))
  soft(I[24], "Color", Color3.new(1, 1, 1))
  soft(I[24], "Material", Enum.Material.SmoothPlastic)
  soft(I[24], "Transparency", 1)
  pcall(function() I[24].DoubleSided = true end)
  I[24].Anchored = true; I[24].CanCollide = false; I[24].CanQuery = false; I[24].CanTouch = false; I[24].CastShadow = false
  I[24].Parent = folder
  I[25] = Instance.new("SurfaceAppearance"); I[25].Name = "Look"
  I[25]:SetAttribute("SimPath", "ScarCrack0.Look")
  soft(I[25], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[25], "Color", Color3.new(1, 0.33, 0.03))
  I[25].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[25], tex(assets, "sim:crack_glow__em"))
  soft(I[25], "EmissiveStrength", 3.5)
  soft(I[25], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[25].Parent = I[24]
  I[26] = meshPart(assets, "sim:plane"); I[26].Name = "ScarCrack1"
  I[26]:SetAttribute("SimPath", "ScarCrack1")
  soft(I[26], "CFrame", CFrame.new(1, 0.26, -3.3, 0.225, 0, 0.9744, 0, 1, 0, -0.9744, 0, 0.225))
  soft(I[26], "Size", Vector3.new(2.34, 0.05, 2.34))
  soft(I[26], "Color", Color3.new(1, 1, 1))
  soft(I[26], "Material", Enum.Material.SmoothPlastic)
  soft(I[26], "Transparency", 1)
  pcall(function() I[26].DoubleSided = true end)
  I[26].Anchored = true; I[26].CanCollide = false; I[26].CanQuery = false; I[26].CanTouch = false; I[26].CastShadow = false
  I[26].Parent = folder
  I[27] = Instance.new("SurfaceAppearance"); I[27].Name = "Look"
  I[27]:SetAttribute("SimPath", "ScarCrack1.Look")
  soft(I[27], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[27], "Color", Color3.new(1, 0.33, 0.03))
  I[27].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[27], tex(assets, "sim:crack_glow__em"))
  soft(I[27], "EmissiveStrength", 3.5)
  soft(I[27], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[27].Parent = I[26]
  I[28] = meshPart(assets, "sim:plane"); I[28].Name = "ScarCrack2"
  I[28]:SetAttribute("SimPath", "ScarCrack2")
  soft(I[28], "CFrame", CFrame.new(1, 0.28, -3.3, -0.8988, 0, 0.4384, 0, 1, 0, -0.4384, 0, -0.8988))
  soft(I[28], "Size", Vector3.new(1.625, 0.05, 1.625))
  soft(I[28], "Color", Color3.new(1, 1, 1))
  soft(I[28], "Material", Enum.Material.SmoothPlastic)
  soft(I[28], "Transparency", 1)
  pcall(function() I[28].DoubleSided = true end)
  I[28].Anchored = true; I[28].CanCollide = false; I[28].CanQuery = false; I[28].CanTouch = false; I[28].CastShadow = false
  I[28].Parent = folder
  I[29] = Instance.new("SurfaceAppearance"); I[29].Name = "Look"
  I[29]:SetAttribute("SimPath", "ScarCrack2.Look")
  soft(I[29], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[29], "Color", Color3.new(1, 0.62, 0.12))
  I[29].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[29], tex(assets, "sim:crack_glow__em"))
  soft(I[29], "EmissiveStrength", 4)
  soft(I[29], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[29].Parent = I[28]
  I[30] = meshPart(assets, "sim:plane"); I[30].Name = "ScarCrack3"
  I[30]:SetAttribute("SimPath", "ScarCrack3")
  soft(I[30], "CFrame", CFrame.new(1, 0.31, -3.3, -0.6293, 0, -0.7771, 0, 1, 0, 0.7771, 0, -0.6293))
  soft(I[30], "Size", Vector3.new(3.0875, 0.05, 3.0875))
  soft(I[30], "Color", Color3.new(1, 1, 1))
  soft(I[30], "Material", Enum.Material.SmoothPlastic)
  soft(I[30], "Transparency", 1)
  pcall(function() I[30].DoubleSided = true end)
  I[30].Anchored = true; I[30].CanCollide = false; I[30].CanQuery = false; I[30].CanTouch = false; I[30].CastShadow = false
  I[30].Parent = folder
  I[31] = Instance.new("SurfaceAppearance"); I[31].Name = "Look"
  I[31]:SetAttribute("SimPath", "ScarCrack3.Look")
  soft(I[31], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[31], "Color", Color3.new(1, 0.33, 0.03))
  I[31].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[31], tex(assets, "sim:glow_falloff__em"))
  soft(I[31], "EmissiveStrength", 1.6)
  soft(I[31], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[31].Parent = I[30]
  I[32] = meshPart(assets, "sim:rock_4"); I[32].Name = "ScarChip0"
  I[32]:SetAttribute("SimPath", "ScarChip0")
  soft(I[32], "CFrame", CFrame.new(0.5238, 1.0376, -3.714, -0.8149, 0, 0.5797, 0.2353, 0.9139, 0.3307, -0.5298, 0.4059, -0.7447))
  soft(I[32], "Size", Vector3.new(0.4006, 0.3457, 0.3298))
  soft(I[32], "Color", Color3.new(1, 1, 1))
  soft(I[32], "Material", Enum.Material.SmoothPlastic)
  soft(I[32], "Transparency", 1)
  pcall(function() I[32].DoubleSided = true end)
  I[32].Anchored = true; I[32].CanCollide = false; I[32].CanQuery = false; I[32].CanTouch = false; I[32].CastShadow = false
  I[32].Parent = folder
  I[33] = Instance.new("SurfaceAppearance"); I[33].Name = "Look"
  I[33]:SetAttribute("SimPath", "ScarChip0.Look")
  soft(I[33], "Color", Color3.new(0.5397, 0.462, 0.4165))
  I[33].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[33], tex(assets, "sim:stone_cel__em"))
  soft(I[33], "EmissiveStrength", 0.25)
  soft(I[33], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[33].Parent = I[32]
  I[34] = Instance.new("ParticleEmitter"); I[34].Name = "Tail"
  I[34]:SetAttribute("SimPath", "ScarChip0.Tail")
  soft(I[34], "Brightness", 8)
  soft(I[34], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[34], "Enabled", true)
  soft(I[34], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[34], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[34], "FlipbookBlendFrames", false)
  soft(I[34], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[34], "LightEmission", 0.3)
  soft(I[34], "LightInfluence", 0)
  soft(I[34], "Rate", 0)
  soft(I[34], "Rotation", NumberRange.new(0, 360))
  soft(I[34], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3521, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[34], "Speed", NumberRange.new(0, 0))
  I[34].Texture = tex(assets, "sim:fire_cel_4x4")
  I[34].Rate = 0
  I[34].Parent = I[32]
  I[35] = meshPart(assets, "sim:rock_0"); I[35].Name = "ScarChip1"
  I[35]:SetAttribute("SimPath", "ScarChip1")
  soft(I[35], "CFrame", CFrame.new(1.3605, 0.9161, -3.5282, -0.1135, 0, -0.9935, 0.7112, -0.6983, -0.0813, -0.6938, -0.7158, 0.0793))
  soft(I[35], "Size", Vector3.new(0.8142, 0.6441, 0.7637))
  soft(I[35], "Color", Color3.new(1, 1, 1))
  soft(I[35], "Material", Enum.Material.SmoothPlastic)
  soft(I[35], "Transparency", 1)
  pcall(function() I[35].DoubleSided = true end)
  I[35].Anchored = true; I[35].CanCollide = false; I[35].CanQuery = false; I[35].CanTouch = false; I[35].CastShadow = false
  I[35].Parent = folder
  I[36] = Instance.new("SurfaceAppearance"); I[36].Name = "Look"
  I[36]:SetAttribute("SimPath", "ScarChip1.Look")
  soft(I[36], "Color", Color3.new(0.5318, 0.4708, 0.3487))
  I[36].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[36], tex(assets, "sim:stone_cel__em"))
  soft(I[36], "EmissiveStrength", 0.25)
  soft(I[36], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[36].Parent = I[35]
  I[37] = meshPart(assets, "sim:rock_1"); I[37].Name = "ScarChip2"
  I[37]:SetAttribute("SimPath", "ScarChip2")
  soft(I[37], "CFrame", CFrame.new(0.7603, 1.3453, -3.2132, 0.5778, 0, -0.8162, 0.55, 0.7389, 0.3894, 0.603, -0.6739, 0.4269))
  soft(I[37], "Size", Vector3.new(0.7609, 0.3688, 0.4661))
  soft(I[37], "Color", Color3.new(1, 1, 1))
  soft(I[37], "Material", Enum.Material.SmoothPlastic)
  soft(I[37], "Transparency", 1)
  pcall(function() I[37].DoubleSided = true end)
  I[37].Anchored = true; I[37].CanCollide = false; I[37].CanQuery = false; I[37].CanTouch = false; I[37].CastShadow = false
  I[37].Parent = folder
  I[38] = Instance.new("SurfaceAppearance"); I[38].Name = "Look"
  I[38]:SetAttribute("SimPath", "ScarChip2.Look")
  soft(I[38], "Color", Color3.new(0.4885, 0.4195, 0.3999))
  I[38].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[38], tex(assets, "sim:stone_cel__em"))
  soft(I[38], "EmissiveStrength", 0.25)
  soft(I[38], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[38].Parent = I[37]
  I[39] = Instance.new("ParticleEmitter"); I[39].Name = "Tail"
  I[39]:SetAttribute("SimPath", "ScarChip2.Tail")
  soft(I[39], "Brightness", 8)
  soft(I[39], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[39], "Enabled", true)
  soft(I[39], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[39], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[39], "FlipbookBlendFrames", false)
  soft(I[39], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[39], "LightEmission", 0.3)
  soft(I[39], "LightInfluence", 0)
  soft(I[39], "Rate", 0)
  soft(I[39], "Rotation", NumberRange.new(0, 360))
  soft(I[39], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3521, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[39], "Speed", NumberRange.new(0, 0))
  I[39].Texture = tex(assets, "sim:fire_cel_4x4")
  I[39].Rate = 0
  I[39].Parent = I[37]
  I[40] = meshPart(assets, "sim:rock_2"); I[40].Name = "ScarChip3"
  I[40]:SetAttribute("SimPath", "ScarChip3")
  soft(I[40], "CFrame", CFrame.new(0.9655, 1.0057, -2.7033, -0.8536, 0, 0.5209, 0.4908, 0.3353, 0.8042, -0.1747, 0.9421, -0.2863))
  soft(I[40], "Size", Vector3.new(0.495, 0.6358, 0.6995))
  soft(I[40], "Color", Color3.new(1, 1, 1))
  soft(I[40], "Material", Enum.Material.SmoothPlastic)
  soft(I[40], "Transparency", 1)
  pcall(function() I[40].DoubleSided = true end)
  I[40].Anchored = true; I[40].CanCollide = false; I[40].CanQuery = false; I[40].CanTouch = false; I[40].CastShadow = false
  I[40].Parent = folder
  I[41] = Instance.new("SurfaceAppearance"); I[41].Name = "Look"
  I[41]:SetAttribute("SimPath", "ScarChip3.Look")
  soft(I[41], "Color", Color3.new(0.4503, 0.4436, 0.3676))
  I[41].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[41], tex(assets, "sim:stone_cel__em"))
  soft(I[41], "EmissiveStrength", 0.25)
  soft(I[41], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[41].Parent = I[40]
  I[42] = meshPart(assets, "sim:rock_3"); I[42].Name = "ScarChip4"
  I[42]:SetAttribute("SimPath", "ScarChip4")
  soft(I[42], "CFrame", CFrame.new(1.1385, 0.9425, -3.5027, -0.967, 0, 0.2547, 0.2287, 0.4397, 0.8685, -0.112, 0.8981, -0.4252))
  soft(I[42], "Size", Vector3.new(1.0181, 0.3457, 0.9286))
  soft(I[42], "Color", Color3.new(1, 1, 1))
  soft(I[42], "Material", Enum.Material.SmoothPlastic)
  soft(I[42], "Transparency", 1)
  pcall(function() I[42].DoubleSided = true end)
  I[42].Anchored = true; I[42].CanCollide = false; I[42].CanQuery = false; I[42].CanTouch = false; I[42].CastShadow = false
  I[42].Parent = folder
  I[43] = Instance.new("SurfaceAppearance"); I[43].Name = "Look"
  I[43]:SetAttribute("SimPath", "ScarChip4.Look")
  soft(I[43], "Color", Color3.new(0.4304, 0.4507, 0.4296))
  I[43].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[43], tex(assets, "sim:stone_cel__em"))
  soft(I[43], "EmissiveStrength", 0.25)
  soft(I[43], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[43].Parent = I[42]
  I[44] = Instance.new("ParticleEmitter"); I[44].Name = "Tail"
  I[44]:SetAttribute("SimPath", "ScarChip4.Tail")
  soft(I[44], "Brightness", 8)
  soft(I[44], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[44], "Enabled", true)
  soft(I[44], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[44], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[44], "FlipbookBlendFrames", false)
  soft(I[44], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[44], "LightEmission", 0.3)
  soft(I[44], "LightInfluence", 0)
  soft(I[44], "Rate", 0)
  soft(I[44], "Rotation", NumberRange.new(0, 360))
  soft(I[44], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3521, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[44], "Speed", NumberRange.new(0, 0))
  I[44].Texture = tex(assets, "sim:fire_cel_4x4")
  I[44].Rate = 0
  I[44].Parent = I[42]
  I[45] = meshPart(assets, "sim:rock_4"); I[45].Name = "ScarChip5"
  I[45]:SetAttribute("SimPath", "ScarChip5")
  soft(I[45], "CFrame", CFrame.new(1.1446, 1.2908, -3.5479, -0.939, 0, 0.3438, 0.3208, 0.3598, 0.8761, -0.1237, 0.933, -0.3379))
  soft(I[45], "Size", Vector3.new(0.7464, 0.6442, 0.6145))
  soft(I[45], "Color", Color3.new(1, 1, 1))
  soft(I[45], "Material", Enum.Material.SmoothPlastic)
  soft(I[45], "Transparency", 1)
  pcall(function() I[45].DoubleSided = true end)
  I[45].Anchored = true; I[45].CanCollide = false; I[45].CanQuery = false; I[45].CanTouch = false; I[45].CastShadow = false
  I[45].Parent = folder
  I[46] = Instance.new("SurfaceAppearance"); I[46].Name = "Look"
  I[46]:SetAttribute("SimPath", "ScarChip5.Look")
  soft(I[46], "Color", Color3.new(0.4421, 0.416, 0.4362))
  I[46].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[46], tex(assets, "sim:stone_cel__em"))
  soft(I[46], "EmissiveStrength", 0.25)
  soft(I[46], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[46].Parent = I[45]
  I[47] = Instance.new("Part"); I[47].Name = "ScarEmbers"
  I[47]:SetAttribute("SimPath", "ScarEmbers")
  soft(I[47], "CFrame", CFrame.new(1, 0.5, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[47], "Size", Vector3.new(5.2, 0.4, 5.2))
  soft(I[47], "Transparency", 1)
  I[47].Anchored = true; I[47].CanCollide = false; I[47].CanQuery = false; I[47].CanTouch = false; I[47].CastShadow = false
  I[47].Parent = folder
  I[48] = Instance.new("ParticleEmitter"); I[48].Name = "Up"
  I[48]:SetAttribute("SimPath", "ScarEmbers.Up")
  soft(I[48], "Acceleration", Vector3.new(0, 2.091, 0))
  soft(I[48], "Brightness", 8)
  soft(I[48], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[48], "Drag", 0.738)
  soft(I[48], "Enabled", true)
  soft(I[48], "Lifetime", NumberRange.new(0.9, 1.95))
  soft(I[48], "LightEmission", 1)
  soft(I[48], "LightInfluence", 0)
  soft(I[48], "Rate", 0)
  soft(I[48], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[48], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.225, 0.09), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[48], "Speed", NumberRange.new(2.2134, 6.6401))
  I[48].Texture = tex(assets, "sim:glow_soft")
  I[48].Rate = 0
  I[48].Parent = I[47]
  I[49] = meshPart(assets, "sim:plane"); I[49].Name = "Dial0"
  I[49]:SetAttribute("SimPath", "Dial0")
  soft(I[49], "CFrame", CFrame.new(0, 0.34, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[49], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[49], "Color", Color3.new(1, 1, 1))
  soft(I[49], "Material", Enum.Material.SmoothPlastic)
  soft(I[49], "Transparency", 1)
  pcall(function() I[49].DoubleSided = true end)
  I[49].Anchored = true; I[49].CanCollide = false; I[49].CanQuery = false; I[49].CanTouch = false; I[49].CastShadow = false
  I[49].Parent = folder
  I[50] = Instance.new("SurfaceAppearance"); I[50].Name = "Look"
  I[50]:SetAttribute("SimPath", "Dial0.Look")
  soft(I[50], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[50], "Color", Color3.new(1, 0.62, 0.12))
  I[50].ColorMap = tex(assets, "sim:of_clock_ring")
  emissiveMask(I[50], tex(assets, "sim:of_clock_ring__em"))
  soft(I[50], "EmissiveStrength", 2.6)
  soft(I[50], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[50].Parent = I[49]
  I[51] = meshPart(assets, "sim:plane"); I[51].Name = "Dial1"
  I[51]:SetAttribute("SimPath", "Dial1")
  soft(I[51], "CFrame", CFrame.new(0, 0.37, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[51], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[51], "Color", Color3.new(1, 1, 1))
  soft(I[51], "Material", Enum.Material.SmoothPlastic)
  soft(I[51], "Transparency", 1)
  pcall(function() I[51].DoubleSided = true end)
  I[51].Anchored = true; I[51].CanCollide = false; I[51].CanQuery = false; I[51].CanTouch = false; I[51].CastShadow = false
  I[51].Parent = folder
  I[52] = Instance.new("SurfaceAppearance"); I[52].Name = "Look"
  I[52]:SetAttribute("SimPath", "Dial1.Look")
  soft(I[52], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[52], "Color", Color3.new(0.12, 0.8, 0.72))
  I[52].ColorMap = tex(assets, "sim:of_clock_gear")
  emissiveMask(I[52], tex(assets, "sim:of_clock_gear__em"))
  soft(I[52], "EmissiveStrength", 2.6)
  soft(I[52], "EmissiveTint", Color3.new(0.12, 0.8, 0.72))
  I[52].Parent = I[51]
  I[53] = meshPart(assets, "sim:plane"); I[53].Name = "Dial2"
  I[53]:SetAttribute("SimPath", "Dial2")
  soft(I[53], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[53], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[53], "Color", Color3.new(1, 1, 1))
  soft(I[53], "Material", Enum.Material.SmoothPlastic)
  soft(I[53], "Transparency", 1)
  pcall(function() I[53].DoubleSided = true end)
  I[53].Anchored = true; I[53].CanCollide = false; I[53].CanQuery = false; I[53].CanTouch = false; I[53].CastShadow = false
  I[53].Parent = folder
  I[54] = Instance.new("SurfaceAppearance"); I[54].Name = "Look"
  I[54]:SetAttribute("SimPath", "Dial2.Look")
  soft(I[54], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[54], "Color", Color3.new(1, 0.62, 0.12))
  I[54].ColorMap = tex(assets, "sim:of_clock_gear")
  emissiveMask(I[54], tex(assets, "sim:of_clock_gear__em"))
  soft(I[54], "EmissiveStrength", 2.6)
  soft(I[54], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[54].Parent = I[53]
  I[55] = meshPart(assets, "sim:of_plate"); I[55].Name = "Plate0"
  I[55]:SetAttribute("SimPath", "Plate0")
  soft(I[55], "CFrame", CFrame.new(0, -3.4, -6.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[55], "Size", Vector3.new(3.2783, 4.65, 0.8004))
  soft(I[55], "Color", Color3.new(0.5, 0.56, 0.66))
  soft(I[55], "Material", Enum.Material.SmoothPlastic)
  soft(I[55], "Transparency", 1)
  pcall(function() I[55].DoubleSided = true end)
  I[55].Anchored = true; I[55].CanCollide = false; I[55].CanQuery = false; I[55].CanTouch = false; I[55].CastShadow = false
  I[55].Parent = folder
  I[56] = meshPart(assets, "sim:of_plate"); I[56].Name = "Plate0Glow"
  I[56]:SetAttribute("SimPath", "Plate0Glow")
  soft(I[56], "CFrame", CFrame.new(0, -3.4, -6.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[56], "Size", Vector3.new(3.3766, 4.7895, 0.8244))
  soft(I[56], "Color", Color3.new(0.12, 0.8, 0.72))
  soft(I[56], "Material", Enum.Material.Neon)
  soft(I[56], "Transparency", 1)
  pcall(function() I[56].DoubleSided = true end)
  I[56].Anchored = true; I[56].CanCollide = false; I[56].CanQuery = false; I[56].CanTouch = false; I[56].CastShadow = false
  I[56].Parent = folder
  I[57] = meshPart(assets, "sim:of_plate_rim"); I[57].Name = "Frame0"
  I[57]:SetAttribute("SimPath", "Frame0")
  soft(I[57], "CFrame", CFrame.new(0, -3.4, -6.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[57], "Size", Vector3.new(3.6146, 4.836, 0.9382))
  soft(I[57], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[57], "Material", Enum.Material.SmoothPlastic)
  soft(I[57], "Transparency", 1)
  pcall(function() I[57].DoubleSided = true end)
  I[57].Anchored = true; I[57].CanCollide = false; I[57].CanQuery = false; I[57].CanTouch = false; I[57].CastShadow = false
  I[57].Parent = folder
  I[58] = meshPart(assets, "sim:of_plate_rim"); I[58].Name = "Frame0Glow"
  I[58]:SetAttribute("SimPath", "Frame0Glow")
  soft(I[58], "CFrame", CFrame.new(0, -3.4, -6.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[58], "Size", Vector3.new(3.723, 4.9811, 0.9664))
  soft(I[58], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[58], "Material", Enum.Material.Neon)
  soft(I[58], "Transparency", 1)
  pcall(function() I[58].DoubleSided = true end)
  I[58].Anchored = true; I[58].CanCollide = false; I[58].CanQuery = false; I[58].CanTouch = false; I[58].CastShadow = false
  I[58].Parent = folder
  I[59] = Instance.new("Part"); I[59].Name = "Rise0"
  I[59]:SetAttribute("SimPath", "Rise0")
  soft(I[59], "CFrame", CFrame.new(0, 0.45, -6.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[59], "Size", Vector3.new(0.96, 0.1, 0.96))
  soft(I[59], "Transparency", 1)
  I[59].Anchored = true; I[59].CanCollide = false; I[59].CanQuery = false; I[59].CanTouch = false; I[59].CastShadow = false
  I[59].Parent = folder
  I[60] = Instance.new("Attachment"); I[60].Name = "A"
  I[60]:SetAttribute("SimPath", "Rise0.A")
  soft(I[60], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[60].Parent = I[59]
  I[61] = Instance.new("ParticleEmitter"); I[61].Name = "Ring0"
  I[61]:SetAttribute("SimPath", "Rise0.A.Ring0")
  soft(I[61], "Brightness", 5)
  soft(I[61], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[61], "Enabled", true)
  soft(I[61], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[61], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[61], "FlipbookBlendFrames", false)
  soft(I[61], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[61], "LightEmission", 0.2)
  soft(I[61], "LightInfluence", 0)
  soft(I[61], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[61], "Rate", 0)
  soft(I[61], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0), NumberSequenceKeypoint.new(1, 4, 0)}))
  soft(I[61], "Speed", NumberRange.new(0.0074, 0.0074))
  I[61].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[61], "ZOffset", 0.3)
  I[61].Rate = 0
  I[61].Parent = I[60]
  I[62] = Instance.new("ParticleEmitter"); I[62].Name = "Race"
  I[62]:SetAttribute("SimPath", "Rise0.Race")
  soft(I[62], "Brightness", 4)
  soft(I[62], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[62], "Drag", 3.689)
  soft(I[62], "Enabled", true)
  soft(I[62], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[62], "LightEmission", 0.6)
  soft(I[62], "LightInfluence", 0)
  soft(I[62], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[62], "Rate", 0)
  soft(I[62], "Rotation", NumberRange.new(90, 90))
  soft(I[62], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[62], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[62], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.512, 0.192), NumberSequenceKeypoint.new(0.5, 0.384, 0.128), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[62], "Speed", NumberRange.new(7.0828, 15.5821))
  soft(I[62], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[62].Texture = tex(assets, "sim:spark_needle")
  I[62].Rate = 0
  I[62].Parent = I[59]
  I[63] = Instance.new("Part"); I[63].Name = "Rise0Dust"
  I[63]:SetAttribute("SimPath", "Rise0Dust")
  soft(I[63], "CFrame", CFrame.new(0, 1.82, -6.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[63], "Size", Vector3.new(1.28, 0.5, 1.28))
  soft(I[63], "Transparency", 1)
  I[63].Anchored = true; I[63].CanCollide = false; I[63].CanQuery = false; I[63].CanTouch = false; I[63].CastShadow = false
  I[63].Parent = folder
  I[64] = Instance.new("ParticleEmitter"); I[64].Name = "Puffs"
  I[64]:SetAttribute("SimPath", "Rise0Dust.Puffs")
  soft(I[64], "Brightness", 4)
  soft(I[64], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[64], "Drag", 2.213)
  soft(I[64], "Enabled", true)
  soft(I[64], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[64], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[64], "FlipbookBlendFrames", false)
  soft(I[64], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[64], "LightInfluence", 0.2)
  soft(I[64], "Rate", 0)
  soft(I[64], "Rotation", NumberRange.new(0, 360))
  soft(I[64], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[64], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[64], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.224, 0.064), NumberSequenceKeypoint.new(1, 0.608, 0.128)}))
  soft(I[64], "Speed", NumberRange.new(3.3053, 6.6106))
  I[64].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[64], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[64].Rate = 0
  I[64].Parent = I[63]
  I[65] = meshPart(assets, "sim:rock_2"); I[65].Name = "Clod0x0"
  I[65]:SetAttribute("SimPath", "Clod0x0")
  soft(I[65], "CFrame", CFrame.new(0.5374, 0.6339, -6.6982, -0.088, 0, -0.9961, 0.8558, 0.5117, -0.0756, 0.5097, -0.8591, -0.0451))
  soft(I[65], "Size", Vector3.new(0.7994, 1.0269, 1.1297))
  soft(I[65], "Color", Color3.new(1, 1, 1))
  soft(I[65], "Material", Enum.Material.SmoothPlastic)
  soft(I[65], "Transparency", 1)
  pcall(function() I[65].DoubleSided = true end)
  I[65].Anchored = true; I[65].CanCollide = false; I[65].CanQuery = false; I[65].CanTouch = false; I[65].CastShadow = false
  I[65].Parent = folder
  I[66] = Instance.new("SurfaceAppearance"); I[66].Name = "Look"
  I[66]:SetAttribute("SimPath", "Clod0x0.Look")
  soft(I[66], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[66], "Color", Color3.new(0.5087, 0.4079, 0.4006))
  I[66].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[66], tex(assets, "sim:stone_cel__em"))
  soft(I[66], "EmissiveStrength", 0)
  I[66].Parent = I[65]
  I[67] = meshPart(assets, "sim:rock_3"); I[67].Name = "Clod0x1"
  I[67]:SetAttribute("SimPath", "Clod0x1")
  soft(I[67], "CFrame", CFrame.new(-0.0662, 0.7609, -6.7569, -0.9758, 0, 0.2188, 0.0375, 0.9852, 0.1674, -0.2155, 0.1716, -0.9613))
  soft(I[67], "Size", Vector3.new(1.0762, 0.3655, 0.9816))
  soft(I[67], "Color", Color3.new(1, 1, 1))
  soft(I[67], "Material", Enum.Material.SmoothPlastic)
  soft(I[67], "Transparency", 1)
  pcall(function() I[67].DoubleSided = true end)
  I[67].Anchored = true; I[67].CanCollide = false; I[67].CanQuery = false; I[67].CanTouch = false; I[67].CastShadow = false
  I[67].Parent = folder
  I[68] = Instance.new("SurfaceAppearance"); I[68].Name = "Look"
  I[68]:SetAttribute("SimPath", "Clod0x1.Look")
  soft(I[68], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[68], "Color", Color3.new(0.4648, 0.4158, 0.4292))
  I[68].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[68], tex(assets, "sim:stone_cel__em"))
  soft(I[68], "EmissiveStrength", 0)
  I[68].Parent = I[67]
  I[69] = meshPart(assets, "sim:rock_4"); I[69].Name = "Clod0x2"
  I[69]:SetAttribute("SimPath", "Clod0x2")
  soft(I[69], "CFrame", CFrame.new(-0.3818, 1.1361, -5.8439, 0.8327, 0, -0.5538, 0.5511, -0.0979, 0.8287, -0.0542, -0.9952, -0.0815))
  soft(I[69], "Size", Vector3.new(0.7557, 0.6522, 0.6222))
  soft(I[69], "Color", Color3.new(1, 1, 1))
  soft(I[69], "Material", Enum.Material.SmoothPlastic)
  soft(I[69], "Transparency", 1)
  pcall(function() I[69].DoubleSided = true end)
  I[69].Anchored = true; I[69].CanCollide = false; I[69].CanQuery = false; I[69].CanTouch = false; I[69].CastShadow = false
  I[69].Parent = folder
  I[70] = Instance.new("SurfaceAppearance"); I[70].Name = "Look"
  I[70]:SetAttribute("SimPath", "Clod0x2.Look")
  soft(I[70], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[70], "Color", Color3.new(0.5204, 0.4609, 0.3754))
  I[70].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[70], tex(assets, "sim:stone_cel__em"))
  soft(I[70], "EmissiveStrength", 0)
  I[70].Parent = I[69]
  I[71] = meshPart(assets, "sim:rock_0"); I[71].Name = "Clod0x3"
  I[71]:SetAttribute("SimPath", "Clod0x3")
  soft(I[71], "CFrame", CFrame.new(0.001, 1.0989, -6.3753, 0.8079, 0, -0.5893, 0.3956, 0.7411, 0.5424, 0.4367, -0.6714, 0.5988))
  soft(I[71], "Size", Vector3.new(1.0408, 0.8233, 0.9762))
  soft(I[71], "Color", Color3.new(1, 1, 1))
  soft(I[71], "Material", Enum.Material.SmoothPlastic)
  soft(I[71], "Transparency", 1)
  pcall(function() I[71].DoubleSided = true end)
  I[71].Anchored = true; I[71].CanCollide = false; I[71].CanQuery = false; I[71].CanTouch = false; I[71].CastShadow = false
  I[71].Parent = folder
  I[72] = Instance.new("SurfaceAppearance"); I[72].Name = "Look"
  I[72]:SetAttribute("SimPath", "Clod0x3.Look")
  soft(I[72], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[72], "Color", Color3.new(0.4826, 0.4364, 0.432))
  I[72].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[72], tex(assets, "sim:stone_cel__em"))
  soft(I[72], "EmissiveStrength", 0)
  I[72].Parent = I[71]
  I[73] = meshPart(assets, "sim:rock_1"); I[73].Name = "Clod0x4"
  I[73]:SetAttribute("SimPath", "Clod0x4")
  soft(I[73], "CFrame", CFrame.new(-0.2285, 1.1744, -5.9526, -0.9938, 0, -0.1113, 0.003, -0.9996, -0.0265, -0.1112, -0.0267, 0.9934))
  soft(I[73], "Size", Vector3.new(1.1871, 0.5753, 0.7271))
  soft(I[73], "Color", Color3.new(1, 1, 1))
  soft(I[73], "Material", Enum.Material.SmoothPlastic)
  soft(I[73], "Transparency", 1)
  pcall(function() I[73].DoubleSided = true end)
  I[73].Anchored = true; I[73].CanCollide = false; I[73].CanQuery = false; I[73].CanTouch = false; I[73].CastShadow = false
  I[73].Parent = folder
  I[74] = Instance.new("SurfaceAppearance"); I[74].Name = "Look"
  I[74]:SetAttribute("SimPath", "Clod0x4.Look")
  soft(I[74], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[74], "Color", Color3.new(0.5064, 0.4387, 0.3712))
  I[74].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[74], tex(assets, "sim:stone_cel__em"))
  soft(I[74], "EmissiveStrength", 0)
  I[74].Parent = I[73]
  I[75] = Instance.new("Part"); I[75].Name = "Clang0"
  I[75]:SetAttribute("SimPath", "Clang0")
  soft(I[75], "CFrame", CFrame.new(0, 3.2, -3.4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[75], "Size", Vector3.new(0.8, 0.8, 0.8))
  soft(I[75], "Transparency", 1)
  soft(I[75], "Shape", Enum.PartType.Ball)
  I[75].Anchored = true; I[75].CanCollide = false; I[75].CanQuery = false; I[75].CanTouch = false; I[75].CastShadow = false
  I[75].Parent = folder
  I[76] = Instance.new("Attachment"); I[76].Name = "A"
  I[76]:SetAttribute("SimPath", "Clang0.A")
  soft(I[76], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[76].Parent = I[75]
  I[77] = Instance.new("ParticleEmitter"); I[77].Name = "Flash"
  I[77]:SetAttribute("SimPath", "Clang0.A.Flash")
  soft(I[77], "Brightness", 4)
  soft(I[77], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[77], "Enabled", true)
  soft(I[77], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[77], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[77], "FlipbookStartRandom", true)
  soft(I[77], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[77], "LightEmission", 1)
  soft(I[77], "LightInfluence", 0)
  soft(I[77], "Rate", 0)
  soft(I[77], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.25, 0), NumberSequenceKeypoint.new(1, 2.25, 0)}))
  soft(I[77], "Speed", NumberRange.new(0, 0))
  I[77].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[77], "ZOffset", 6)
  I[77].Rate = 0
  I[77].Parent = I[76]
  I[78] = Instance.new("ParticleEmitter"); I[78].Name = "Burst"
  I[78]:SetAttribute("SimPath", "Clang0.A.Burst")
  soft(I[78], "Brightness", 8)
  soft(I[78], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[78], "Enabled", true)
  soft(I[78], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[78], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[78], "FlipbookBlendFrames", false)
  soft(I[78], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[78], "LightInfluence", 0)
  soft(I[78], "Rate", 0)
  soft(I[78], "Rotation", NumberRange.new(0, 360))
  soft(I[78], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 3.75, 0)}))
  soft(I[78], "Speed", NumberRange.new(0, 0))
  I[78].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[78], "ZOffset", 3)
  I[78].Rate = 0
  I[78].Parent = I[76]
  I[79] = Instance.new("ParticleEmitter"); I[79].Name = "Dark"
  I[79]:SetAttribute("SimPath", "Clang0.A.Dark")
  soft(I[79], "Brightness", 3)
  soft(I[79], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[79], "Enabled", true)
  soft(I[79], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[79], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[79], "FlipbookBlendFrames", false)
  soft(I[79], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[79], "LightInfluence", 0)
  soft(I[79], "Rate", 0)
  soft(I[79], "Rotation", NumberRange.new(0, 360))
  soft(I[79], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2, 0), NumberSequenceKeypoint.new(1, 4.25, 0)}))
  soft(I[79], "Speed", NumberRange.new(0, 0))
  I[79].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[79], "ZOffset", 0.5)
  I[79].Rate = 0
  I[79].Parent = I[76]
  I[80] = Instance.new("ParticleEmitter"); I[80].Name = "Bolt"
  I[80]:SetAttribute("SimPath", "Clang0.A.Bolt")
  soft(I[80], "Brightness", 6)
  soft(I[80], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[80], "Enabled", true)
  soft(I[80], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[80], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[80], "FlipbookStartRandom", true)
  soft(I[80], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[80], "LightEmission", 1)
  soft(I[80], "LightInfluence", 0)
  soft(I[80], "Rate", 0)
  soft(I[80], "Rotation", NumberRange.new(0, 360))
  soft(I[80], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.75, 0.5), NumberSequenceKeypoint.new(1, 3, 0.75)}))
  soft(I[80], "Speed", NumberRange.new(0, 0))
  I[80].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[80], "ZOffset", 4)
  I[80].Rate = 0
  I[80].Parent = I[76]
  I[81] = Instance.new("ParticleEmitter"); I[81].Name = "Needles"
  I[81]:SetAttribute("SimPath", "Clang0.Needles")
  soft(I[81], "Brightness", 4.5)
  soft(I[81], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[81], "Drag", 3.689)
  soft(I[81], "Enabled", true)
  soft(I[81], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[81], "LightEmission", 0.5)
  soft(I[81], "LightInfluence", 0)
  soft(I[81], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[81], "Rate", 0)
  soft(I[81], "Rotation", NumberRange.new(90, 90))
  soft(I[81], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[81], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.625, 0.225), NumberSequenceKeypoint.new(0.6, 0.425, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[81], "Speed", NumberRange.new(15.4935, 30.2493))
  soft(I[81], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[81].Texture = tex(assets, "sim:spark_needle")
  soft(I[81], "ZOffset", 2)
  I[81].Rate = 0
  I[81].Parent = I[75]
  I[82] = Instance.new("ParticleEmitter"); I[82].Name = "Fire"
  I[82]:SetAttribute("SimPath", "Clang0.Fire")
  soft(I[82], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[82], "Brightness", 7)
  soft(I[82], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[82], "Drag", 2.951)
  soft(I[82], "Enabled", true)
  soft(I[82], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[82], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[82], "FlipbookBlendFrames", false)
  soft(I[82], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[82], "LightInfluence", 0)
  soft(I[82], "Rate", 0)
  soft(I[82], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[82], "Rotation", NumberRange.new(0, 360))
  soft(I[82], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[82], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.3, 1.25, 0.35), NumberSequenceKeypoint.new(1, 0.3, 0)}))
  soft(I[82], "Speed", NumberRange.new(3.32, 8.8535))
  I[82].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[82], "ZOffset", 1.5)
  I[82].Rate = 0
  I[82].Parent = I[75]
  I[83] = Instance.new("ParticleEmitter"); I[83].Name = "Smoke"
  I[83]:SetAttribute("SimPath", "Clang0.Smoke")
  soft(I[83], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[83], "Brightness", 3)
  soft(I[83], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[83], "Drag", 2.213)
  soft(I[83], "Enabled", true)
  soft(I[83], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[83], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[83], "FlipbookBlendFrames", false)
  soft(I[83], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[83], "LightInfluence", 0.1)
  soft(I[83], "Rate", 0)
  soft(I[83], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[83], "Rotation", NumberRange.new(0, 360))
  soft(I[83], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[83], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(1, 1.625, 0.375)}))
  soft(I[83], "Speed", NumberRange.new(2.2134, 5.5334))
  I[83].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[83], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[83], "ZOffset", -1)
  I[83].Rate = 0
  I[83].Parent = I[75]
  I[84] = Instance.new("Part"); I[84].Name = "Clang0Sky"
  I[84]:SetAttribute("SimPath", "Clang0Sky")
  soft(I[84], "CFrame", CFrame.new(0, 3.2, -3.4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[84], "Size", Vector3.new(1, 1, 1))
  soft(I[84], "Transparency", 1)
  I[84].Anchored = true; I[84].CanCollide = false; I[84].CanQuery = false; I[84].CanTouch = false; I[84].CastShadow = false
  I[84].Parent = folder
  I[85] = Instance.new("Attachment"); I[85].Name = "A"
  I[85]:SetAttribute("SimPath", "Clang0Sky.A")
  soft(I[85], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[85].Parent = I[84]
  I[86] = Instance.new("ParticleEmitter"); I[86].Name = "Up"
  I[86]:SetAttribute("SimPath", "Clang0Sky.A.Up")
  soft(I[86], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[86], "Brightness", 4)
  soft(I[86], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[86], "Drag", 1.623)
  soft(I[86], "Enabled", true)
  soft(I[86], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[86], "LightEmission", 1)
  soft(I[86], "LightInfluence", 0)
  soft(I[86], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[86], "Rate", 0)
  soft(I[86], "Rotation", NumberRange.new(90, 90))
  soft(I[86], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0.4), NumberSequenceKeypoint.new(0.4, 0.375, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[86], "Speed", NumberRange.new(12.5424, 27.2982))
  soft(I[86], "SpreadAngle", Vector2.new(40, 40))
  soft(I[86], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[86].Texture = tex(assets, "sim:spark_needle")
  soft(I[86], "ZOffset", 1)
  I[86].Rate = 0
  I[86].Parent = I[85]
  I[87] = Instance.new("ParticleEmitter"); I[87].Name = "Drops"
  I[87]:SetAttribute("SimPath", "Clang0Sky.A.Drops")
  soft(I[87], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[87], "Brightness", 9)
  soft(I[87], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[87], "Drag", 0.738)
  soft(I[87], "Enabled", true)
  soft(I[87], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[87], "LightEmission", 1)
  soft(I[87], "LightInfluence", 0)
  soft(I[87], "Rate", 0)
  soft(I[87], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[87], "Speed", NumberRange.new(5.9023, 16.9691))
  soft(I[87], "SpreadAngle", Vector2.new(65, 65))
  I[87].Texture = tex(assets, "sim:glow_soft")
  I[87].Rate = 0
  I[87].Parent = I[85]
  I[88] = Instance.new("Part"); I[88].Name = "Lock0"
  I[88]:SetAttribute("SimPath", "Lock0")
  soft(I[88], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[88], "Size", Vector3.new(1.44, 0.1, 1.44))
  soft(I[88], "Transparency", 1)
  I[88].Anchored = true; I[88].CanCollide = false; I[88].CanQuery = false; I[88].CanTouch = false; I[88].CastShadow = false
  I[88].Parent = folder
  I[89] = Instance.new("Attachment"); I[89].Name = "A"
  I[89]:SetAttribute("SimPath", "Lock0.A")
  soft(I[89], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[89].Parent = I[88]
  I[90] = Instance.new("ParticleEmitter"); I[90].Name = "Ring0"
  I[90]:SetAttribute("SimPath", "Lock0.A.Ring0")
  soft(I[90], "Brightness", 5)
  soft(I[90], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[90], "Enabled", true)
  soft(I[90], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[90], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[90], "FlipbookBlendFrames", false)
  soft(I[90], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[90], "LightEmission", 0.2)
  soft(I[90], "LightInfluence", 0)
  soft(I[90], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[90], "Rate", 0)
  soft(I[90], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 6, 0)}))
  soft(I[90], "Speed", NumberRange.new(0.0074, 0.0074))
  I[90].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[90], "ZOffset", 0.3)
  I[90].Rate = 0
  I[90].Parent = I[89]
  I[91] = Instance.new("ParticleEmitter"); I[91].Name = "Race"
  I[91]:SetAttribute("SimPath", "Lock0.Race")
  soft(I[91], "Brightness", 4)
  soft(I[91], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[91], "Drag", 3.689)
  soft(I[91], "Enabled", true)
  soft(I[91], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[91], "LightEmission", 0.6)
  soft(I[91], "LightInfluence", 0)
  soft(I[91], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[91], "Rate", 0)
  soft(I[91], "Rotation", NumberRange.new(90, 90))
  soft(I[91], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[91], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[91], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.768, 0.288), NumberSequenceKeypoint.new(0.5, 0.576, 0.192), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[91], "Speed", NumberRange.new(10.6241, 23.3731))
  soft(I[91], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[91].Texture = tex(assets, "sim:spark_needle")
  I[91].Rate = 0
  I[91].Parent = I[88]
  I[92] = Instance.new("Part"); I[92].Name = "Lock0Dust"
  I[92]:SetAttribute("SimPath", "Lock0Dust")
  soft(I[92], "CFrame", CFrame.new(0, 1.98, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[92], "Size", Vector3.new(1.92, 0.5, 1.92))
  soft(I[92], "Transparency", 1)
  I[92].Anchored = true; I[92].CanCollide = false; I[92].CanQuery = false; I[92].CanTouch = false; I[92].CastShadow = false
  I[92].Parent = folder
  I[93] = Instance.new("ParticleEmitter"); I[93].Name = "Puffs"
  I[93]:SetAttribute("SimPath", "Lock0Dust.Puffs")
  soft(I[93], "Brightness", 4)
  soft(I[93], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[93], "Drag", 2.213)
  soft(I[93], "Enabled", true)
  soft(I[93], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[93], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[93], "FlipbookBlendFrames", false)
  soft(I[93], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[93], "LightInfluence", 0.2)
  soft(I[93], "Rate", 0)
  soft(I[93], "Rotation", NumberRange.new(0, 360))
  soft(I[93], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[93], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[93], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.336, 0.096), NumberSequenceKeypoint.new(1, 0.912, 0.192)}))
  soft(I[93], "Speed", NumberRange.new(4.9579, 9.9159))
  I[93].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[93], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[93].Rate = 0
  I[93].Parent = I[92]
  I[94] = Instance.new("Part"); I[94].Name = "Lamp0"
  I[94]:SetAttribute("SimPath", "Lamp0")
  soft(I[94], "CFrame", CFrame.new(0, 3.2, -3.4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[94], "Size", Vector3.new(1, 1, 1))
  soft(I[94], "Transparency", 1)
  I[94].Anchored = true; I[94].CanCollide = false; I[94].CanQuery = false; I[94].CanTouch = false; I[94].CastShadow = false
  I[94].Parent = folder
  I[95] = Instance.new("PointLight"); I[95].Name = "L"
  I[95]:SetAttribute("SimPath", "Lamp0.L")
  soft(I[95], "Brightness", 0)
  soft(I[95], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[95], "Enabled", true)
  soft(I[95], "Range", 20)
  I[95].Parent = I[94]
  I[96] = meshPart(assets, "sim:of_plate"); I[96].Name = "Plate1"
  I[96]:SetAttribute("SimPath", "Plate1")
  soft(I[96], "CFrame", CFrame.new(-5.369, -3.4, 3.1, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5))
  soft(I[96], "Size", Vector3.new(3.2783, 4.65, 0.8004))
  soft(I[96], "Color", Color3.new(0.5, 0.56, 0.66))
  soft(I[96], "Material", Enum.Material.SmoothPlastic)
  soft(I[96], "Transparency", 1)
  pcall(function() I[96].DoubleSided = true end)
  I[96].Anchored = true; I[96].CanCollide = false; I[96].CanQuery = false; I[96].CanTouch = false; I[96].CastShadow = false
  I[96].Parent = folder
  I[97] = meshPart(assets, "sim:of_plate"); I[97].Name = "Plate1Glow"
  I[97]:SetAttribute("SimPath", "Plate1Glow")
  soft(I[97], "CFrame", CFrame.new(-5.369, -3.4, 3.1, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5))
  soft(I[97], "Size", Vector3.new(3.3766, 4.7895, 0.8244))
  soft(I[97], "Color", Color3.new(0.12, 0.8, 0.72))
  soft(I[97], "Material", Enum.Material.Neon)
  soft(I[97], "Transparency", 1)
  pcall(function() I[97].DoubleSided = true end)
  I[97].Anchored = true; I[97].CanCollide = false; I[97].CanQuery = false; I[97].CanTouch = false; I[97].CastShadow = false
  I[97].Parent = folder
  I[98] = meshPart(assets, "sim:of_plate_rim"); I[98].Name = "Frame1"
  I[98]:SetAttribute("SimPath", "Frame1")
  soft(I[98], "CFrame", CFrame.new(-5.369, -3.4, 3.1, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5))
  soft(I[98], "Size", Vector3.new(3.6146, 4.836, 0.9382))
  soft(I[98], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[98], "Material", Enum.Material.SmoothPlastic)
  soft(I[98], "Transparency", 1)
  pcall(function() I[98].DoubleSided = true end)
  I[98].Anchored = true; I[98].CanCollide = false; I[98].CanQuery = false; I[98].CanTouch = false; I[98].CastShadow = false
  I[98].Parent = folder
  I[99] = meshPart(assets, "sim:of_plate_rim"); I[99].Name = "Frame1Glow"
  I[99]:SetAttribute("SimPath", "Frame1Glow")
  soft(I[99], "CFrame", CFrame.new(-5.369, -3.4, 3.1, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5))
  soft(I[99], "Size", Vector3.new(3.723, 4.9811, 0.9664))
  soft(I[99], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[99], "Material", Enum.Material.Neon)
  soft(I[99], "Transparency", 1)
  pcall(function() I[99].DoubleSided = true end)
  I[99].Anchored = true; I[99].CanCollide = false; I[99].CanQuery = false; I[99].CanTouch = false; I[99].CastShadow = false
  I[99].Parent = folder
  I[100] = Instance.new("Part"); I[100].Name = "Rise1"
  I[100]:SetAttribute("SimPath", "Rise1")
  soft(I[100], "CFrame", CFrame.new(-5.369, 0.45, 3.1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[100], "Size", Vector3.new(0.96, 0.1, 0.96))
  soft(I[100], "Transparency", 1)
  I[100].Anchored = true; I[100].CanCollide = false; I[100].CanQuery = false; I[100].CanTouch = false; I[100].CastShadow = false
  I[100].Parent = folder
  I[101] = Instance.new("Attachment"); I[101].Name = "A"
  I[101]:SetAttribute("SimPath", "Rise1.A")
  soft(I[101], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[101].Parent = I[100]
  I[102] = Instance.new("ParticleEmitter"); I[102].Name = "Ring0"
  I[102]:SetAttribute("SimPath", "Rise1.A.Ring0")
  soft(I[102], "Brightness", 5)
  soft(I[102], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[102], "Enabled", true)
  soft(I[102], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[102], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[102], "FlipbookBlendFrames", false)
  soft(I[102], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[102], "LightEmission", 0.2)
  soft(I[102], "LightInfluence", 0)
  soft(I[102], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[102], "Rate", 0)
  soft(I[102], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0), NumberSequenceKeypoint.new(1, 4, 0)}))
  soft(I[102], "Speed", NumberRange.new(0.0074, 0.0074))
  I[102].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[102], "ZOffset", 0.3)
  I[102].Rate = 0
  I[102].Parent = I[101]
  I[103] = Instance.new("ParticleEmitter"); I[103].Name = "Race"
  I[103]:SetAttribute("SimPath", "Rise1.Race")
  soft(I[103], "Brightness", 4)
  soft(I[103], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[103], "Drag", 3.689)
  soft(I[103], "Enabled", true)
  soft(I[103], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[103], "LightEmission", 0.6)
  soft(I[103], "LightInfluence", 0)
  soft(I[103], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[103], "Rate", 0)
  soft(I[103], "Rotation", NumberRange.new(90, 90))
  soft(I[103], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[103], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[103], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.512, 0.192), NumberSequenceKeypoint.new(0.5, 0.384, 0.128), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[103], "Speed", NumberRange.new(7.0828, 15.5821))
  soft(I[103], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[103].Texture = tex(assets, "sim:spark_needle")
  I[103].Rate = 0
  I[103].Parent = I[100]
  I[104] = Instance.new("Part"); I[104].Name = "Rise1Dust"
  I[104]:SetAttribute("SimPath", "Rise1Dust")
  soft(I[104], "CFrame", CFrame.new(-5.369, 1.82, 3.1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[104], "Size", Vector3.new(1.28, 0.5, 1.28))
  soft(I[104], "Transparency", 1)
  I[104].Anchored = true; I[104].CanCollide = false; I[104].CanQuery = false; I[104].CanTouch = false; I[104].CastShadow = false
  I[104].Parent = folder
  I[105] = Instance.new("ParticleEmitter"); I[105].Name = "Puffs"
  I[105]:SetAttribute("SimPath", "Rise1Dust.Puffs")
  soft(I[105], "Brightness", 4)
  soft(I[105], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[105], "Drag", 2.213)
  soft(I[105], "Enabled", true)
  soft(I[105], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[105], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[105], "FlipbookBlendFrames", false)
  soft(I[105], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[105], "LightInfluence", 0.2)
  soft(I[105], "Rate", 0)
  soft(I[105], "Rotation", NumberRange.new(0, 360))
  soft(I[105], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[105], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[105], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.224, 0.064), NumberSequenceKeypoint.new(1, 0.608, 0.128)}))
  soft(I[105], "Speed", NumberRange.new(3.3053, 6.6106))
  I[105].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[105], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[105].Rate = 0
  I[105].Parent = I[104]
  I[106] = meshPart(assets, "sim:rock_3"); I[106].Name = "Clod1x0"
  I[106]:SetAttribute("SimPath", "Clod1x0")
  soft(I[106], "CFrame", CFrame.new(-5.3159, 0.822, 3.2247, 0.9164, 0, 0.4002, -0.2843, -0.7039, 0.6509, 0.2817, -0.7103, -0.6451))
  soft(I[106], "Size", Vector3.new(0.8628, 0.293, 0.7869))
  soft(I[106], "Color", Color3.new(1, 1, 1))
  soft(I[106], "Material", Enum.Material.SmoothPlastic)
  soft(I[106], "Transparency", 1)
  pcall(function() I[106].DoubleSided = true end)
  I[106].Anchored = true; I[106].CanCollide = false; I[106].CanQuery = false; I[106].CanTouch = false; I[106].CastShadow = false
  I[106].Parent = folder
  I[107] = Instance.new("SurfaceAppearance"); I[107].Name = "Look"
  I[107]:SetAttribute("SimPath", "Clod1x0.Look")
  soft(I[107], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[107], "Color", Color3.new(0.4266, 0.4661, 0.3659))
  I[107].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[107], tex(assets, "sim:stone_cel__em"))
  soft(I[107], "EmissiveStrength", 0)
  I[107].Parent = I[106]
  I[108] = meshPart(assets, "sim:rock_4"); I[108].Name = "Clod1x1"
  I[108]:SetAttribute("SimPath", "Clod1x1")
  soft(I[108], "CFrame", CFrame.new(-5.3412, 1.0448, 3.3057, 0.0517, 0, -0.9987, -0.391, 0.9202, -0.0202, 0.9189, 0.3916, 0.0476))
  soft(I[108], "Size", Vector3.new(0.8431, 0.7276, 0.6941))
  soft(I[108], "Color", Color3.new(1, 1, 1))
  soft(I[108], "Material", Enum.Material.SmoothPlastic)
  soft(I[108], "Transparency", 1)
  pcall(function() I[108].DoubleSided = true end)
  I[108].Anchored = true; I[108].CanCollide = false; I[108].CanQuery = false; I[108].CanTouch = false; I[108].CastShadow = false
  I[108].Parent = folder
  I[109] = Instance.new("SurfaceAppearance"); I[109].Name = "Look"
  I[109]:SetAttribute("SimPath", "Clod1x1.Look")
  soft(I[109], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[109], "Color", Color3.new(0.4989, 0.4071, 0.3431))
  I[109].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[109], tex(assets, "sim:stone_cel__em"))
  soft(I[109], "EmissiveStrength", 0)
  I[109].Parent = I[108]
  I[110] = meshPart(assets, "sim:rock_0"); I[110].Name = "Clod1x2"
  I[110]:SetAttribute("SimPath", "Clod1x2")
  soft(I[110], "CFrame", CFrame.new(-4.8463, 1.1273, 2.6169, 0.2059, 0, 0.9786, 0.738, 0.6567, -0.1553, -0.6427, 0.7541, 0.1352))
  soft(I[110], "Size", Vector3.new(0.7811, 0.6179, 0.7327))
  soft(I[110], "Color", Color3.new(1, 1, 1))
  soft(I[110], "Material", Enum.Material.SmoothPlastic)
  soft(I[110], "Transparency", 1)
  pcall(function() I[110].DoubleSided = true end)
  I[110].Anchored = true; I[110].CanCollide = false; I[110].CanQuery = false; I[110].CanTouch = false; I[110].CastShadow = false
  I[110].Parent = folder
  I[111] = Instance.new("SurfaceAppearance"); I[111].Name = "Look"
  I[111]:SetAttribute("SimPath", "Clod1x2.Look")
  soft(I[111], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[111], "Color", Color3.new(0.5457, 0.422, 0.4027))
  I[111].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[111], tex(assets, "sim:stone_cel__em"))
  soft(I[111], "EmissiveStrength", 0)
  I[111].Parent = I[110]
  I[112] = meshPart(assets, "sim:rock_1"); I[112].Name = "Clod1x3"
  I[112]:SetAttribute("SimPath", "Clod1x3")
  soft(I[112], "CFrame", CFrame.new(-4.9413, 1.1946, 3.3055, 0.6405, 0, -0.768, -0.6563, 0.5193, -0.5474, 0.3988, 0.8546, 0.3326))
  soft(I[112], "Size", Vector3.new(1.198, 0.5806, 0.7338))
  soft(I[112], "Color", Color3.new(1, 1, 1))
  soft(I[112], "Material", Enum.Material.SmoothPlastic)
  soft(I[112], "Transparency", 1)
  pcall(function() I[112].DoubleSided = true end)
  I[112].Anchored = true; I[112].CanCollide = false; I[112].CanQuery = false; I[112].CanTouch = false; I[112].CastShadow = false
  I[112].Parent = folder
  I[113] = Instance.new("SurfaceAppearance"); I[113].Name = "Look"
  I[113]:SetAttribute("SimPath", "Clod1x3.Look")
  soft(I[113], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[113], "Color", Color3.new(0.5456, 0.4735, 0.3969))
  I[113].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[113], tex(assets, "sim:stone_cel__em"))
  soft(I[113], "EmissiveStrength", 0)
  I[113].Parent = I[112]
  I[114] = meshPart(assets, "sim:rock_2"); I[114].Name = "Clod1x4"
  I[114]:SetAttribute("SimPath", "Clod1x4")
  soft(I[114], "CFrame", CFrame.new(-5.0083, 0.8463, 2.6809, 0.1178, 0, -0.993, -0.9555, -0.2723, -0.1133, -0.2704, 0.9622, -0.0321))
  soft(I[114], "Size", Vector3.new(0.4449, 0.5715, 0.6287))
  soft(I[114], "Color", Color3.new(1, 1, 1))
  soft(I[114], "Material", Enum.Material.SmoothPlastic)
  soft(I[114], "Transparency", 1)
  pcall(function() I[114].DoubleSided = true end)
  I[114].Anchored = true; I[114].CanCollide = false; I[114].CanQuery = false; I[114].CanTouch = false; I[114].CastShadow = false
  I[114].Parent = folder
  I[115] = Instance.new("SurfaceAppearance"); I[115].Name = "Look"
  I[115]:SetAttribute("SimPath", "Clod1x4.Look")
  soft(I[115], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[115], "Color", Color3.new(0.5341, 0.3789, 0.4015))
  I[115].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[115], tex(assets, "sim:stone_cel__em"))
  soft(I[115], "EmissiveStrength", 0)
  I[115].Parent = I[114]
  I[116] = Instance.new("Part"); I[116].Name = "Clang1"
  I[116]:SetAttribute("SimPath", "Clang1")
  soft(I[116], "CFrame", CFrame.new(-2.944, 3.2, 1.7, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[116], "Size", Vector3.new(0.928, 0.928, 0.928))
  soft(I[116], "Transparency", 1)
  soft(I[116], "Shape", Enum.PartType.Ball)
  I[116].Anchored = true; I[116].CanCollide = false; I[116].CanQuery = false; I[116].CanTouch = false; I[116].CastShadow = false
  I[116].Parent = folder
  I[117] = Instance.new("Attachment"); I[117].Name = "A"
  I[117]:SetAttribute("SimPath", "Clang1.A")
  soft(I[117], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[117].Parent = I[116]
  I[118] = Instance.new("ParticleEmitter"); I[118].Name = "Flash"
  I[118]:SetAttribute("SimPath", "Clang1.A.Flash")
  soft(I[118], "Brightness", 4)
  soft(I[118], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[118], "Enabled", true)
  soft(I[118], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[118], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[118], "FlipbookStartRandom", true)
  soft(I[118], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[118], "LightEmission", 1)
  soft(I[118], "LightInfluence", 0)
  soft(I[118], "Rate", 0)
  soft(I[118], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.45, 0), NumberSequenceKeypoint.new(1, 2.61, 0)}))
  soft(I[118], "Speed", NumberRange.new(0, 0))
  I[118].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[118], "ZOffset", 6)
  I[118].Rate = 0
  I[118].Parent = I[117]
  I[119] = Instance.new("ParticleEmitter"); I[119].Name = "Burst"
  I[119]:SetAttribute("SimPath", "Clang1.A.Burst")
  soft(I[119], "Brightness", 8)
  soft(I[119], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[119], "Enabled", true)
  soft(I[119], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[119], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[119], "FlipbookBlendFrames", false)
  soft(I[119], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[119], "LightInfluence", 0)
  soft(I[119], "Rate", 0)
  soft(I[119], "Rotation", NumberRange.new(0, 360))
  soft(I[119], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.74, 0), NumberSequenceKeypoint.new(1, 4.35, 0)}))
  soft(I[119], "Speed", NumberRange.new(0, 0))
  I[119].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[119], "ZOffset", 3)
  I[119].Rate = 0
  I[119].Parent = I[117]
  I[120] = Instance.new("ParticleEmitter"); I[120].Name = "Dark"
  I[120]:SetAttribute("SimPath", "Clang1.A.Dark")
  soft(I[120], "Brightness", 3)
  soft(I[120], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[120], "Enabled", true)
  soft(I[120], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[120], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[120], "FlipbookBlendFrames", false)
  soft(I[120], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[120], "LightInfluence", 0)
  soft(I[120], "Rate", 0)
  soft(I[120], "Rotation", NumberRange.new(0, 360))
  soft(I[120], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.32, 0), NumberSequenceKeypoint.new(1, 4.93, 0)}))
  soft(I[120], "Speed", NumberRange.new(0, 0))
  I[120].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[120], "ZOffset", 0.5)
  I[120].Rate = 0
  I[120].Parent = I[117]
  I[121] = Instance.new("ParticleEmitter"); I[121].Name = "Bolt"
  I[121]:SetAttribute("SimPath", "Clang1.A.Bolt")
  soft(I[121], "Brightness", 6)
  soft(I[121], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[121], "Enabled", true)
  soft(I[121], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[121], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[121], "FlipbookStartRandom", true)
  soft(I[121], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[121], "LightEmission", 1)
  soft(I[121], "LightInfluence", 0)
  soft(I[121], "Rate", 0)
  soft(I[121], "Rotation", NumberRange.new(0, 360))
  soft(I[121], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.03, 0.58), NumberSequenceKeypoint.new(1, 3.48, 0.87)}))
  soft(I[121], "Speed", NumberRange.new(0, 0))
  I[121].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[121], "ZOffset", 4)
  I[121].Rate = 0
  I[121].Parent = I[117]
  I[122] = Instance.new("ParticleEmitter"); I[122].Name = "Needles"
  I[122]:SetAttribute("SimPath", "Clang1.Needles")
  soft(I[122], "Brightness", 4.5)
  soft(I[122], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[122], "Drag", 3.689)
  soft(I[122], "Enabled", true)
  soft(I[122], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[122], "LightEmission", 0.5)
  soft(I[122], "LightInfluence", 0)
  soft(I[122], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[122], "Rate", 0)
  soft(I[122], "Rotation", NumberRange.new(90, 90))
  soft(I[122], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[122], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.725, 0.261), NumberSequenceKeypoint.new(0.6, 0.493, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[122], "Speed", NumberRange.new(17.9725, 35.0892))
  soft(I[122], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[122].Texture = tex(assets, "sim:spark_needle")
  soft(I[122], "ZOffset", 2)
  I[122].Rate = 0
  I[122].Parent = I[116]
  I[123] = Instance.new("ParticleEmitter"); I[123].Name = "Fire"
  I[123]:SetAttribute("SimPath", "Clang1.Fire")
  soft(I[123], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[123], "Brightness", 7)
  soft(I[123], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[123], "Drag", 2.951)
  soft(I[123], "Enabled", true)
  soft(I[123], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[123], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[123], "FlipbookBlendFrames", false)
  soft(I[123], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[123], "LightInfluence", 0)
  soft(I[123], "Rate", 0)
  soft(I[123], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[123], "Rotation", NumberRange.new(0, 360))
  soft(I[123], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[123], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.464, 0), NumberSequenceKeypoint.new(0.3, 1.45, 0.406), NumberSequenceKeypoint.new(1, 0.348, 0)}))
  soft(I[123], "Speed", NumberRange.new(3.8513, 10.27))
  I[123].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[123], "ZOffset", 1.5)
  I[123].Rate = 0
  I[123].Parent = I[116]
  I[124] = Instance.new("ParticleEmitter"); I[124].Name = "Smoke"
  I[124]:SetAttribute("SimPath", "Clang1.Smoke")
  soft(I[124], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[124], "Brightness", 3)
  soft(I[124], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[124], "Drag", 2.213)
  soft(I[124], "Enabled", true)
  soft(I[124], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[124], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[124], "FlipbookBlendFrames", false)
  soft(I[124], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[124], "LightInfluence", 0.1)
  soft(I[124], "Rate", 0)
  soft(I[124], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[124], "Rotation", NumberRange.new(0, 360))
  soft(I[124], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[124], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.58, 0), NumberSequenceKeypoint.new(1, 1.885, 0.435)}))
  soft(I[124], "Speed", NumberRange.new(2.5675, 6.4188))
  I[124].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[124], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[124], "ZOffset", -1)
  I[124].Rate = 0
  I[124].Parent = I[116]
  I[125] = Instance.new("Part"); I[125].Name = "Clang1Sky"
  I[125]:SetAttribute("SimPath", "Clang1Sky")
  soft(I[125], "CFrame", CFrame.new(-2.944, 3.2, 1.7, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[125], "Size", Vector3.new(1, 1, 1))
  soft(I[125], "Transparency", 1)
  I[125].Anchored = true; I[125].CanCollide = false; I[125].CanQuery = false; I[125].CanTouch = false; I[125].CastShadow = false
  I[125].Parent = folder
  I[126] = Instance.new("Attachment"); I[126].Name = "A"
  I[126]:SetAttribute("SimPath", "Clang1Sky.A")
  soft(I[126], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[126].Parent = I[125]
  I[127] = Instance.new("ParticleEmitter"); I[127].Name = "Up"
  I[127]:SetAttribute("SimPath", "Clang1Sky.A.Up")
  soft(I[127], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[127], "Brightness", 4)
  soft(I[127], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[127], "Drag", 1.623)
  soft(I[127], "Enabled", true)
  soft(I[127], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[127], "LightEmission", 1)
  soft(I[127], "LightInfluence", 0)
  soft(I[127], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[127], "Rate", 0)
  soft(I[127], "Rotation", NumberRange.new(90, 90))
  soft(I[127], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.696, 0.4), NumberSequenceKeypoint.new(0.4, 0.435, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[127], "Speed", NumberRange.new(14.5492, 31.6659))
  soft(I[127], "SpreadAngle", Vector2.new(40, 40))
  soft(I[127], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[127].Texture = tex(assets, "sim:spark_needle")
  soft(I[127], "ZOffset", 1)
  I[127].Rate = 0
  I[127].Parent = I[126]
  I[128] = Instance.new("ParticleEmitter"); I[128].Name = "Drops"
  I[128]:SetAttribute("SimPath", "Clang1Sky.A.Drops")
  soft(I[128], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[128], "Brightness", 9)
  soft(I[128], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[128], "Drag", 0.738)
  soft(I[128], "Enabled", true)
  soft(I[128], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[128], "LightEmission", 1)
  soft(I[128], "LightInfluence", 0)
  soft(I[128], "Rate", 0)
  soft(I[128], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[128], "Speed", NumberRange.new(6.8467, 19.6842))
  soft(I[128], "SpreadAngle", Vector2.new(65, 65))
  I[128].Texture = tex(assets, "sim:glow_soft")
  I[128].Rate = 0
  I[128].Parent = I[126]
  I[129] = Instance.new("Part"); I[129].Name = "Lock1"
  I[129]:SetAttribute("SimPath", "Lock1")
  soft(I[129], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[129], "Size", Vector3.new(2.04, 0.1, 2.04))
  soft(I[129], "Transparency", 1)
  I[129].Anchored = true; I[129].CanCollide = false; I[129].CanQuery = false; I[129].CanTouch = false; I[129].CastShadow = false
  I[129].Parent = folder
  I[130] = Instance.new("Attachment"); I[130].Name = "A"
  I[130]:SetAttribute("SimPath", "Lock1.A")
  soft(I[130], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[130].Parent = I[129]
  I[131] = Instance.new("ParticleEmitter"); I[131].Name = "Ring0"
  I[131]:SetAttribute("SimPath", "Lock1.A.Ring0")
  soft(I[131], "Brightness", 5)
  soft(I[131], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[131], "Enabled", true)
  soft(I[131], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[131], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[131], "FlipbookBlendFrames", false)
  soft(I[131], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[131], "LightEmission", 0.2)
  soft(I[131], "LightInfluence", 0)
  soft(I[131], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[131], "Rate", 0)
  soft(I[131], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 8.5, 0)}))
  soft(I[131], "Speed", NumberRange.new(0.0074, 0.0074))
  I[131].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[131], "ZOffset", 0.3)
  I[131].Rate = 0
  I[131].Parent = I[130]
  I[132] = Instance.new("ParticleEmitter"); I[132].Name = "Race"
  I[132]:SetAttribute("SimPath", "Lock1.Race")
  soft(I[132], "Brightness", 4)
  soft(I[132], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[132], "Drag", 3.689)
  soft(I[132], "Enabled", true)
  soft(I[132], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[132], "LightEmission", 0.6)
  soft(I[132], "LightInfluence", 0)
  soft(I[132], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[132], "Rate", 0)
  soft(I[132], "Rotation", NumberRange.new(90, 90))
  soft(I[132], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[132], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[132], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.088, 0.408), NumberSequenceKeypoint.new(0.5, 0.816, 0.272), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[132], "Speed", NumberRange.new(15.0509, 33.1119))
  soft(I[132], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[132].Texture = tex(assets, "sim:spark_needle")
  I[132].Rate = 0
  I[132].Parent = I[129]
  I[133] = Instance.new("Part"); I[133].Name = "Lock1Dust"
  I[133]:SetAttribute("SimPath", "Lock1Dust")
  soft(I[133], "CFrame", CFrame.new(0, 2.18, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[133], "Size", Vector3.new(2.72, 0.5, 2.72))
  soft(I[133], "Transparency", 1)
  I[133].Anchored = true; I[133].CanCollide = false; I[133].CanQuery = false; I[133].CanTouch = false; I[133].CastShadow = false
  I[133].Parent = folder
  I[134] = Instance.new("ParticleEmitter"); I[134].Name = "Puffs"
  I[134]:SetAttribute("SimPath", "Lock1Dust.Puffs")
  soft(I[134], "Brightness", 4)
  soft(I[134], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[134], "Drag", 2.213)
  soft(I[134], "Enabled", true)
  soft(I[134], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[134], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[134], "FlipbookBlendFrames", false)
  soft(I[134], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[134], "LightInfluence", 0.2)
  soft(I[134], "Rate", 0)
  soft(I[134], "Rotation", NumberRange.new(0, 360))
  soft(I[134], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[134], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[134], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.476, 0.136), NumberSequenceKeypoint.new(1, 1.292, 0.272)}))
  soft(I[134], "Speed", NumberRange.new(7.0237, 14.0475))
  I[134].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[134], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[134].Rate = 0
  I[134].Parent = I[133]
  I[135] = Instance.new("Part"); I[135].Name = "Lamp1"
  I[135]:SetAttribute("SimPath", "Lamp1")
  soft(I[135], "CFrame", CFrame.new(-2.944, 3.2, 1.7, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[135], "Size", Vector3.new(1, 1, 1))
  soft(I[135], "Transparency", 1)
  I[135].Anchored = true; I[135].CanCollide = false; I[135].CanQuery = false; I[135].CanTouch = false; I[135].CastShadow = false
  I[135].Parent = folder
  I[136] = Instance.new("PointLight"); I[136].Name = "L"
  I[136]:SetAttribute("SimPath", "Lamp1.L")
  soft(I[136], "Brightness", 0)
  soft(I[136], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[136], "Enabled", true)
  soft(I[136], "Range", 20)
  I[136].Parent = I[135]
  I[137] = meshPart(assets, "sim:of_plate"); I[137].Name = "Plate2"
  I[137]:SetAttribute("SimPath", "Plate2")
  soft(I[137], "CFrame", CFrame.new(5.369, -3.4, 3.1, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5))
  soft(I[137], "Size", Vector3.new(3.2783, 4.65, 0.8004))
  soft(I[137], "Color", Color3.new(0.5, 0.56, 0.66))
  soft(I[137], "Material", Enum.Material.SmoothPlastic)
  soft(I[137], "Transparency", 1)
  pcall(function() I[137].DoubleSided = true end)
  I[137].Anchored = true; I[137].CanCollide = false; I[137].CanQuery = false; I[137].CanTouch = false; I[137].CastShadow = false
  I[137].Parent = folder
  I[138] = meshPart(assets, "sim:of_plate"); I[138].Name = "Plate2Glow"
  I[138]:SetAttribute("SimPath", "Plate2Glow")
  soft(I[138], "CFrame", CFrame.new(5.369, -3.4, 3.1, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5))
  soft(I[138], "Size", Vector3.new(3.3766, 4.7895, 0.8244))
  soft(I[138], "Color", Color3.new(0.12, 0.8, 0.72))
  soft(I[138], "Material", Enum.Material.Neon)
  soft(I[138], "Transparency", 1)
  pcall(function() I[138].DoubleSided = true end)
  I[138].Anchored = true; I[138].CanCollide = false; I[138].CanQuery = false; I[138].CanTouch = false; I[138].CastShadow = false
  I[138].Parent = folder
  I[139] = meshPart(assets, "sim:of_plate_rim"); I[139].Name = "Frame2"
  I[139]:SetAttribute("SimPath", "Frame2")
  soft(I[139], "CFrame", CFrame.new(5.369, -3.4, 3.1, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5))
  soft(I[139], "Size", Vector3.new(3.6146, 4.836, 0.9382))
  soft(I[139], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[139], "Material", Enum.Material.SmoothPlastic)
  soft(I[139], "Transparency", 1)
  pcall(function() I[139].DoubleSided = true end)
  I[139].Anchored = true; I[139].CanCollide = false; I[139].CanQuery = false; I[139].CanTouch = false; I[139].CastShadow = false
  I[139].Parent = folder
  I[140] = meshPart(assets, "sim:of_plate_rim"); I[140].Name = "Frame2Glow"
  I[140]:SetAttribute("SimPath", "Frame2Glow")
  soft(I[140], "CFrame", CFrame.new(5.369, -3.4, 3.1, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5))
  soft(I[140], "Size", Vector3.new(3.723, 4.9811, 0.9664))
  soft(I[140], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[140], "Material", Enum.Material.Neon)
  soft(I[140], "Transparency", 1)
  pcall(function() I[140].DoubleSided = true end)
  I[140].Anchored = true; I[140].CanCollide = false; I[140].CanQuery = false; I[140].CanTouch = false; I[140].CastShadow = false
  I[140].Parent = folder
  I[141] = Instance.new("Part"); I[141].Name = "Rise2"
  I[141]:SetAttribute("SimPath", "Rise2")
  soft(I[141], "CFrame", CFrame.new(5.369, 0.45, 3.1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[141], "Size", Vector3.new(0.96, 0.1, 0.96))
  soft(I[141], "Transparency", 1)
  I[141].Anchored = true; I[141].CanCollide = false; I[141].CanQuery = false; I[141].CanTouch = false; I[141].CastShadow = false
  I[141].Parent = folder
  I[142] = Instance.new("Attachment"); I[142].Name = "A"
  I[142]:SetAttribute("SimPath", "Rise2.A")
  soft(I[142], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[142].Parent = I[141]
  I[143] = Instance.new("ParticleEmitter"); I[143].Name = "Ring0"
  I[143]:SetAttribute("SimPath", "Rise2.A.Ring0")
  soft(I[143], "Brightness", 5)
  soft(I[143], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[143], "Enabled", true)
  soft(I[143], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[143], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[143], "FlipbookBlendFrames", false)
  soft(I[143], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[143], "LightEmission", 0.2)
  soft(I[143], "LightInfluence", 0)
  soft(I[143], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[143], "Rate", 0)
  soft(I[143], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0), NumberSequenceKeypoint.new(1, 4, 0)}))
  soft(I[143], "Speed", NumberRange.new(0.0074, 0.0074))
  I[143].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[143], "ZOffset", 0.3)
  I[143].Rate = 0
  I[143].Parent = I[142]
  I[144] = Instance.new("ParticleEmitter"); I[144].Name = "Race"
  I[144]:SetAttribute("SimPath", "Rise2.Race")
  soft(I[144], "Brightness", 4)
  soft(I[144], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[144], "Drag", 3.689)
  soft(I[144], "Enabled", true)
  soft(I[144], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[144], "LightEmission", 0.6)
  soft(I[144], "LightInfluence", 0)
  soft(I[144], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[144], "Rate", 0)
  soft(I[144], "Rotation", NumberRange.new(90, 90))
  soft(I[144], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[144], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[144], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.512, 0.192), NumberSequenceKeypoint.new(0.5, 0.384, 0.128), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[144], "Speed", NumberRange.new(7.0828, 15.5821))
  soft(I[144], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[144].Texture = tex(assets, "sim:spark_needle")
  I[144].Rate = 0
  I[144].Parent = I[141]
  I[145] = Instance.new("Part"); I[145].Name = "Rise2Dust"
  I[145]:SetAttribute("SimPath", "Rise2Dust")
  soft(I[145], "CFrame", CFrame.new(5.369, 1.82, 3.1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[145], "Size", Vector3.new(1.28, 0.5, 1.28))
  soft(I[145], "Transparency", 1)
  I[145].Anchored = true; I[145].CanCollide = false; I[145].CanQuery = false; I[145].CanTouch = false; I[145].CastShadow = false
  I[145].Parent = folder
  I[146] = Instance.new("ParticleEmitter"); I[146].Name = "Puffs"
  I[146]:SetAttribute("SimPath", "Rise2Dust.Puffs")
  soft(I[146], "Brightness", 4)
  soft(I[146], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[146], "Drag", 2.213)
  soft(I[146], "Enabled", true)
  soft(I[146], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[146], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[146], "FlipbookBlendFrames", false)
  soft(I[146], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[146], "LightInfluence", 0.2)
  soft(I[146], "Rate", 0)
  soft(I[146], "Rotation", NumberRange.new(0, 360))
  soft(I[146], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[146], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[146], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.224, 0.064), NumberSequenceKeypoint.new(1, 0.608, 0.128)}))
  soft(I[146], "Speed", NumberRange.new(3.3053, 6.6106))
  I[146].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[146], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[146].Rate = 0
  I[146].Parent = I[145]
  I[147] = meshPart(assets, "sim:rock_4"); I[147].Name = "Clod2x0"
  I[147]:SetAttribute("SimPath", "Clod2x0")
  soft(I[147], "CFrame", CFrame.new(4.8928, 0.8376, 2.686, -0.8149, 0, 0.5797, 0.2353, 0.9139, 0.3307, -0.5298, 0.4059, -0.7447))
  soft(I[147], "Size", Vector3.new(0.5579, 0.4814, 0.4593))
  soft(I[147], "Color", Color3.new(1, 1, 1))
  soft(I[147], "Material", Enum.Material.SmoothPlastic)
  soft(I[147], "Transparency", 1)
  pcall(function() I[147].DoubleSided = true end)
  I[147].Anchored = true; I[147].CanCollide = false; I[147].CanQuery = false; I[147].CanTouch = false; I[147].CastShadow = false
  I[147].Parent = folder
  I[148] = Instance.new("SurfaceAppearance"); I[148].Name = "Look"
  I[148]:SetAttribute("SimPath", "Clod2x0.Look")
  soft(I[148], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[148], "Color", Color3.new(0.5397, 0.462, 0.4165))
  I[148].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[148], tex(assets, "sim:stone_cel__em"))
  soft(I[148], "EmissiveStrength", 0)
  I[148].Parent = I[147]
  I[149] = meshPart(assets, "sim:rock_0"); I[149].Name = "Clod2x1"
  I[149]:SetAttribute("SimPath", "Clod2x1")
  soft(I[149], "CFrame", CFrame.new(5.7295, 0.7161, 2.8718, -0.1135, 0, -0.9935, 0.7112, -0.6983, -0.0813, -0.6938, -0.7158, 0.0793))
  soft(I[149], "Size", Vector3.new(0.9769, 0.7727, 0.9163))
  soft(I[149], "Color", Color3.new(1, 1, 1))
  soft(I[149], "Material", Enum.Material.SmoothPlastic)
  soft(I[149], "Transparency", 1)
  pcall(function() I[149].DoubleSided = true end)
  I[149].Anchored = true; I[149].CanCollide = false; I[149].CanQuery = false; I[149].CanTouch = false; I[149].CastShadow = false
  I[149].Parent = folder
  I[150] = Instance.new("SurfaceAppearance"); I[150].Name = "Look"
  I[150]:SetAttribute("SimPath", "Clod2x1.Look")
  soft(I[150], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[150], "Color", Color3.new(0.5318, 0.4708, 0.3487))
  I[150].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[150], tex(assets, "sim:stone_cel__em"))
  soft(I[150], "EmissiveStrength", 0)
  I[150].Parent = I[149]
  I[151] = meshPart(assets, "sim:rock_1"); I[151].Name = "Clod2x2"
  I[151]:SetAttribute("SimPath", "Clod2x2")
  soft(I[151], "CFrame", CFrame.new(5.1293, 1.1453, 3.1868, 0.5778, 0, -0.8162, 0.55, 0.7389, 0.3894, 0.603, -0.6739, 0.4269))
  soft(I[151], "Size", Vector3.new(0.9612, 0.4658, 0.5888))
  soft(I[151], "Color", Color3.new(1, 1, 1))
  soft(I[151], "Material", Enum.Material.SmoothPlastic)
  soft(I[151], "Transparency", 1)
  pcall(function() I[151].DoubleSided = true end)
  I[151].Anchored = true; I[151].CanCollide = false; I[151].CanQuery = false; I[151].CanTouch = false; I[151].CastShadow = false
  I[151].Parent = folder
  I[152] = Instance.new("SurfaceAppearance"); I[152].Name = "Look"
  I[152]:SetAttribute("SimPath", "Clod2x2.Look")
  soft(I[152], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[152], "Color", Color3.new(0.4885, 0.4195, 0.3999))
  I[152].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[152], tex(assets, "sim:stone_cel__em"))
  soft(I[152], "EmissiveStrength", 0)
  I[152].Parent = I[151]
  I[153] = meshPart(assets, "sim:rock_2"); I[153].Name = "Clod2x3"
  I[153]:SetAttribute("SimPath", "Clod2x3")
  soft(I[153], "CFrame", CFrame.new(5.3345, 0.8057, 3.6967, -0.8536, 0, 0.5209, 0.4908, 0.3353, 0.8042, -0.1747, 0.9421, -0.2863))
  soft(I[153], "Size", Vector3.new(0.6272, 0.8057, 0.8863))
  soft(I[153], "Color", Color3.new(1, 1, 1))
  soft(I[153], "Material", Enum.Material.SmoothPlastic)
  soft(I[153], "Transparency", 1)
  pcall(function() I[153].DoubleSided = true end)
  I[153].Anchored = true; I[153].CanCollide = false; I[153].CanQuery = false; I[153].CanTouch = false; I[153].CastShadow = false
  I[153].Parent = folder
  I[154] = Instance.new("SurfaceAppearance"); I[154].Name = "Look"
  I[154]:SetAttribute("SimPath", "Clod2x3.Look")
  soft(I[154], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[154], "Color", Color3.new(0.4503, 0.4436, 0.3676))
  I[154].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[154], tex(assets, "sim:stone_cel__em"))
  soft(I[154], "EmissiveStrength", 0)
  I[154].Parent = I[153]
  I[155] = meshPart(assets, "sim:rock_3"); I[155].Name = "Clod2x4"
  I[155]:SetAttribute("SimPath", "Clod2x4")
  soft(I[155], "CFrame", CFrame.new(5.5075, 0.7425, 2.8973, -0.967, 0, 0.2547, 0.2287, 0.4397, 0.8685, -0.112, 0.8981, -0.4252))
  soft(I[155], "Size", Vector3.new(1.2302, 0.4178, 1.1221))
  soft(I[155], "Color", Color3.new(1, 1, 1))
  soft(I[155], "Material", Enum.Material.SmoothPlastic)
  soft(I[155], "Transparency", 1)
  pcall(function() I[155].DoubleSided = true end)
  I[155].Anchored = true; I[155].CanCollide = false; I[155].CanQuery = false; I[155].CanTouch = false; I[155].CastShadow = false
  I[155].Parent = folder
  I[156] = Instance.new("SurfaceAppearance"); I[156].Name = "Look"
  I[156]:SetAttribute("SimPath", "Clod2x4.Look")
  soft(I[156], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[156], "Color", Color3.new(0.4304, 0.4507, 0.4296))
  I[156].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[156], tex(assets, "sim:stone_cel__em"))
  soft(I[156], "EmissiveStrength", 0)
  I[156].Parent = I[155]
  I[157] = Instance.new("Part"); I[157].Name = "Clang2"
  I[157]:SetAttribute("SimPath", "Clang2")
  soft(I[157], "CFrame", CFrame.new(2.944, 3.2, 1.7, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[157], "Size", Vector3.new(1.056, 1.056, 1.056))
  soft(I[157], "Transparency", 1)
  soft(I[157], "Shape", Enum.PartType.Ball)
  I[157].Anchored = true; I[157].CanCollide = false; I[157].CanQuery = false; I[157].CanTouch = false; I[157].CastShadow = false
  I[157].Parent = folder
  I[158] = Instance.new("Attachment"); I[158].Name = "A"
  I[158]:SetAttribute("SimPath", "Clang2.A")
  soft(I[158], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[158].Parent = I[157]
  I[159] = Instance.new("ParticleEmitter"); I[159].Name = "Flash"
  I[159]:SetAttribute("SimPath", "Clang2.A.Flash")
  soft(I[159], "Brightness", 4)
  soft(I[159], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[159], "Enabled", true)
  soft(I[159], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[159], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[159], "FlipbookStartRandom", true)
  soft(I[159], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[159], "LightEmission", 1)
  soft(I[159], "LightInfluence", 0)
  soft(I[159], "Rate", 0)
  soft(I[159], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.65, 0), NumberSequenceKeypoint.new(1, 2.97, 0)}))
  soft(I[159], "Speed", NumberRange.new(0, 0))
  I[159].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[159], "ZOffset", 6)
  I[159].Rate = 0
  I[159].Parent = I[158]
  I[160] = Instance.new("ParticleEmitter"); I[160].Name = "Burst"
  I[160]:SetAttribute("SimPath", "Clang2.A.Burst")
  soft(I[160], "Brightness", 8)
  soft(I[160], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[160], "Enabled", true)
  soft(I[160], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[160], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[160], "FlipbookBlendFrames", false)
  soft(I[160], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[160], "LightInfluence", 0)
  soft(I[160], "Rate", 0)
  soft(I[160], "Rotation", NumberRange.new(0, 360))
  soft(I[160], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.98, 0), NumberSequenceKeypoint.new(1, 4.95, 0)}))
  soft(I[160], "Speed", NumberRange.new(0, 0))
  I[160].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[160], "ZOffset", 3)
  I[160].Rate = 0
  I[160].Parent = I[158]
  I[161] = Instance.new("ParticleEmitter"); I[161].Name = "Dark"
  I[161]:SetAttribute("SimPath", "Clang2.A.Dark")
  soft(I[161], "Brightness", 3)
  soft(I[161], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[161], "Enabled", true)
  soft(I[161], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[161], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[161], "FlipbookBlendFrames", false)
  soft(I[161], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[161], "LightInfluence", 0)
  soft(I[161], "Rate", 0)
  soft(I[161], "Rotation", NumberRange.new(0, 360))
  soft(I[161], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.64, 0), NumberSequenceKeypoint.new(1, 5.61, 0)}))
  soft(I[161], "Speed", NumberRange.new(0, 0))
  I[161].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[161], "ZOffset", 0.5)
  I[161].Rate = 0
  I[161].Parent = I[158]
  I[162] = Instance.new("ParticleEmitter"); I[162].Name = "Bolt"
  I[162]:SetAttribute("SimPath", "Clang2.A.Bolt")
  soft(I[162], "Brightness", 6)
  soft(I[162], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[162], "Enabled", true)
  soft(I[162], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[162], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[162], "FlipbookStartRandom", true)
  soft(I[162], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[162], "LightEmission", 1)
  soft(I[162], "LightInfluence", 0)
  soft(I[162], "Rate", 0)
  soft(I[162], "Rotation", NumberRange.new(0, 360))
  soft(I[162], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.31, 0.66), NumberSequenceKeypoint.new(1, 3.96, 0.99)}))
  soft(I[162], "Speed", NumberRange.new(0, 0))
  I[162].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[162], "ZOffset", 4)
  I[162].Rate = 0
  I[162].Parent = I[158]
  I[163] = Instance.new("ParticleEmitter"); I[163].Name = "Needles"
  I[163]:SetAttribute("SimPath", "Clang2.Needles")
  soft(I[163], "Brightness", 4.5)
  soft(I[163], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[163], "Drag", 3.689)
  soft(I[163], "Enabled", true)
  soft(I[163], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[163], "LightEmission", 0.5)
  soft(I[163], "LightInfluence", 0)
  soft(I[163], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[163], "Rate", 0)
  soft(I[163], "Rotation", NumberRange.new(90, 90))
  soft(I[163], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[163], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.825, 0.297), NumberSequenceKeypoint.new(0.6, 0.561, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[163], "Speed", NumberRange.new(20.4515, 39.9291))
  soft(I[163], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[163].Texture = tex(assets, "sim:spark_needle")
  soft(I[163], "ZOffset", 2)
  I[163].Rate = 0
  I[163].Parent = I[157]
  I[164] = Instance.new("ParticleEmitter"); I[164].Name = "Fire"
  I[164]:SetAttribute("SimPath", "Clang2.Fire")
  soft(I[164], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[164], "Brightness", 7)
  soft(I[164], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[164], "Drag", 2.951)
  soft(I[164], "Enabled", true)
  soft(I[164], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[164], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[164], "FlipbookBlendFrames", false)
  soft(I[164], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[164], "LightInfluence", 0)
  soft(I[164], "Rate", 0)
  soft(I[164], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[164], "Rotation", NumberRange.new(0, 360))
  soft(I[164], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[164], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.528, 0), NumberSequenceKeypoint.new(0.3, 1.65, 0.462), NumberSequenceKeypoint.new(1, 0.396, 0)}))
  soft(I[164], "Speed", NumberRange.new(4.3825, 11.6866))
  I[164].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[164], "ZOffset", 1.5)
  I[164].Rate = 0
  I[164].Parent = I[157]
  I[165] = Instance.new("ParticleEmitter"); I[165].Name = "Smoke"
  I[165]:SetAttribute("SimPath", "Clang2.Smoke")
  soft(I[165], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[165], "Brightness", 3)
  soft(I[165], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[165], "Drag", 2.213)
  soft(I[165], "Enabled", true)
  soft(I[165], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[165], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[165], "FlipbookBlendFrames", false)
  soft(I[165], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[165], "LightInfluence", 0.1)
  soft(I[165], "Rate", 0)
  soft(I[165], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[165], "Rotation", NumberRange.new(0, 360))
  soft(I[165], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[165], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.66, 0), NumberSequenceKeypoint.new(1, 2.145, 0.495)}))
  soft(I[165], "Speed", NumberRange.new(2.9216, 7.3041))
  I[165].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[165], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[165], "ZOffset", -1)
  I[165].Rate = 0
  I[165].Parent = I[157]
  I[166] = Instance.new("Part"); I[166].Name = "Clang2Sky"
  I[166]:SetAttribute("SimPath", "Clang2Sky")
  soft(I[166], "CFrame", CFrame.new(2.944, 3.2, 1.7, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[166], "Size", Vector3.new(1, 1, 1))
  soft(I[166], "Transparency", 1)
  I[166].Anchored = true; I[166].CanCollide = false; I[166].CanQuery = false; I[166].CanTouch = false; I[166].CastShadow = false
  I[166].Parent = folder
  I[167] = Instance.new("Attachment"); I[167].Name = "A"
  I[167]:SetAttribute("SimPath", "Clang2Sky.A")
  soft(I[167], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[167].Parent = I[166]
  I[168] = Instance.new("ParticleEmitter"); I[168].Name = "Up"
  I[168]:SetAttribute("SimPath", "Clang2Sky.A.Up")
  soft(I[168], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[168], "Brightness", 4)
  soft(I[168], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[168], "Drag", 1.623)
  soft(I[168], "Enabled", true)
  soft(I[168], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[168], "LightEmission", 1)
  soft(I[168], "LightInfluence", 0)
  soft(I[168], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[168], "Rate", 0)
  soft(I[168], "Rotation", NumberRange.new(90, 90))
  soft(I[168], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.792, 0.4), NumberSequenceKeypoint.new(0.4, 0.495, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[168], "Speed", NumberRange.new(16.556, 36.0336))
  soft(I[168], "SpreadAngle", Vector2.new(40, 40))
  soft(I[168], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[168].Texture = tex(assets, "sim:spark_needle")
  soft(I[168], "ZOffset", 1)
  I[168].Rate = 0
  I[168].Parent = I[167]
  I[169] = Instance.new("ParticleEmitter"); I[169].Name = "Drops"
  I[169]:SetAttribute("SimPath", "Clang2Sky.A.Drops")
  soft(I[169], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[169], "Brightness", 9)
  soft(I[169], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[169], "Drag", 0.738)
  soft(I[169], "Enabled", true)
  soft(I[169], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[169], "LightEmission", 1)
  soft(I[169], "LightInfluence", 0)
  soft(I[169], "Rate", 0)
  soft(I[169], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[169], "Speed", NumberRange.new(7.791, 22.3992))
  soft(I[169], "SpreadAngle", Vector2.new(65, 65))
  I[169].Texture = tex(assets, "sim:glow_soft")
  I[169].Rate = 0
  I[169].Parent = I[167]
  I[170] = Instance.new("Part"); I[170].Name = "Lock2"
  I[170]:SetAttribute("SimPath", "Lock2")
  soft(I[170], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[170], "Size", Vector3.new(2.64, 0.1, 2.64))
  soft(I[170], "Transparency", 1)
  I[170].Anchored = true; I[170].CanCollide = false; I[170].CanQuery = false; I[170].CanTouch = false; I[170].CastShadow = false
  I[170].Parent = folder
  I[171] = Instance.new("Attachment"); I[171].Name = "A"
  I[171]:SetAttribute("SimPath", "Lock2.A")
  soft(I[171], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[171].Parent = I[170]
  I[172] = Instance.new("ParticleEmitter"); I[172].Name = "Ring0"
  I[172]:SetAttribute("SimPath", "Lock2.A.Ring0")
  soft(I[172], "Brightness", 5)
  soft(I[172], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[172], "Enabled", true)
  soft(I[172], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[172], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[172], "FlipbookBlendFrames", false)
  soft(I[172], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[172], "LightEmission", 0.2)
  soft(I[172], "LightInfluence", 0)
  soft(I[172], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[172], "Rate", 0)
  soft(I[172], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.2, 0), NumberSequenceKeypoint.new(1, 11, 0)}))
  soft(I[172], "Speed", NumberRange.new(0.0074, 0.0074))
  I[172].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[172], "ZOffset", 0.3)
  I[172].Rate = 0
  I[172].Parent = I[171]
  I[173] = Instance.new("ParticleEmitter"); I[173].Name = "Race"
  I[173]:SetAttribute("SimPath", "Lock2.Race")
  soft(I[173], "Brightness", 4)
  soft(I[173], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[173], "Drag", 3.689)
  soft(I[173], "Enabled", true)
  soft(I[173], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[173], "LightEmission", 0.6)
  soft(I[173], "LightInfluence", 0)
  soft(I[173], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[173], "Rate", 0)
  soft(I[173], "Rotation", NumberRange.new(90, 90))
  soft(I[173], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[173], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[173], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.408, 0.528), NumberSequenceKeypoint.new(0.5, 1.056, 0.352), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[173], "Speed", NumberRange.new(19.4776, 42.8507))
  soft(I[173], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[173].Texture = tex(assets, "sim:spark_needle")
  I[173].Rate = 0
  I[173].Parent = I[170]
  I[174] = Instance.new("Part"); I[174].Name = "Lock2Dust"
  I[174]:SetAttribute("SimPath", "Lock2Dust")
  soft(I[174], "CFrame", CFrame.new(0, 2.38, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[174], "Size", Vector3.new(3.52, 0.5, 3.52))
  soft(I[174], "Transparency", 1)
  I[174].Anchored = true; I[174].CanCollide = false; I[174].CanQuery = false; I[174].CanTouch = false; I[174].CastShadow = false
  I[174].Parent = folder
  I[175] = Instance.new("ParticleEmitter"); I[175].Name = "Puffs"
  I[175]:SetAttribute("SimPath", "Lock2Dust.Puffs")
  soft(I[175], "Brightness", 4)
  soft(I[175], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[175], "Drag", 2.213)
  soft(I[175], "Enabled", true)
  soft(I[175], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[175], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[175], "FlipbookBlendFrames", false)
  soft(I[175], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[175], "LightInfluence", 0.2)
  soft(I[175], "Rate", 0)
  soft(I[175], "Rotation", NumberRange.new(0, 360))
  soft(I[175], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[175], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[175], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.616, 0.176), NumberSequenceKeypoint.new(1, 1.672, 0.352)}))
  soft(I[175], "Speed", NumberRange.new(9.0895, 18.1791))
  I[175].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[175], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[175].Rate = 0
  I[175].Parent = I[174]
  I[176] = meshPart(assets, "sim:dome"); I[176].Name = "Lock2Dome"
  I[176]:SetAttribute("SimPath", "Lock2Dome")
  soft(I[176], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[176], "Size", Vector3.new(2, 1, 2))
  soft(I[176], "Color", Color3.new(1, 1, 1))
  soft(I[176], "Material", Enum.Material.SmoothPlastic)
  soft(I[176], "Transparency", 1)
  pcall(function() I[176].DoubleSided = true end)
  I[176].Anchored = true; I[176].CanCollide = false; I[176].CanQuery = false; I[176].CanTouch = false; I[176].CastShadow = false
  I[176].Parent = folder
  I[177] = Instance.new("SurfaceAppearance"); I[177].Name = "Look"
  I[177]:SetAttribute("SimPath", "Lock2Dome.Look")
  soft(I[177], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[177], "Color", Color3.new(1, 0.62, 0.12))
  I[177].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[177], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[177], "EmissiveStrength", 2.5)
  soft(I[177], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[177].Parent = I[176]
  I[178] = meshPart(assets, "sim:dome"); I[178].Name = "Lock2Shell"
  I[178]:SetAttribute("SimPath", "Lock2Shell")
  soft(I[178], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[178], "Size", Vector3.new(2, 1, 2))
  soft(I[178], "Color", Color3.new(0.75, 0.2, 0.01))
  soft(I[178], "Material", Enum.Material.Neon)
  soft(I[178], "Transparency", 1)
  pcall(function() I[178].DoubleSided = true end)
  I[178].Anchored = true; I[178].CanCollide = false; I[178].CanQuery = false; I[178].CanTouch = false; I[178].CastShadow = false
  I[178].Parent = folder
  I[179] = Instance.new("Part"); I[179].Name = "Lamp2"
  I[179]:SetAttribute("SimPath", "Lamp2")
  soft(I[179], "CFrame", CFrame.new(2.944, 3.2, 1.7, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[179], "Size", Vector3.new(1, 1, 1))
  soft(I[179], "Transparency", 1)
  I[179].Anchored = true; I[179].CanCollide = false; I[179].CanQuery = false; I[179].CanTouch = false; I[179].CastShadow = false
  I[179].Parent = folder
  I[180] = Instance.new("PointLight"); I[180].Name = "L"
  I[180]:SetAttribute("SimPath", "Lamp2.L")
  soft(I[180], "Brightness", 0)
  soft(I[180], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[180], "Enabled", true)
  soft(I[180], "Range", 20)
  I[180].Parent = I[179]
  I[181] = meshPart(assets, "sim:of_hoop"); I[181].Name = "Hoop0"
  I[181]:SetAttribute("SimPath", "Hoop0")
  soft(I[181], "CFrame", CFrame.new(0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[181], "Size", Vector3.new(16, 0.1, 16))
  soft(I[181], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[181], "Material", Enum.Material.Neon)
  soft(I[181], "Transparency", 1)
  pcall(function() I[181].DoubleSided = true end)
  I[181].Anchored = true; I[181].CanCollide = false; I[181].CanQuery = false; I[181].CanTouch = false; I[181].CastShadow = false
  I[181].Parent = folder
  I[182] = Instance.new("Part"); I[182].Name = "Run0"
  I[182]:SetAttribute("SimPath", "Run0")
  soft(I[182], "CFrame", CFrame.new(4.1, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[182], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[182], "Transparency", 1)
  I[182].Anchored = true; I[182].CanCollide = false; I[182].CanQuery = false; I[182].CanTouch = false; I[182].CastShadow = false
  I[182].Parent = folder
  I[183] = Instance.new("Attachment"); I[183].Name = "T0"
  I[183]:SetAttribute("SimPath", "Run0.T0")
  soft(I[183], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[183].Parent = I[182]
  I[184] = Instance.new("Attachment"); I[184].Name = "T1"
  I[184]:SetAttribute("SimPath", "Run0.T1")
  soft(I[184], "CFrame", CFrame.new(0, -0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[184].Parent = I[182]
  I[185] = Instance.new("Trail"); I[185].Name = "Trail"
  I[185]:SetAttribute("SimPath", "Run0.Trail")
  soft(I[185], "Brightness", 4)
  soft(I[185], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[185], "Enabled", true)
  soft(I[185], "FaceCamera", true)
  soft(I[185], "Lifetime", 0.398)
  soft(I[185], "LightEmission", 0.3)
  soft(I[185], "LightInfluence", 0)
  soft(I[185], "MinLength", 0.05)
  I[185].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[185], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[185], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[185].Parent = I[182]
  I[186] = Instance.new("Attachment"); I[186].Name = "H"
  I[186]:SetAttribute("SimPath", "Run0.H")
  soft(I[186], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[186].Parent = I[182]
  I[187] = Instance.new("ParticleEmitter"); I[187].Name = "Head"
  I[187]:SetAttribute("SimPath", "Run0.H.Head")
  soft(I[187], "Brightness", 3)
  soft(I[187], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[187], "Enabled", true)
  soft(I[187], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[187], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[187], "FlipbookStartRandom", true)
  soft(I[187], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[187], "LightEmission", 1)
  soft(I[187], "LightInfluence", 0)
  soft(I[187], "LockedToPart", true)
  soft(I[187], "Rate", 0)
  soft(I[187], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.375, 0), NumberSequenceKeypoint.new(1, 0.275, 0)}))
  soft(I[187], "Speed", NumberRange.new(0, 0))
  I[187].Texture = tex(assets, "sim:impact_star4_2x2")
  I[187].Rate = 0
  I[187].Parent = I[186]
  I[188] = meshPart(assets, "sim:of_hoop"); I[188].Name = "Hoop1"
  I[188]:SetAttribute("SimPath", "Hoop1")
  soft(I[188], "CFrame", CFrame.new(0, 3.1, 0, 0.9925, -0.1219, 0, 0.1182, 0.9631, -0.2419, 0.0295, 0.2401, 0.9703))
  soft(I[188], "Size", Vector3.new(16, 0.1, 16))
  soft(I[188], "Color", Color3.new(0.12, 0.8, 0.72))
  soft(I[188], "Material", Enum.Material.Neon)
  soft(I[188], "Transparency", 1)
  pcall(function() I[188].DoubleSided = true end)
  I[188].Anchored = true; I[188].CanCollide = false; I[188].CanQuery = false; I[188].CanTouch = false; I[188].CastShadow = false
  I[188].Parent = folder
  I[189] = Instance.new("Part"); I[189].Name = "Run1"
  I[189]:SetAttribute("SimPath", "Run1")
  soft(I[189], "CFrame", CFrame.new(-2.2, 2.832, 3.811, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[189], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[189], "Transparency", 1)
  I[189].Anchored = true; I[189].CanCollide = false; I[189].CanQuery = false; I[189].CanTouch = false; I[189].CastShadow = false
  I[189].Parent = folder
  I[190] = Instance.new("Attachment"); I[190].Name = "T0"
  I[190]:SetAttribute("SimPath", "Run1.T0")
  soft(I[190], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[190].Parent = I[189]
  I[191] = Instance.new("Attachment"); I[191].Name = "T1"
  I[191]:SetAttribute("SimPath", "Run1.T1")
  soft(I[191], "CFrame", CFrame.new(0, -0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[191].Parent = I[189]
  I[192] = Instance.new("Trail"); I[192].Name = "Trail"
  I[192]:SetAttribute("SimPath", "Run1.Trail")
  soft(I[192], "Brightness", 4)
  soft(I[192], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.8, 0.72))}))
  soft(I[192], "Enabled", true)
  soft(I[192], "FaceCamera", true)
  soft(I[192], "Lifetime", 0.398)
  soft(I[192], "LightEmission", 0.3)
  soft(I[192], "LightInfluence", 0)
  soft(I[192], "MinLength", 0.05)
  I[192].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[192], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[192], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[192].Parent = I[189]
  I[193] = Instance.new("Attachment"); I[193].Name = "H"
  I[193]:SetAttribute("SimPath", "Run1.H")
  soft(I[193], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[193].Parent = I[189]
  I[194] = Instance.new("ParticleEmitter"); I[194].Name = "Head"
  I[194]:SetAttribute("SimPath", "Run1.H.Head")
  soft(I[194], "Brightness", 3)
  soft(I[194], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[194], "Enabled", true)
  soft(I[194], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[194], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[194], "FlipbookStartRandom", true)
  soft(I[194], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[194], "LightEmission", 1)
  soft(I[194], "LightInfluence", 0)
  soft(I[194], "LockedToPart", true)
  soft(I[194], "Rate", 0)
  soft(I[194], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.375, 0), NumberSequenceKeypoint.new(1, 0.275, 0)}))
  soft(I[194], "Speed", NumberRange.new(0, 0))
  I[194].Texture = tex(assets, "sim:impact_star4_2x2")
  I[194].Rate = 0
  I[194].Parent = I[193]
  I[195] = meshPart(assets, "sim:of_hoop"); I[195].Name = "Hoop2"
  I[195]:SetAttribute("SimPath", "Hoop2")
  soft(I[195], "CFrame", CFrame.new(0, 5.2, 0, 0.9962, 0.0872, 0, -0.0858, 0.9811, 0.1736, 0.0151, -0.173, 0.9848))
  soft(I[195], "Size", Vector3.new(16, 0.1, 16))
  soft(I[195], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[195], "Material", Enum.Material.Neon)
  soft(I[195], "Transparency", 1)
  pcall(function() I[195].DoubleSided = true end)
  I[195].Anchored = true; I[195].CanCollide = false; I[195].CanQuery = false; I[195].CanTouch = false; I[195].CastShadow = false
  I[195].Parent = folder
  I[196] = Instance.new("Part"); I[196].Name = "Run2"
  I[196]:SetAttribute("SimPath", "Run2")
  soft(I[196], "CFrame", CFrame.new(-2.05, 5.379, -3.551, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[196], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[196], "Transparency", 1)
  I[196].Anchored = true; I[196].CanCollide = false; I[196].CanQuery = false; I[196].CanTouch = false; I[196].CastShadow = false
  I[196].Parent = folder
  I[197] = Instance.new("Attachment"); I[197].Name = "T0"
  I[197]:SetAttribute("SimPath", "Run2.T0")
  soft(I[197], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[197].Parent = I[196]
  I[198] = Instance.new("Attachment"); I[198].Name = "T1"
  I[198]:SetAttribute("SimPath", "Run2.T1")
  soft(I[198], "CFrame", CFrame.new(0, -0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[198].Parent = I[196]
  I[199] = Instance.new("Trail"); I[199].Name = "Trail"
  I[199]:SetAttribute("SimPath", "Run2.Trail")
  soft(I[199], "Brightness", 4)
  soft(I[199], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[199], "Enabled", true)
  soft(I[199], "FaceCamera", true)
  soft(I[199], "Lifetime", 0.398)
  soft(I[199], "LightEmission", 0.3)
  soft(I[199], "LightInfluence", 0)
  soft(I[199], "MinLength", 0.05)
  I[199].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[199], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[199], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[199].Parent = I[196]
  I[200] = Instance.new("Attachment"); I[200].Name = "H"
  I[200]:SetAttribute("SimPath", "Run2.H")
  soft(I[200], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[200].Parent = I[196]
  I[201] = Instance.new("ParticleEmitter"); I[201].Name = "Head"
  I[201]:SetAttribute("SimPath", "Run2.H.Head")
  soft(I[201], "Brightness", 3)
  soft(I[201], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[201], "Enabled", true)
  soft(I[201], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[201], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[201], "FlipbookStartRandom", true)
  soft(I[201], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[201], "LightEmission", 1)
  soft(I[201], "LightInfluence", 0)
  soft(I[201], "LockedToPart", true)
  soft(I[201], "Rate", 0)
  soft(I[201], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.375, 0), NumberSequenceKeypoint.new(1, 0.275, 0)}))
  soft(I[201], "Speed", NumberRange.new(0, 0))
  I[201].Texture = tex(assets, "sim:impact_star4_2x2")
  I[201].Rate = 0
  I[201].Parent = I[200]
  I[202] = meshPart(assets, "sim:dome"); I[202].Name = "Skin"
  I[202]:SetAttribute("SimPath", "Skin")
  soft(I[202], "CFrame", CFrame.new(0, 3.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[202], "Size", Vector3.new(10.4, 7.4, 10.4))
  soft(I[202], "Color", Color3.new(1, 1, 1))
  soft(I[202], "Material", Enum.Material.SmoothPlastic)
  soft(I[202], "Transparency", 1)
  pcall(function() I[202].DoubleSided = true end)
  I[202].Anchored = true; I[202].CanCollide = false; I[202].CanQuery = false; I[202].CanTouch = false; I[202].CastShadow = false
  I[202].Parent = folder
  I[203] = Instance.new("SurfaceAppearance"); I[203].Name = "Look"
  I[203]:SetAttribute("SimPath", "Skin.Look")
  soft(I[203], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[203], "Color", Color3.new(0.12, 0.8, 0.72))
  I[203].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[203], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[203], "EmissiveStrength", 1.6)
  soft(I[203], "EmissiveTint", Color3.new(0.12, 0.8, 0.72))
  I[203].Parent = I[202]
  I[204] = Instance.new("Part"); I[204].Name = "Twist0"
  I[204]:SetAttribute("SimPath", "Twist0")
  soft(I[204], "CFrame", CFrame.new(4.8, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[204], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[204], "Transparency", 1)
  I[204].Anchored = true; I[204].CanCollide = false; I[204].CanQuery = false; I[204].CanTouch = false; I[204].CastShadow = false
  I[204].Parent = folder
  I[205] = Instance.new("Attachment"); I[205].Name = "T0"
  I[205]:SetAttribute("SimPath", "Twist0.T0")
  soft(I[205], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[205].Parent = I[204]
  I[206] = Instance.new("Attachment"); I[206].Name = "T1"
  I[206]:SetAttribute("SimPath", "Twist0.T1")
  soft(I[206], "CFrame", CFrame.new(0, -0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[206].Parent = I[204]
  I[207] = Instance.new("Trail"); I[207].Name = "Trail"
  I[207]:SetAttribute("SimPath", "Twist0.Trail")
  soft(I[207], "Brightness", 4)
  soft(I[207], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[207], "Enabled", true)
  soft(I[207], "FaceCamera", true)
  soft(I[207], "Lifetime", 0.465)
  soft(I[207], "LightEmission", 0.3)
  soft(I[207], "LightInfluence", 0)
  soft(I[207], "MinLength", 0.05)
  I[207].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[207], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[207], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[207].Parent = I[204]
  I[208] = Instance.new("Part"); I[208].Name = "Twist1"
  I[208]:SetAttribute("SimPath", "Twist1")
  soft(I[208], "CFrame", CFrame.new(0, 0.4, 4.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[208], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[208], "Transparency", 1)
  I[208].Anchored = true; I[208].CanCollide = false; I[208].CanQuery = false; I[208].CanTouch = false; I[208].CastShadow = false
  I[208].Parent = folder
  I[209] = Instance.new("Attachment"); I[209].Name = "T0"
  I[209]:SetAttribute("SimPath", "Twist1.T0")
  soft(I[209], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[209].Parent = I[208]
  I[210] = Instance.new("Attachment"); I[210].Name = "T1"
  I[210]:SetAttribute("SimPath", "Twist1.T1")
  soft(I[210], "CFrame", CFrame.new(0, -0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[210].Parent = I[208]
  I[211] = Instance.new("Trail"); I[211].Name = "Trail"
  I[211]:SetAttribute("SimPath", "Twist1.Trail")
  soft(I[211], "Brightness", 4)
  soft(I[211], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[211], "Enabled", true)
  soft(I[211], "FaceCamera", true)
  soft(I[211], "Lifetime", 0.465)
  soft(I[211], "LightEmission", 0.3)
  soft(I[211], "LightInfluence", 0)
  soft(I[211], "MinLength", 0.05)
  I[211].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[211], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[211], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[211].Parent = I[208]
  I[212] = Instance.new("Part"); I[212].Name = "Twist2"
  I[212]:SetAttribute("SimPath", "Twist2")
  soft(I[212], "CFrame", CFrame.new(-4.8, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[212], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[212], "Transparency", 1)
  I[212].Anchored = true; I[212].CanCollide = false; I[212].CanQuery = false; I[212].CanTouch = false; I[212].CastShadow = false
  I[212].Parent = folder
  I[213] = Instance.new("Attachment"); I[213].Name = "T0"
  I[213]:SetAttribute("SimPath", "Twist2.T0")
  soft(I[213], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[213].Parent = I[212]
  I[214] = Instance.new("Attachment"); I[214].Name = "T1"
  I[214]:SetAttribute("SimPath", "Twist2.T1")
  soft(I[214], "CFrame", CFrame.new(0, -0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[214].Parent = I[212]
  I[215] = Instance.new("Trail"); I[215].Name = "Trail"
  I[215]:SetAttribute("SimPath", "Twist2.Trail")
  soft(I[215], "Brightness", 4)
  soft(I[215], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[215], "Enabled", true)
  soft(I[215], "FaceCamera", true)
  soft(I[215], "Lifetime", 0.465)
  soft(I[215], "LightEmission", 0.3)
  soft(I[215], "LightInfluence", 0)
  soft(I[215], "MinLength", 0.05)
  I[215].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[215], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[215], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[215].Parent = I[212]
  I[216] = Instance.new("Part"); I[216].Name = "Twist3"
  I[216]:SetAttribute("SimPath", "Twist3")
  soft(I[216], "CFrame", CFrame.new(0, 0.4, -4.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[216], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[216], "Transparency", 1)
  I[216].Anchored = true; I[216].CanCollide = false; I[216].CanQuery = false; I[216].CanTouch = false; I[216].CastShadow = false
  I[216].Parent = folder
  I[217] = Instance.new("Attachment"); I[217].Name = "T0"
  I[217]:SetAttribute("SimPath", "Twist3.T0")
  soft(I[217], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[217].Parent = I[216]
  I[218] = Instance.new("Attachment"); I[218].Name = "T1"
  I[218]:SetAttribute("SimPath", "Twist3.T1")
  soft(I[218], "CFrame", CFrame.new(0, -0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[218].Parent = I[216]
  I[219] = Instance.new("Trail"); I[219].Name = "Trail"
  I[219]:SetAttribute("SimPath", "Twist3.Trail")
  soft(I[219], "Brightness", 4)
  soft(I[219], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[219], "Enabled", true)
  soft(I[219], "FaceCamera", true)
  soft(I[219], "Lifetime", 0.465)
  soft(I[219], "LightEmission", 0.3)
  soft(I[219], "LightInfluence", 0)
  soft(I[219], "MinLength", 0.05)
  I[219].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[219], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[219], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[219].Parent = I[216]
  I[220] = Instance.new("Part"); I[220].Name = "Late0"
  I[220]:SetAttribute("SimPath", "Late0")
  soft(I[220], "CFrame", CFrame.new(1, 1.2, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[220], "Size", Vector3.new(9, 2.4, 9))
  soft(I[220], "Transparency", 1)
  I[220].Anchored = true; I[220].CanCollide = false; I[220].CanQuery = false; I[220].CanTouch = false; I[220].CastShadow = false
  I[220].Parent = folder
  I[221] = Instance.new("ParticleEmitter"); I[221].Name = "Mote"
  I[221]:SetAttribute("SimPath", "Late0.Mote")
  soft(I[221], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[221], "Brightness", 6)
  soft(I[221], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[221], "Drag", 0.6)
  soft(I[221], "Enabled", true)
  soft(I[221], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[221], "LightEmission", 1)
  soft(I[221], "LightInfluence", 0)
  soft(I[221], "Rate", 0)
  soft(I[221], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[221], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.21, 0.08), NumberSequenceKeypoint.new(0.7, 0.15, 0.06), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[221], "Speed", NumberRange.new(0.4, 1.6))
  I[221].Texture = tex(assets, "sim:glow_soft")
  I[221].Rate = 0
  I[221].Parent = I[220]
  I[222] = Instance.new("ParticleEmitter"); I[222].Name = "Wink"
  I[222]:SetAttribute("SimPath", "Late0.Wink")
  soft(I[222], "Brightness", 4)
  soft(I[222], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[222], "Enabled", true)
  soft(I[222], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[222], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[222], "FlipbookStartRandom", true)
  soft(I[222], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[222], "LightEmission", 0.9)
  soft(I[222], "LightInfluence", 0)
  soft(I[222], "Rate", 0)
  soft(I[222], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[222], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[222], "Speed", NumberRange.new(0.1, 0.1))
  I[222].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[222], "ZOffset", 2)
  I[222].Rate = 0
  I[222].Parent = I[220]
  I[223] = Instance.new("Part"); I[223].Name = "Late0Floor"
  I[223]:SetAttribute("SimPath", "Late0Floor")
  soft(I[223], "CFrame", CFrame.new(1, 0.4, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[223], "Size", Vector3.new(1, 1, 1))
  soft(I[223], "Transparency", 1)
  I[223].Anchored = true; I[223].CanCollide = false; I[223].CanQuery = false; I[223].CanTouch = false; I[223].CastShadow = false
  I[223].Parent = folder
  I[224] = Instance.new("Attachment"); I[224].Name = "A"
  I[224]:SetAttribute("SimPath", "Late0Floor.A")
  soft(I[224], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[224].Parent = I[223]
  I[225] = Instance.new("ParticleEmitter"); I[225].Name = "Ring"
  I[225]:SetAttribute("SimPath", "Late0Floor.A.Ring")
  soft(I[225], "Brightness", 4)
  soft(I[225], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[225], "Enabled", true)
  soft(I[225], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[225], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[225], "FlipbookBlendFrames", false)
  soft(I[225], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[225], "LightEmission", 0.4)
  soft(I[225], "LightInfluence", 0)
  soft(I[225], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[225], "Rate", 0)
  soft(I[225], "Rotation", NumberRange.new(0, 360))
  soft(I[225], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(0.4, 8.5, 0), NumberSequenceKeypoint.new(1, 12, 0)}))
  soft(I[225], "Speed", NumberRange.new(0.01, 0.01))
  I[225].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[225], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[225].Rate = 0
  I[225].Parent = I[224]
  I[226] = Instance.new("ParticleEmitter"); I[226].Name = "Pool"
  I[226]:SetAttribute("SimPath", "Late0Floor.A.Pool")
  soft(I[226], "Brightness", 2)
  soft(I[226], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[226], "Enabled", true)
  soft(I[226], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[226], "LightEmission", 0.8)
  soft(I[226], "LightInfluence", 0)
  soft(I[226], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[226], "Rate", 0)
  soft(I[226], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6, 0), NumberSequenceKeypoint.new(1, 8.5, 0)}))
  soft(I[226], "Speed", NumberRange.new(0.01, 0.01))
  I[226].Texture = tex(assets, "sim:glow_falloff")
  soft(I[226], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[226].Rate = 0
  I[226].Parent = I[224]
  I[227] = Instance.new("Part"); I[227].Name = "Late1"
  I[227]:SetAttribute("SimPath", "Late1")
  soft(I[227], "CFrame", CFrame.new(0, 1.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[227], "Size", Vector3.new(9, 2.4, 9))
  soft(I[227], "Transparency", 1)
  I[227].Anchored = true; I[227].CanCollide = false; I[227].CanQuery = false; I[227].CanTouch = false; I[227].CastShadow = false
  I[227].Parent = folder
  I[228] = Instance.new("ParticleEmitter"); I[228].Name = "Mote"
  I[228]:SetAttribute("SimPath", "Late1.Mote")
  soft(I[228], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[228], "Brightness", 6)
  soft(I[228], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[228], "Drag", 0.6)
  soft(I[228], "Enabled", true)
  soft(I[228], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[228], "LightEmission", 1)
  soft(I[228], "LightInfluence", 0)
  soft(I[228], "Rate", 0)
  soft(I[228], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[228], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.21, 0.08), NumberSequenceKeypoint.new(0.7, 0.15, 0.06), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[228], "Speed", NumberRange.new(0.4, 1.6))
  I[228].Texture = tex(assets, "sim:glow_soft")
  I[228].Rate = 0
  I[228].Parent = I[227]
  I[229] = Instance.new("ParticleEmitter"); I[229].Name = "Wink"
  I[229]:SetAttribute("SimPath", "Late1.Wink")
  soft(I[229], "Brightness", 4)
  soft(I[229], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[229], "Enabled", true)
  soft(I[229], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[229], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[229], "FlipbookStartRandom", true)
  soft(I[229], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[229], "LightEmission", 0.9)
  soft(I[229], "LightInfluence", 0)
  soft(I[229], "Rate", 0)
  soft(I[229], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[229], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[229], "Speed", NumberRange.new(0.1, 0.1))
  I[229].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[229], "ZOffset", 2)
  I[229].Rate = 0
  I[229].Parent = I[227]
  I[230] = Instance.new("Part"); I[230].Name = "Late1Floor"
  I[230]:SetAttribute("SimPath", "Late1Floor")
  soft(I[230], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[230], "Size", Vector3.new(1, 1, 1))
  soft(I[230], "Transparency", 1)
  I[230].Anchored = true; I[230].CanCollide = false; I[230].CanQuery = false; I[230].CanTouch = false; I[230].CastShadow = false
  I[230].Parent = folder
  I[231] = Instance.new("Attachment"); I[231].Name = "A"
  I[231]:SetAttribute("SimPath", "Late1Floor.A")
  soft(I[231], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[231].Parent = I[230]
  I[232] = Instance.new("ParticleEmitter"); I[232].Name = "Ring"
  I[232]:SetAttribute("SimPath", "Late1Floor.A.Ring")
  soft(I[232], "Brightness", 4)
  soft(I[232], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[232], "Enabled", true)
  soft(I[232], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[232], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[232], "FlipbookBlendFrames", false)
  soft(I[232], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[232], "LightEmission", 0.4)
  soft(I[232], "LightInfluence", 0)
  soft(I[232], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[232], "Rate", 0)
  soft(I[232], "Rotation", NumberRange.new(0, 360))
  soft(I[232], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(0.4, 8.5, 0), NumberSequenceKeypoint.new(1, 12, 0)}))
  soft(I[232], "Speed", NumberRange.new(0.01, 0.01))
  I[232].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[232], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[232].Rate = 0
  I[232].Parent = I[231]
  I[233] = Instance.new("ParticleEmitter"); I[233].Name = "Pool"
  I[233]:SetAttribute("SimPath", "Late1Floor.A.Pool")
  soft(I[233], "Brightness", 2)
  soft(I[233], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[233], "Enabled", true)
  soft(I[233], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[233], "LightEmission", 0.8)
  soft(I[233], "LightInfluence", 0)
  soft(I[233], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[233], "Rate", 0)
  soft(I[233], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6, 0), NumberSequenceKeypoint.new(1, 8.5, 0)}))
  soft(I[233], "Speed", NumberRange.new(0.01, 0.01))
  I[233].Texture = tex(assets, "sim:glow_falloff")
  soft(I[233], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[233].Rate = 0
  I[233].Parent = I[231]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Run0.T0" then I[185].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Run0.T1" then I[185].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Run1.T0" then I[192].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Run1.T1" then I[192].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Run2.T0" then I[199].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Run2.T1" then I[199].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T0" then I[207].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T1" then I[207].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T0" then I[211].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T1" then I[211].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T0" then I[215].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T1" then I[215].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T0" then I[219].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T1" then I[219].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(10, 7.6, -14.5), Vector3.new(0, 3, -0.6)); cam.FieldOfView = 54 end
  task.delay(0.8884, function() local x = find(h, "Hit.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8884, function() local x = find(h, "Hit.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8884, function() local x = find(h, "Hit.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8884, function() local x = find(h, "Hit.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8884, function() local x = find(h, "Hit.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8884, function() local x = find(h, "HitSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8884, function() local x = find(h, "HitSky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8884, function() local x = find(h, "Floor.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8884, function() local x = find(h, "Floor.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8884, function() local x = find(h, "FloorDome"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(0.8884, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(20, 7.2, 20)}):Play() end)
  task.delay(0.8884, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1, 3.65, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1, 3.65, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.8884, function() local x = find(h, "FloorShell"); if not x then return end; x.Transparency = 0.86 end)
  task.delay(0.8884, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(18.4, 6.624, 18.4)}):Play() end)
  task.delay(0.8884, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1, 3.362, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1, 3.362, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.8884, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.1 end)
  task.delay(0.9019, function() local x = find(h, "Hit.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9019, function() local x = find(h, "ScarCrack0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9019, function() local x = find(h, "ScarCrack0"); TweenService:Create(x, TweenInfo.new(0.162, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(13, 0.05, 13)}):Play() end)
  task.delay(0.9019, function() local x = find(h, "ScarCrack1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9019, function() local x = find(h, "ScarCrack1"); TweenService:Create(x, TweenInfo.new(0.2295, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(9.36, 0.05, 9.36)}):Play() end)
  task.delay(0.9019, function() local x = find(h, "ScarCrack2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9019, function() local x = find(h, "ScarCrack2"); TweenService:Create(x, TweenInfo.new(0.309, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(6.5, 0.05, 6.5)}):Play() end)
  task.delay(0.9019, function() local x = find(h, "ScarCrack3"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(0.9019, function() local x = find(h, "ScarCrack3"); TweenService:Create(x, TweenInfo.new(0.3965, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(12.35, 0.05, 12.35)}):Play() end)
  task.delay(0.9108, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(0.9154, function() local x = find(h, "FloorDust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9154, function() local x = find(h, "ScarChip0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() toss(h, "ScarChip0", Vector3.new(-10.69, 23.8, 1.91), Vector3.new(-5.499, -3.988, 5.969)) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() toss(h, "ScarChip1", Vector3.new(7.38, 23.91, -9.41), Vector3.new(-0.369, -5.734, 6.068)) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() toss(h, "ScarChip2", Vector3.new(-3.28, 37.88, -7.09), Vector3.new(-6.378, -6.335, 1.764)) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip3"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() toss(h, "ScarChip3", Vector3.new(-9.89, 32.29, -7.76), Vector3.new(5.645, -5.571, -6.121)) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip4"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() toss(h, "ScarChip4", Vector3.new(3.5, 20.4, 11.97), Vector3.new(-2.946, 6.507, 3.843)) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip5"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9154, function() toss(h, "ScarChip5", Vector3.new(-5.74, 23.73, -3.22), Vector3.new(3.962, -1.917, -2.927)) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.9154, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(0.9154, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.9384, function() local x = find(h, "Late0Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9559, function() local x = find(h, "Dial0"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.9559, function() local x = find(h, "Dial0"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.395, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(15, 0.05, 15)}):Play() end)
  task.delay(0.9559, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(88.889 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(0.9604, function() local x = find(h, "Plate0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9604, function() local x = find(h, "Plate0Glow"); if not x then return end; x.Transparency = 0.95 end)
  task.delay(0.9604, function() local x = find(h, "Plate0"); TweenService:Create(x, TweenInfo.new(0.2913, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3, -6.2, 1, 0, 0, 0, 0.9781, -0.2079, 0, 0.2079, 0.9781) or CFrame.new(0, 3, -6.2, 1, 0, 0, 0, 0.9781, -0.2079, 0, 0.2079, 0.9781)}):Play() end)
  task.delay(0.9604, function() local x = find(h, "Plate0Glow"); TweenService:Create(x, TweenInfo.new(0.2913, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3, -6.2, 1, 0, 0, 0, 0.9781, -0.2079, 0, 0.2079, 0.9781) or CFrame.new(0, 3, -6.2, 1, 0, 0, 0, 0.9781, -0.2079, 0, 0.2079, 0.9781)}):Play() end)
  task.delay(0.9604, function() local x = find(h, "Frame0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9604, function() local x = find(h, "Frame0Glow"); if not x then return end; x.Transparency = 0.93 end)
  task.delay(0.9604, function() local x = find(h, "Frame0"); TweenService:Create(x, TweenInfo.new(0.2913, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3, -6.2, 1, 0, 0, 0, 0.9781, -0.2079, 0, 0.2079, 0.9781) or CFrame.new(0, 3, -6.2, 1, 0, 0, 0, 0.9781, -0.2079, 0, 0.2079, 0.9781)}):Play() end)
  task.delay(0.9604, function() local x = find(h, "Frame0Glow"); TweenService:Create(x, TweenInfo.new(0.2913, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3, -6.2, 1, 0, 0, 0, 0.9781, -0.2079, 0, 0.2079, 0.9781) or CFrame.new(0, 3, -6.2, 1, 0, 0, 0, 0.9781, -0.2079, 0, 0.2079, 0.9781)}):Play() end)
  task.delay(0.9604, function() local x = find(h, "Rise0.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9604, function() local x = find(h, "Rise0.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9604, function() local x = find(h, "Clod0x0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9604, function() toss(h, "Clod0x0", Vector3.new(6.62, 22.03, -8.34), Vector3.new(-1.487, 3.114, 6.909)) end)
  task.delay(0.9604, function() local x = find(h, "Clod0x1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9604, function() toss(h, "Clod0x1", Vector3.new(1.69, 16.33, -10.35), Vector3.new(-2.441, -5.073, 0.143)) end)
  task.delay(0.9604, function() local x = find(h, "Clod0x2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9604, function() toss(h, "Clod0x2", Vector3.new(1.63, 26.56, 13.6), Vector3.new(3.004, -0.539, 0.424)) end)
  task.delay(0.9604, function() local x = find(h, "Clod0x3"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9604, function() toss(h, "Clod0x3", Vector3.new(9.76, 20.55, -1.62), Vector3.new(2.787, -4.663, 5.696)) end)
  task.delay(0.9604, function() local x = find(h, "Clod0x4"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9604, function() toss(h, "Clod0x4", Vector3.new(-9.74, 24.73, 2.64), Vector3.new(-5.929, 4.474, 3.155)) end)
  task.delay(0.9694, function() local x = find(h, "Hit.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9694, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.504, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.9694, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.504, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.9829, function() local x = find(h, "Hit.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9874, function() local x = find(h, "Rise0Dust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(3) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9964, function() local x = find(h, "HitSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(11) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0084, function() local x = find(h, "Late0.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0234, function() local x = find(h, "Floor.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0484, function() local x = find(h, "Late0Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0504, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Rate = 33.88 end)
  task.delay(1.0504, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Enabled = true task.delay(2.6513, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.0504, function() local x = find(h, "Dial1"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(1.0504, function() local x = find(h, "Dial1"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.423, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(10.8, 0.05, 10.8)}):Play() end)
  task.delay(1.0504, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(-222.222 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(1.0684, function() local x = find(h, "Plate1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0684, function() local x = find(h, "Plate1Glow"); if not x then return end; x.Transparency = 0.95 end)
  task.delay(1.0684, function() local x = find(h, "Plate1"); TweenService:Create(x, TweenInfo.new(0.3233, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-5.369, 3, 3.1, -0.5, 0, 0.866, 0.1801, 0.9781, 0.104, -0.8471, 0.2079, -0.4891) or CFrame.new(-5.369, 3, 3.1, -0.5, 0, 0.866, 0.1801, 0.9781, 0.104, -0.8471, 0.2079, -0.4891)}):Play() end)
  task.delay(1.0684, function() local x = find(h, "Plate1Glow"); TweenService:Create(x, TweenInfo.new(0.3233, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-5.369, 3, 3.1, -0.5, 0, 0.866, 0.1801, 0.9781, 0.104, -0.8471, 0.2079, -0.4891) or CFrame.new(-5.369, 3, 3.1, -0.5, 0, 0.866, 0.1801, 0.9781, 0.104, -0.8471, 0.2079, -0.4891)}):Play() end)
  task.delay(1.0684, function() local x = find(h, "Frame1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0684, function() local x = find(h, "Frame1Glow"); if not x then return end; x.Transparency = 0.93 end)
  task.delay(1.0684, function() local x = find(h, "Frame1"); TweenService:Create(x, TweenInfo.new(0.3233, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-5.369, 3, 3.1, -0.5, 0, 0.866, 0.1801, 0.9781, 0.104, -0.8471, 0.2079, -0.4891) or CFrame.new(-5.369, 3, 3.1, -0.5, 0, 0.866, 0.1801, 0.9781, 0.104, -0.8471, 0.2079, -0.4891)}):Play() end)
  task.delay(1.0684, function() local x = find(h, "Frame1Glow"); TweenService:Create(x, TweenInfo.new(0.3233, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-5.369, 3, 3.1, -0.5, 0, 0.866, 0.1801, 0.9781, 0.104, -0.8471, 0.2079, -0.4891) or CFrame.new(-5.369, 3, 3.1, -0.5, 0, 0.866, 0.1801, 0.9781, 0.104, -0.8471, 0.2079, -0.4891)}):Play() end)
  task.delay(1.0684, function() local x = find(h, "Rise1.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0684, function() local x = find(h, "Rise1.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0684, function() local x = find(h, "Clod1x0"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0684, function() toss(h, "Clod1x0", Vector3.new(-13.9, 27.71, 1.37), Vector3.new(-0.330, 1.942, -4.878)) end)
  task.delay(1.0684, function() local x = find(h, "Clod1x1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0684, function() toss(h, "Clod1x1", Vector3.new(7.32, 28.3, 6.49), Vector3.new(2.990, 5.880, -1.467)) end)
  task.delay(1.0684, function() local x = find(h, "Clod1x2"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0684, function() toss(h, "Clod1x2", Vector3.new(-9.55, 20.91, -3.17), Vector3.new(1.188, 1.176, 5.644)) end)
  task.delay(1.0684, function() local x = find(h, "Clod1x3"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0684, function() toss(h, "Clod1x3", Vector3.new(7.49, 24.03, -1.73), Vector3.new(-3.003, -6.095, 4.942)) end)
  task.delay(1.0684, function() local x = find(h, "Clod1x4"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0684, function() toss(h, "Clod1x4", Vector3.new(-3.27, 28.33, 11.28), Vector3.new(6.711, 0.076, 6.960)) end)
  task.delay(1.0954, function() local x = find(h, "Rise1Dust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(3) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1179, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0755); local ang = math.rad(79.47 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0755 then c:Disconnect() end end) end)
  task.delay(1.1449, function() local x = find(h, "Dial2"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(1.1449, function() local x = find(h, "Dial2"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.451, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(5.4, 0.05, 5.4)}):Play() end)
  task.delay(1.1449, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0835); local ang = math.rad(359.281 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0835 then c:Disconnect() end end) end)
  task.delay(1.1817, function() local x = find(h, "Plate2"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1817, function() local x = find(h, "Plate2Glow"); if not x then return end; x.Transparency = 0.95 end)
  task.delay(1.1817, function() local x = find(h, "Plate2"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(5.369, 3, 3.1, -0.5, 0, -0.866, -0.1801, 0.9781, 0.104, 0.8471, 0.2079, -0.4891) or CFrame.new(5.369, 3, 3.1, -0.5, 0, -0.866, -0.1801, 0.9781, 0.104, 0.8471, 0.2079, -0.4891)}):Play() end)
  task.delay(1.1817, function() local x = find(h, "Plate2Glow"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(5.369, 3, 3.1, -0.5, 0, -0.866, -0.1801, 0.9781, 0.104, 0.8471, 0.2079, -0.4891) or CFrame.new(5.369, 3, 3.1, -0.5, 0, -0.866, -0.1801, 0.9781, 0.104, 0.8471, 0.2079, -0.4891)}):Play() end)
  task.delay(1.1817, function() local x = find(h, "Frame2"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1817, function() local x = find(h, "Frame2Glow"); if not x then return end; x.Transparency = 0.93 end)
  task.delay(1.1817, function() local x = find(h, "Frame2"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(5.369, 3, 3.1, -0.5, 0, -0.866, -0.1801, 0.9781, 0.104, 0.8471, 0.2079, -0.4891) or CFrame.new(5.369, 3, 3.1, -0.5, 0, -0.866, -0.1801, 0.9781, 0.104, 0.8471, 0.2079, -0.4891)}):Play() end)
  task.delay(1.1817, function() local x = find(h, "Frame2Glow"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(5.369, 3, 3.1, -0.5, 0, -0.866, -0.1801, 0.9781, 0.104, 0.8471, 0.2079, -0.4891) or CFrame.new(5.369, 3, 3.1, -0.5, 0, -0.866, -0.1801, 0.9781, 0.104, 0.8471, 0.2079, -0.4891)}):Play() end)
  task.delay(1.1817, function() local x = find(h, "Rise2.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1817, function() local x = find(h, "Rise2.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1817, function() local x = find(h, "Clod2x0"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1817, function() toss(h, "Clod2x0", Vector3.new(-10.13, 18.42, 1.81), Vector3.new(-5.499, -3.988, 5.969)) end)
  task.delay(1.1817, function() local x = find(h, "Clod2x1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1817, function() toss(h, "Clod2x1", Vector3.new(7.02, 18.49, -8.95), Vector3.new(-0.369, -5.734, 6.068)) end)
  task.delay(1.1817, function() local x = find(h, "Clod2x2"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1817, function() toss(h, "Clod2x2", Vector3.new(-3.06, 27.38, -6.62), Vector3.new(-6.378, -6.335, 1.764)) end)
  task.delay(1.1817, function() local x = find(h, "Clod2x3"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1817, function() toss(h, "Clod2x3", Vector3.new(-9.42, 23.82, -7.39), Vector3.new(5.645, -5.571, -6.121)) end)
  task.delay(1.1817, function() local x = find(h, "Clod2x4"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1817, function() toss(h, "Clod2x4", Vector3.new(3.33, 16.25, 11.4), Vector3.new(-2.946, 6.507, 3.843)) end)
  task.delay(1.2167, function() local x = find(h, "Rise2Dust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(3) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2284, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(1.2384, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(1.2384, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.3159, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(1.3509, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(1.3917, function() local x = find(h, "Plate0"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3, -3, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 3, -3, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.3917, function() local x = find(h, "Plate0Glow"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3, -3, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 3, -3, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.3917, function() local x = find(h, "Frame0"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3, -3, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 3, -3, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.3917, function() local x = find(h, "Frame0Glow"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3, -3, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 3, -3, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.4384, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(1.5259, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(1.5609, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(1.5667, function() local x = find(h, "Plate0"); TweenService:Create(x, TweenInfo.new(0.0875, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3, -3.35, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 3, -3.35, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5667, function() local x = find(h, "Plate0Glow"); TweenService:Create(x, TweenInfo.new(0.0875, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3, -3.35, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 3, -3.35, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5667, function() local x = find(h, "Frame0"); TweenService:Create(x, TweenInfo.new(0.0875, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3, -3.35, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 3, -3.35, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5667, function() local x = find(h, "Frame0Glow"); TweenService:Create(x, TweenInfo.new(0.0875, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3, -3.35, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 3, -3.35, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5667, function() local x = find(h, "Clang0.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.5667, function() local x = find(h, "Clang0.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.5667, function() local x = find(h, "Clang0.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.5667, function() local x = find(h, "Clang0.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.5667, function() local x = find(h, "Clang0.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.5667, function() local x = find(h, "Clang0Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.5667, function() local x = find(h, "Clang0Sky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.5667, function() local x = find(h, "Lock0.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.5667, function() local x = find(h, "Lock0.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.5667, function() local x = find(h, "Lamp0.L"); if not x then return end; x.Brightness = 1.3 end)
  task.delay(1.5667, function() if h.screen == false then return end; camfx("shake", {amp = 0.2, freq = 28, time = 0.252}) end)
  task.delay(1.5842, function() local x = find(h, "Clang0.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.6017, function() local x = find(h, "Lock0Dust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.6484, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(1.6542, function() local x = find(h, "Plate0"); TweenService:Create(x, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3, -3.05, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 3, -3.05, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.6542, function() local x = find(h, "Plate0Glow"); TweenService:Create(x, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3, -3.05, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 3, -3.05, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.6542, function() local x = find(h, "Frame0"); TweenService:Create(x, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3, -3.05, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 3, -3.05, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.6542, function() local x = find(h, "Frame0Glow"); TweenService:Create(x, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3, -3.05, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 3, -3.05, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.6717, function() local x = find(h, "Clang0.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.6717, function() local x = find(h, "Lamp0.L"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(1.6892, function() local x = find(h, "Clang0.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7067, function() local x = find(h, "Clang0Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7067, function() local x = find(h, "Plate1"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.598, 3, 1.5, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) or CFrame.new(-2.598, 3, 1.5, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5)}):Play() end)
  task.delay(1.7067, function() local x = find(h, "Plate1Glow"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.598, 3, 1.5, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) or CFrame.new(-2.598, 3, 1.5, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5)}):Play() end)
  task.delay(1.7067, function() local x = find(h, "Frame1"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.598, 3, 1.5, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) or CFrame.new(-2.598, 3, 1.5, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5)}):Play() end)
  task.delay(1.7067, function() local x = find(h, "Frame1Glow"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.598, 3, 1.5, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) or CFrame.new(-2.598, 3, 1.5, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5)}):Play() end)
  task.delay(1.7359, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(1.7709, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(1.8584, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(1.8817, function() local x = find(h, "Plate1"); TweenService:Create(x, TweenInfo.new(0.0875, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.901, 3, 1.675, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) or CFrame.new(-2.901, 3, 1.675, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5)}):Play() end)
  task.delay(1.8817, function() local x = find(h, "Plate1Glow"); TweenService:Create(x, TweenInfo.new(0.0875, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.901, 3, 1.675, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) or CFrame.new(-2.901, 3, 1.675, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5)}):Play() end)
  task.delay(1.8817, function() local x = find(h, "Frame1"); TweenService:Create(x, TweenInfo.new(0.0875, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.901, 3, 1.675, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) or CFrame.new(-2.901, 3, 1.675, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5)}):Play() end)
  task.delay(1.8817, function() local x = find(h, "Frame1Glow"); TweenService:Create(x, TweenInfo.new(0.0875, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.901, 3, 1.675, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) or CFrame.new(-2.901, 3, 1.675, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5)}):Play() end)
  task.delay(1.8817, function() local x = find(h, "Clang1.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8817, function() local x = find(h, "Clang1.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8817, function() local x = find(h, "Clang1.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8817, function() local x = find(h, "Clang1.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8817, function() local x = find(h, "Clang1.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8817, function() local x = find(h, "Clang1Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8817, function() local x = find(h, "Clang1Sky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8817, function() local x = find(h, "Lock1.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8817, function() local x = find(h, "Lock1.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8817, function() local x = find(h, "Lamp1.L"); if not x then return end; x.Brightness = 1.3 end)
  task.delay(1.8817, function() if h.screen == false then return end; camfx("shake", {amp = 0.30000000000000004, freq = 28, time = 0.252}) end)
  task.delay(1.8992, function() local x = find(h, "Clang1.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9167, function() local x = find(h, "Lock1Dust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9459, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(1.9692, function() local x = find(h, "Plate1"); TweenService:Create(x, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.641, 3, 1.525, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) or CFrame.new(-2.641, 3, 1.525, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5)}):Play() end)
  task.delay(1.9692, function() local x = find(h, "Plate1Glow"); TweenService:Create(x, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.641, 3, 1.525, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) or CFrame.new(-2.641, 3, 1.525, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5)}):Play() end)
  task.delay(1.9692, function() local x = find(h, "Frame1"); TweenService:Create(x, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.641, 3, 1.525, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) or CFrame.new(-2.641, 3, 1.525, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5)}):Play() end)
  task.delay(1.9692, function() local x = find(h, "Frame1Glow"); TweenService:Create(x, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.641, 3, 1.525, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) or CFrame.new(-2.641, 3, 1.525, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5)}):Play() end)
  task.delay(1.9809, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(1.9867, function() local x = find(h, "Clang1.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9867, function() local x = find(h, "Lamp1.L"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(2.0042, function() local x = find(h, "Clang1.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0217, function() local x = find(h, "Clang1Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0217, function() local x = find(h, "Plate2"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.598, 3, 1.5, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) or CFrame.new(2.598, 3, 1.5, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5)}):Play() end)
  task.delay(2.0217, function() local x = find(h, "Plate2Glow"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.598, 3, 1.5, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) or CFrame.new(2.598, 3, 1.5, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5)}):Play() end)
  task.delay(2.0217, function() local x = find(h, "Frame2"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.598, 3, 1.5, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) or CFrame.new(2.598, 3, 1.5, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5)}):Play() end)
  task.delay(2.0217, function() local x = find(h, "Frame2Glow"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.598, 3, 1.5, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) or CFrame.new(2.598, 3, 1.5, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5)}):Play() end)
  task.delay(2.0684, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.1559, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.1909, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.1967, function() local x = find(h, "Plate2"); TweenService:Create(x, TweenInfo.new(0.0875, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.901, 3, 1.675, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) or CFrame.new(2.901, 3, 1.675, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5)}):Play() end)
  task.delay(2.1967, function() local x = find(h, "Plate2Glow"); TweenService:Create(x, TweenInfo.new(0.0875, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.901, 3, 1.675, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) or CFrame.new(2.901, 3, 1.675, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5)}):Play() end)
  task.delay(2.1967, function() local x = find(h, "Frame2"); TweenService:Create(x, TweenInfo.new(0.0875, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.901, 3, 1.675, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) or CFrame.new(2.901, 3, 1.675, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5)}):Play() end)
  task.delay(2.1967, function() local x = find(h, "Frame2Glow"); TweenService:Create(x, TweenInfo.new(0.0875, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.901, 3, 1.675, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) or CFrame.new(2.901, 3, 1.675, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5)}):Play() end)
  task.delay(2.1967, function() local x = find(h, "Clang2.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1967, function() local x = find(h, "Clang2.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1967, function() local x = find(h, "Clang2.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1967, function() local x = find(h, "Clang2.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1967, function() local x = find(h, "Clang2.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1967, function() local x = find(h, "Clang2Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1967, function() local x = find(h, "Clang2Sky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1967, function() local x = find(h, "Lock2.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1967, function() local x = find(h, "Lock2.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1967, function() local x = find(h, "Lock2Dome"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(2.1967, function() local x = find(h, "Lock2Dome"); TweenService:Create(x, TweenInfo.new(0.735, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(22, 7.92, 22)}):Play() end)
  task.delay(2.1967, function() local x = find(h, "Lock2Dome"); TweenService:Create(x, TweenInfo.new(0.735, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 4.01, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 4.01, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.1967, function() local x = find(h, "Lock2Shell"); if not x then return end; x.Transparency = 0.86 end)
  task.delay(2.1967, function() local x = find(h, "Lock2Shell"); TweenService:Create(x, TweenInfo.new(0.735, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(20.24, 7.2864, 20.24)}):Play() end)
  task.delay(2.1967, function() local x = find(h, "Lock2Shell"); TweenService:Create(x, TweenInfo.new(0.735, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3.6932, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 3.6932, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.1967, function() local x = find(h, "Lamp2.L"); if not x then return end; x.Brightness = 1.3 end)
  task.delay(2.1967, function() if h.screen == false then return end; camfx("shake", {amp = 0.4, freq = 28, time = 0.252}) end)
  task.delay(2.1967, function() local x = find(h, "Twist0"); local P = {Vector3.new(4.8, 0.4, 0), Vector3.new(4.653, 0.59, 0.989), Vector3.new(4.307, 0.781, 1.917), Vector3.new(3.779, 0.971, 2.746), Vector3.new(3.097, 1.162, 3.44), Vector3.new(2.293, 1.352, 3.971), Vector3.new(1.404, 1.543, 4.321), Vector3.new(0.47, 1.733, 4.475), Vector3.new(-0.466, 1.924, 4.433), Vector3.new(-1.364, 2.114, 4.198), Vector3.new(-2.186, 2.305, 3.786), Vector3.new(-2.896, 2.495, 3.217), Vector3.new(-3.467, 2.686, 2.519), Vector3.new(-3.876, 2.876, 1.726), Vector3.new(-4.108, 3.067, 0.873), Vector3.new(-4.157, 3.257, 0), Vector3.new(-4.024, 3.448, -0.855), Vector3.new(-3.719, 3.638, -1.656), Vector3.new(-3.259, 3.829, -2.368), Vector3.new(-2.667, 4.019, -2.962), Vector3.new(-1.971, 4.21, -3.415), Vector3.new(-1.205, 4.4, -3.709), Vector3.new(-0.403, 4.59, -3.836), Vector3.new(0.399, 4.781, -3.793), Vector3.new(1.165, 4.971, -3.587), Vector3.new(1.864, 5.162, -3.229), Vector3.new(2.466, 5.352, -2.739), Vector3.new(2.947, 5.543, -2.141), Vector3.new(3.289, 5.733, -1.464), Vector3.new(3.479, 5.924, -0.74), Vector3.new(3.514, 6.114, 0), Vector3.new(3.396, 6.305, 0.722), Vector3.new(3.132, 6.495, 1.395), Vector3.new(2.739, 6.686, 1.99), Vector3.new(2.237, 6.876, 2.484), Vector3.new(1.65, 7.067, 2.858), Vector3.new(1.007, 7.257, 3.098), Vector3.new(0.336, 7.448, 3.197), Vector3.new(-0.332, 7.638, 3.154), Vector3.new(-0.967, 7.829, 2.975), Vector3.new(-1.543, 8.019, 2.672), Vector3.new(-2.036, 8.21, 2.261), Vector3.new(-2.427, 8.4, 1.763)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.225, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.1967, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.1967, function() local x = find(h, "Twist2"); local P = {Vector3.new(-4.8, 0.4, 0), Vector3.new(-4.653, 0.59, -0.989), Vector3.new(-4.307, 0.781, -1.917), Vector3.new(-3.779, 0.971, -2.746), Vector3.new(-3.097, 1.162, -3.44), Vector3.new(-2.293, 1.352, -3.971), Vector3.new(-1.404, 1.543, -4.321), Vector3.new(-0.47, 1.733, -4.475), Vector3.new(0.466, 1.924, -4.433), Vector3.new(1.364, 2.114, -4.198), Vector3.new(2.186, 2.305, -3.786), Vector3.new(2.896, 2.495, -3.217), Vector3.new(3.467, 2.686, -2.519), Vector3.new(3.876, 2.876, -1.726), Vector3.new(4.108, 3.067, -0.873), Vector3.new(4.157, 3.257, 0), Vector3.new(4.024, 3.448, 0.855), Vector3.new(3.719, 3.638, 1.656), Vector3.new(3.259, 3.829, 2.368), Vector3.new(2.667, 4.019, 2.962), Vector3.new(1.971, 4.21, 3.415), Vector3.new(1.205, 4.4, 3.709), Vector3.new(0.403, 4.59, 3.836), Vector3.new(-0.399, 4.781, 3.793), Vector3.new(-1.165, 4.971, 3.587), Vector3.new(-1.864, 5.162, 3.229), Vector3.new(-2.466, 5.352, 2.739), Vector3.new(-2.947, 5.543, 2.141), Vector3.new(-3.289, 5.733, 1.464), Vector3.new(-3.479, 5.924, 0.74), Vector3.new(-3.514, 6.114, 0), Vector3.new(-3.396, 6.305, -0.722), Vector3.new(-3.132, 6.495, -1.395), Vector3.new(-2.739, 6.686, -1.99), Vector3.new(-2.237, 6.876, -2.484), Vector3.new(-1.65, 7.067, -2.858), Vector3.new(-1.007, 7.257, -3.098), Vector3.new(-0.336, 7.448, -3.197), Vector3.new(0.332, 7.638, -3.154), Vector3.new(0.967, 7.829, -2.975), Vector3.new(1.543, 8.019, -2.672), Vector3.new(2.036, 8.21, -2.261), Vector3.new(2.427, 8.4, -1.763)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.225, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.1967, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.1967, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.16 end)
  task.delay(2.2142, function() local x = find(h, "Clang2.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2317, function() local x = find(h, "Lock2Dust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2317, function() local x = find(h, "Hoop0"); if not x then return end; x.Transparency = 0.15 end)
  task.delay(2.2317, function() local x = find(h, "Hoop0"); x.Size = Vector3.new(18, 0.1, 18); TweenService:Create(x, TweenInfo.new(0.385, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(8.2, 0.16, 8.2)}):Play() end)
  task.delay(2.2467, function() local x = find(h, "Late1Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2550, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(2.2667, function() local x = find(h, "Skin"); if not x then return end; x.Transparency = 0.35 end)
  task.delay(2.2667, function() local x = find(h, "Skin"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 3.5); local ang = math.rad(34.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 3.5 then c:Disconnect() end end) end)
  task.delay(2.2784, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.2842, function() local x = find(h, "Plate2"); TweenService:Create(x, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.641, 3, 1.525, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) or CFrame.new(2.641, 3, 1.525, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5)}):Play() end)
  task.delay(2.2842, function() local x = find(h, "Plate2Glow"); TweenService:Create(x, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.641, 3, 1.525, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) or CFrame.new(2.641, 3, 1.525, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5)}):Play() end)
  task.delay(2.2842, function() local x = find(h, "Frame2"); TweenService:Create(x, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.641, 3, 1.525, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) or CFrame.new(2.641, 3, 1.525, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5)}):Play() end)
  task.delay(2.2842, function() local x = find(h, "Frame2Glow"); TweenService:Create(x, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.641, 3, 1.525, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) or CFrame.new(2.641, 3, 1.525, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5)}):Play() end)
  task.delay(2.2842, function() local x = find(h, "Twist1"); local P = {Vector3.new(0, 0.4, 4.8), Vector3.new(-0.989, 0.59, 4.653), Vector3.new(-1.917, 0.781, 4.307), Vector3.new(-2.746, 0.971, 3.779), Vector3.new(-3.44, 1.162, 3.097), Vector3.new(-3.971, 1.352, 2.293), Vector3.new(-4.321, 1.543, 1.404), Vector3.new(-4.475, 1.733, 0.47), Vector3.new(-4.433, 1.924, -0.466), Vector3.new(-4.198, 2.114, -1.364), Vector3.new(-3.786, 2.305, -2.186), Vector3.new(-3.217, 2.495, -2.896), Vector3.new(-2.519, 2.686, -3.467), Vector3.new(-1.726, 2.876, -3.876), Vector3.new(-0.873, 3.067, -4.108), Vector3.new(0, 3.257, -4.157), Vector3.new(0.855, 3.448, -4.024), Vector3.new(1.656, 3.638, -3.719), Vector3.new(2.368, 3.829, -3.259), Vector3.new(2.962, 4.019, -2.667), Vector3.new(3.415, 4.21, -1.971), Vector3.new(3.709, 4.4, -1.205), Vector3.new(3.836, 4.59, -0.403), Vector3.new(3.793, 4.781, 0.399), Vector3.new(3.587, 4.971, 1.165), Vector3.new(3.229, 5.162, 1.864), Vector3.new(2.739, 5.352, 2.466), Vector3.new(2.141, 5.543, 2.947), Vector3.new(1.464, 5.733, 3.289), Vector3.new(0.74, 5.924, 3.479), Vector3.new(0, 6.114, 3.514), Vector3.new(-0.722, 6.305, 3.396), Vector3.new(-1.395, 6.495, 3.132), Vector3.new(-1.99, 6.686, 2.739), Vector3.new(-2.484, 6.876, 2.237), Vector3.new(-2.858, 7.067, 1.65), Vector3.new(-3.098, 7.257, 1.007), Vector3.new(-3.197, 7.448, 0.336), Vector3.new(-3.154, 7.638, -0.332), Vector3.new(-2.975, 7.829, -0.967), Vector3.new(-2.672, 8.019, -1.543), Vector3.new(-2.261, 8.21, -2.036), Vector3.new(-1.763, 8.4, -2.427)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.225, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2842, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.2842, function() local x = find(h, "Twist3"); local P = {Vector3.new(0, 0.4, -4.8), Vector3.new(0.989, 0.59, -4.653), Vector3.new(1.917, 0.781, -4.307), Vector3.new(2.746, 0.971, -3.779), Vector3.new(3.44, 1.162, -3.097), Vector3.new(3.971, 1.352, -2.293), Vector3.new(4.321, 1.543, -1.404), Vector3.new(4.475, 1.733, -0.47), Vector3.new(4.433, 1.924, 0.466), Vector3.new(4.198, 2.114, 1.364), Vector3.new(3.786, 2.305, 2.186), Vector3.new(3.217, 2.495, 2.896), Vector3.new(2.519, 2.686, 3.467), Vector3.new(1.726, 2.876, 3.876), Vector3.new(0.873, 3.067, 4.108), Vector3.new(0, 3.257, 4.157), Vector3.new(-0.855, 3.448, 4.024), Vector3.new(-1.656, 3.638, 3.719), Vector3.new(-2.368, 3.829, 3.259), Vector3.new(-2.962, 4.019, 2.667), Vector3.new(-3.415, 4.21, 1.971), Vector3.new(-3.709, 4.4, 1.205), Vector3.new(-3.836, 4.59, 0.403), Vector3.new(-3.793, 4.781, -0.399), Vector3.new(-3.587, 4.971, -1.165), Vector3.new(-3.229, 5.162, -1.864), Vector3.new(-2.739, 5.352, -2.466), Vector3.new(-2.141, 5.543, -2.947), Vector3.new(-1.464, 5.733, -3.289), Vector3.new(-0.74, 5.924, -3.479), Vector3.new(0, 6.114, -3.514), Vector3.new(0.722, 6.305, -3.396), Vector3.new(1.395, 6.495, -3.132), Vector3.new(1.99, 6.686, -2.739), Vector3.new(2.484, 6.876, -2.237), Vector3.new(2.858, 7.067, -1.65), Vector3.new(3.098, 7.257, -1.007), Vector3.new(3.197, 7.448, -0.336), Vector3.new(3.154, 7.638, 0.332), Vector3.new(2.975, 7.829, 0.967), Vector3.new(2.672, 8.019, 1.543), Vector3.new(2.261, 8.21, 2.036), Vector3.new(1.763, 8.4, 2.427)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.225, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2842, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.3017, function() local x = find(h, "Clang2.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.3017, function() local x = find(h, "Lock2Dome"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.3017, function() local x = find(h, "Lock2Shell"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.3017, function() local x = find(h, "Lamp2.L"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(2.3167, function() local x = find(h, "Late1.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.3192, function() local x = find(h, "Clang2.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.3192, function() local x = find(h, "Hoop1"); if not x then return end; x.Transparency = 0.15 end)
  task.delay(2.3192, function() local x = find(h, "Hoop1"); x.Size = Vector3.new(18, 0.1, 18); TweenService:Create(x, TweenInfo.new(0.385, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(8.8, 0.16, 8.8)}):Play() end)
  task.delay(2.3367, function() local x = find(h, "Clang2Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.3567, function() local x = find(h, "Late1Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.3659, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.4009, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.4067, function() local x = find(h, "Hoop2"); if not x then return end; x.Transparency = 0.15 end)
  task.delay(2.4067, function() local x = find(h, "Hoop2"); x.Size = Vector3.new(18, 0.1, 18); TweenService:Create(x, TweenInfo.new(0.385, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(8.2, 0.16, 8.2)}):Play() end)
  task.delay(2.4417, function() local x = find(h, "Skin"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Transparency = 0.8}):Play() end)
  task.delay(2.4884, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.5467, function() local x = find(h, "Late1.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(2.5467, function() local x = find(h, "Late1.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late1.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5759, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.6109, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.6167, function() local x = find(h, "Run0.H.Head"); if not x then return end; x.Rate = 30 end)
  task.delay(2.6167, function() local x = find(h, "Run0.H.Head"); if not x then return end; x.Enabled = true task.delay(2.625, function() local x = find(h, "Run0.H.Head"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.6167, function() local x = find(h, "Run0"); local P = {Vector3.new(4.1, 1, 0), Vector3.new(4.01, 1, 0.852), Vector3.new(3.746, 1, 1.668), Vector3.new(3.317, 1, 2.41), Vector3.new(2.743, 1, 3.047), Vector3.new(2.05, 1, 3.551), Vector3.new(1.267, 1, 3.899), Vector3.new(0.429, 1, 4.078), Vector3.new(-0.429, 1, 4.078), Vector3.new(-1.267, 1, 3.899), Vector3.new(-2.05, 1, 3.551), Vector3.new(-2.743, 1, 3.047), Vector3.new(-3.317, 1, 2.41), Vector3.new(-3.746, 1, 1.668), Vector3.new(-4.01, 1, 0.852), Vector3.new(-4.1, 1, 0), Vector3.new(-4.01, 1, -0.852), Vector3.new(-3.746, 1, -1.668), Vector3.new(-3.317, 1, -2.41), Vector3.new(-2.743, 1, -3.047), Vector3.new(-2.05, 1, -3.551), Vector3.new(-1.267, 1, -3.899), Vector3.new(-0.429, 1, -4.078), Vector3.new(0.429, 1, -4.078), Vector3.new(1.267, 1, -3.899), Vector3.new(2.05, 1, -3.551), Vector3.new(2.743, 1, -3.047), Vector3.new(3.317, 1, -2.41), Vector3.new(3.746, 1, -1.668), Vector3.new(4.01, 1, -0.852), Vector3.new(4.1, 1, 0), Vector3.new(4.01, 1, 0.852), Vector3.new(3.746, 1, 1.668), Vector3.new(3.317, 1, 2.41), Vector3.new(2.743, 1, 3.047), Vector3.new(2.05, 1, 3.551), Vector3.new(1.267, 1, 3.899), Vector3.new(0.429, 1, 4.078), Vector3.new(-0.429, 1, 4.078), Vector3.new(-1.267, 1, 3.899), Vector3.new(-2.05, 1, 3.551), Vector3.new(-2.743, 1, 3.047), Vector3.new(-3.317, 1, 2.41), Vector3.new(-3.746, 1, 1.668), Vector3.new(-4.01, 1, 0.852), Vector3.new(-4.1, 1, 0), Vector3.new(-4.01, 1, -0.852), Vector3.new(-3.746, 1, -1.668), Vector3.new(-3.317, 1, -2.41), Vector3.new(-2.743, 1, -3.047), Vector3.new(-2.05, 1, -3.551), Vector3.new(-1.267, 1, -3.899), Vector3.new(-0.429, 1, -4.078), Vector3.new(0.429, 1, -4.078), Vector3.new(1.267, 1, -3.899), Vector3.new(2.05, 1, -3.551), Vector3.new(2.743, 1, -3.047), Vector3.new(3.317, 1, -2.41), Vector3.new(3.746, 1, -1.668), Vector3.new(4.01, 1, -0.852), Vector3.new(4.1, 1, 0), Vector3.new(4.01, 1, 0.852), Vector3.new(3.746, 1, 1.668), Vector3.new(3.317, 1, 2.41), Vector3.new(2.743, 1, 3.047), Vector3.new(2.05, 1, 3.551), Vector3.new(1.267, 1, 3.899), Vector3.new(0.429, 1, 4.078), Vector3.new(-0.429, 1, 4.078), Vector3.new(-1.267, 1, 3.899), Vector3.new(-2.05, 1, 3.551), Vector3.new(-2.743, 1, 3.047), Vector3.new(-3.317, 1, 2.41), Vector3.new(-3.746, 1, 1.668), Vector3.new(-4.01, 1, 0.852), Vector3.new(-4.1, 1, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 2.625, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6167, function() local x = find(h, "Run0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.6167, function() local x = find(h, "Run1.H.Head"); if not x then return end; x.Rate = 30 end)
  task.delay(2.6167, function() local x = find(h, "Run1.H.Head"); if not x then return end; x.Enabled = true task.delay(2.625, function() local x = find(h, "Run1.H.Head"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.6167, function() local x = find(h, "Run1"); local P = {Vector3.new(-2.2, 2.832, 3.811), Vector3.new(-1.36, 2.934, 4.185), Vector3.new(-0.46, 3.044, 4.376), Vector3.new(0.46, 3.156, 4.376), Vector3.new(1.36, 3.266, 4.185), Vector3.new(2.2, 3.368, 3.811), Vector3.new(2.944, 3.459, 3.27), Vector3.new(3.56, 3.534, 2.586), Vector3.new(4.02, 3.59, 1.79), Vector3.new(4.304, 3.625, 0.915), Vector3.new(4.4, 3.636, 0), Vector3.new(4.304, 3.625, -0.915), Vector3.new(4.02, 3.59, -1.79), Vector3.new(3.56, 3.534, -2.586), Vector3.new(2.944, 3.459, -3.27), Vector3.new(2.2, 3.368, -3.811), Vector3.new(1.36, 3.266, -4.185), Vector3.new(0.46, 3.156, -4.376), Vector3.new(-0.46, 3.044, -4.376), Vector3.new(-1.36, 2.934, -4.185), Vector3.new(-2.2, 2.832, -3.811), Vector3.new(-2.944, 2.741, -3.27), Vector3.new(-3.56, 2.666, -2.586), Vector3.new(-4.02, 2.61, -1.79), Vector3.new(-4.304, 2.575, -0.915), Vector3.new(-4.4, 2.564, 0), Vector3.new(-4.304, 2.575, 0.915), Vector3.new(-4.02, 2.61, 1.79), Vector3.new(-3.56, 2.666, 2.586), Vector3.new(-2.944, 2.741, 3.27), Vector3.new(-2.2, 2.832, 3.811), Vector3.new(-1.36, 2.934, 4.185), Vector3.new(-0.46, 3.044, 4.376), Vector3.new(0.46, 3.156, 4.376), Vector3.new(1.36, 3.266, 4.185), Vector3.new(2.2, 3.368, 3.811), Vector3.new(2.944, 3.459, 3.27), Vector3.new(3.56, 3.534, 2.586), Vector3.new(4.02, 3.59, 1.79), Vector3.new(4.304, 3.625, 0.915), Vector3.new(4.4, 3.636, 0), Vector3.new(4.304, 3.625, -0.915), Vector3.new(4.02, 3.59, -1.79), Vector3.new(3.56, 3.534, -2.586), Vector3.new(2.944, 3.459, -3.27), Vector3.new(2.2, 3.368, -3.811), Vector3.new(1.36, 3.266, -4.185), Vector3.new(0.46, 3.156, -4.376), Vector3.new(-0.46, 3.044, -4.376), Vector3.new(-1.36, 2.934, -4.185), Vector3.new(-2.2, 2.832, -3.811), Vector3.new(-2.944, 2.741, -3.27), Vector3.new(-3.56, 2.666, -2.586), Vector3.new(-4.02, 2.61, -1.79), Vector3.new(-4.304, 2.575, -0.915), Vector3.new(-4.4, 2.564, 0), Vector3.new(-4.304, 2.575, 0.915), Vector3.new(-4.02, 2.61, 1.79), Vector3.new(-3.56, 2.666, 2.586), Vector3.new(-2.944, 2.741, 3.27), Vector3.new(-2.2, 2.832, 3.811), Vector3.new(-1.36, 2.934, 4.185), Vector3.new(-0.46, 3.044, 4.376), Vector3.new(0.46, 3.156, 4.376), Vector3.new(1.36, 3.266, 4.185), Vector3.new(2.2, 3.368, 3.811), Vector3.new(2.944, 3.459, 3.27), Vector3.new(3.56, 3.534, 2.586), Vector3.new(4.02, 3.59, 1.79), Vector3.new(4.304, 3.625, 0.915), Vector3.new(4.4, 3.636, 0), Vector3.new(4.304, 3.625, -0.915), Vector3.new(4.02, 3.59, -1.79), Vector3.new(3.56, 3.534, -2.586), Vector3.new(2.944, 3.459, -3.27), Vector3.new(2.2, 3.368, -3.811)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 2.625, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6167, function() local x = find(h, "Run1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.6167, function() local x = find(h, "Run2.H.Head"); if not x then return end; x.Rate = 30 end)
  task.delay(2.6167, function() local x = find(h, "Run2.H.Head"); if not x then return end; x.Enabled = true task.delay(2.625, function() local x = find(h, "Run2.H.Head"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.6167, function() local x = find(h, "Run2"); local P = {Vector3.new(-2.05, 5.379, -3.551), Vector3.new(-1.267, 5.31, -3.899), Vector3.new(-0.429, 5.237, -4.078), Vector3.new(0.429, 5.163, -4.078), Vector3.new(1.267, 5.09, -3.899), Vector3.new(2.05, 5.021, -3.551), Vector3.new(2.743, 4.961, -3.047), Vector3.new(3.317, 4.911, -2.41), Vector3.new(3.746, 4.874, -1.668), Vector3.new(4.01, 4.85, -0.852), Vector3.new(4.1, 4.843, 0), Vector3.new(4.01, 4.85, 0.852), Vector3.new(3.746, 4.874, 1.668), Vector3.new(3.317, 4.911, 2.41), Vector3.new(2.743, 4.961, 3.047), Vector3.new(2.05, 5.021, 3.551), Vector3.new(1.267, 5.09, 3.899), Vector3.new(0.429, 5.163, 4.078), Vector3.new(-0.429, 5.237, 4.078), Vector3.new(-1.267, 5.31, 3.899), Vector3.new(-2.05, 5.379, 3.551), Vector3.new(-2.743, 5.439, 3.047), Vector3.new(-3.317, 5.489, 2.41), Vector3.new(-3.746, 5.526, 1.668), Vector3.new(-4.01, 5.55, 0.852), Vector3.new(-4.1, 5.557, 0), Vector3.new(-4.01, 5.55, -0.852), Vector3.new(-3.746, 5.526, -1.668), Vector3.new(-3.317, 5.489, -2.41), Vector3.new(-2.743, 5.439, -3.047), Vector3.new(-2.05, 5.379, -3.551), Vector3.new(-1.267, 5.31, -3.899), Vector3.new(-0.429, 5.237, -4.078), Vector3.new(0.429, 5.163, -4.078), Vector3.new(1.267, 5.09, -3.899), Vector3.new(2.05, 5.021, -3.551), Vector3.new(2.743, 4.961, -3.047), Vector3.new(3.317, 4.911, -2.41), Vector3.new(3.746, 4.874, -1.668), Vector3.new(4.01, 4.85, -0.852), Vector3.new(4.1, 4.843, 0), Vector3.new(4.01, 4.85, 0.852), Vector3.new(3.746, 4.874, 1.668), Vector3.new(3.317, 4.911, 2.41), Vector3.new(2.743, 4.961, 3.047), Vector3.new(2.05, 5.021, 3.551), Vector3.new(1.267, 5.09, 3.899), Vector3.new(0.429, 5.163, 4.078), Vector3.new(-0.429, 5.237, 4.078), Vector3.new(-1.267, 5.31, 3.899), Vector3.new(-2.05, 5.379, 3.551), Vector3.new(-2.743, 5.439, 3.047), Vector3.new(-3.317, 5.489, 2.41), Vector3.new(-3.746, 5.526, 1.668), Vector3.new(-4.01, 5.55, 0.852), Vector3.new(-4.1, 5.557, 0), Vector3.new(-4.01, 5.55, -0.852), Vector3.new(-3.746, 5.526, -1.668), Vector3.new(-3.317, 5.489, -2.41), Vector3.new(-2.743, 5.439, -3.047), Vector3.new(-2.05, 5.379, -3.551), Vector3.new(-1.267, 5.31, -3.899), Vector3.new(-0.429, 5.237, -4.078), Vector3.new(0.429, 5.163, -4.078), Vector3.new(1.267, 5.09, -3.899), Vector3.new(2.05, 5.021, -3.551), Vector3.new(2.743, 4.961, -3.047), Vector3.new(3.317, 4.911, -2.41), Vector3.new(3.746, 4.874, -1.668), Vector3.new(4.01, 4.85, -0.852), Vector3.new(4.1, 4.843, 0), Vector3.new(4.01, 4.85, 0.852), Vector3.new(3.746, 4.874, 1.668), Vector3.new(3.317, 4.911, 2.41), Vector3.new(2.743, 4.961, 3.047), Vector3.new(2.05, 5.021, 3.551)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 2.625, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6167, function() local x = find(h, "Run2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.6984, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.7859, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.8209, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.9084, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.9959, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.0309, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.1184, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.2059, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.2096, function() local x = find(h, "ScarChip5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0373, 0.0322, 0.0307)}):Play() end)
  task.delay(3.2409, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.3018, function() local x = find(h, "ScarChip3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0248, 0.0318, 0.035)}):Play() end)
  task.delay(3.3018, function() local x = find(h, "Clod2x3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0314, 0.0403, 0.0443)}):Play() end)
  task.delay(3.3284, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.3295, function() local x = find(h, "Clod0x3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.052, 0.0412, 0.0488)}):Play() end)
  task.delay(3.3380, function() local x = find(h, "ScarChip2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.038, 0.0184, 0.0233)}):Play() end)
  task.delay(3.3380, function() local x = find(h, "Clod2x2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0481, 0.0233, 0.0294)}):Play() end)
  task.delay(3.3585, function() local x = find(h, "Clod1x4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0222, 0.0286, 0.0314)}):Play() end)
  task.delay(3.4159, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.4217, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.4217, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.4290, function() local x = find(h, "ScarChip4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0509, 0.0173, 0.0464)}):Play() end)
  task.delay(3.4290, function() local x = find(h, "Clod2x4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0615, 0.0209, 0.0561)}):Play() end)
  task.delay(3.4509, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.4847, function() local x = find(h, "Clod0x2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0378, 0.0326, 0.0311)}):Play() end)
  task.delay(3.4917, function() local x = find(h, "ScarCrack0"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.4917, function() local x = find(h, "ScarCrack1"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.4917, function() local x = find(h, "ScarCrack2"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.4917, function() local x = find(h, "ScarCrack3"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.5092, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.5092, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.5384, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.5860, function() local x = find(h, "Clod1x0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0431, 0.0147, 0.0393)}):Play() end)
  task.delay(3.6191, function() local x = find(h, "Clod1x2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0391, 0.0309, 0.0366)}):Play() end)
  task.delay(3.6259, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.6609, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.7024, function() local x = find(h, "Clod1x1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0422, 0.0364, 0.0347)}):Play() end)
  task.delay(3.7220, function() local x = find(h, "ScarChip0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.02, 0.0173, 0.0165)}):Play() end)
  task.delay(3.7220, function() local x = find(h, "Clod2x0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0279, 0.0241, 0.023)}):Play() end)
  task.delay(3.7475, function() local x = find(h, "ScarChip1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0407, 0.0322, 0.0382)}):Play() end)
  task.delay(3.7475, function() local x = find(h, "Clod2x1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0488, 0.0386, 0.0458)}):Play() end)
  task.delay(3.7484, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.7771, function() local x = find(h, "Clod0x4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0594, 0.0288, 0.0364)}):Play() end)
  task.delay(3.8063, function() local x = find(h, "Clod0x0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.04, 0.0513, 0.0565)}):Play() end)
  task.delay(3.8345, function() local x = find(h, "Clod1x3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0599, 0.029, 0.0367)}):Play() end)
  task.delay(3.8359, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.8408, function() local x = find(h, "Clod0x1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0538, 0.0183, 0.0491)}):Play() end)
  task.delay(3.8709, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.9584, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.0459, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.0809, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.1684, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.2559, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.2909, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.3784, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.4659, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.5009, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.5884, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.6759, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.7109, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.7984, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.8859, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.9209, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.0084, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.0667, function() local x = find(h, "ScarChip0"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0667, function() local x = find(h, "ScarChip1"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0667, function() local x = find(h, "ScarChip2"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0667, function() local x = find(h, "ScarChip3"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0667, function() local x = find(h, "ScarChip4"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0667, function() local x = find(h, "ScarChip5"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0667, function() local x = find(h, "Clod0x0"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0667, function() local x = find(h, "Clod0x1"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0667, function() local x = find(h, "Clod0x2"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0667, function() local x = find(h, "Clod0x3"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0667, function() local x = find(h, "Clod0x4"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0667, function() local x = find(h, "Clod1x0"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0667, function() local x = find(h, "Clod1x1"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0667, function() local x = find(h, "Clod1x2"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0667, function() local x = find(h, "Clod1x3"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0667, function() local x = find(h, "Clod1x4"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0667, function() local x = find(h, "Clod2x0"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0667, function() local x = find(h, "Clod2x1"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0667, function() local x = find(h, "Clod2x2"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0667, function() local x = find(h, "Clod2x3"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0667, function() local x = find(h, "Clod2x4"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0959, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.1309, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.2184, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.2417, function() local x = find(h, "Run0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(5.2417, function() local x = find(h, "Run1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(5.2417, function() local x = find(h, "Run2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(5.3059, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.3292, function() local x = find(h, "Plate0"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Plate0Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Plate0"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(3.77, 5.3475, 0.9205)}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Plate0Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(3.8831, 5.5079, 0.9481)}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Frame0"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Frame0Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Frame0"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.1568, 5.5614, 1.0789)}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Frame0Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.2815, 5.7282, 1.1113)}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Plate1"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Plate1Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Plate1"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(3.77, 5.3475, 0.9205)}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Plate1Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(3.8831, 5.5079, 0.9481)}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Frame1"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Frame1Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Frame1"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.1568, 5.5614, 1.0789)}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Frame1Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.2815, 5.7282, 1.1113)}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Plate2"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Plate2Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Plate2"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(3.77, 5.3475, 0.9205)}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Plate2Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(3.8831, 5.5079, 0.9481)}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Frame2"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Frame2Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Frame2"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.1568, 5.5614, 1.0789)}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Frame2Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.2815, 5.7282, 1.1113)}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Hoop0"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Hoop0"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(12.3, 0.05, 12.3)}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Hoop1"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Hoop1"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(13.2, 0.05, 13.2)}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Hoop2"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Hoop2"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(12.3, 0.05, 12.3)}):Play() end)
  task.delay(5.3292, function() local x = find(h, "Skin"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.3409, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.4167, function() local x = find(h, "Dial0"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.4167, function() local x = find(h, "Dial0"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(19.5, 0.05, 19.5)}):Play() end)
  task.delay(5.4167, function() local x = find(h, "Dial1"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.4167, function() local x = find(h, "Dial1"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(14.04, 0.05, 14.04)}):Play() end)
  task.delay(5.4167, function() local x = find(h, "Dial2"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.4167, function() local x = find(h, "Dial2"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(7.02, 0.05, 7.02)}):Play() end)
  task.delay(6.29 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M