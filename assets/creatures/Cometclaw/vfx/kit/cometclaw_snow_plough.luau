-- SnowPlough: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "SnowPlough", DURATION = 3.6}
M.NEEDS = {textures = {"sim:beam_paint__vt", "sim:cc_flake", "sim:cc_frost", "sim:cc_frost__em", "sim:cc_splinter_2x2", "sim:smoke_cel_4x4", "sim:spark_needle"}, meshes = {"sim:plane"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[SnowPlough] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[SnowPlough] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[SnowPlough] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[SnowPlough] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[SnowPlough] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  I[1] = Instance.new("Part"); I[1].Name = "Wave"
  I[1]:SetAttribute("SimPath", "Wave")
  soft(I[1], "CFrame", CFrame.new(0, 1.05, -3.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(5, 1, 0.5))
  soft(I[1], "Transparency", 1)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("ParticleEmitter"); I[2].Name = "Front"
  I[2]:SetAttribute("SimPath", "Wave.Front")
  soft(I[2], "Acceleration", Vector3.new(0, -2, 12))
  soft(I[2], "Brightness", 4.5)
  soft(I[2], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[2], "Drag", 1)
  soft(I[2], "EmissionDirection", Enum.NormalId.Back)
  soft(I[2], "Enabled", true)
  soft(I[2], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[2], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[2], "FlipbookBlendFrames", false)
  soft(I[2], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[2], "LightInfluence", 0)
  soft(I[2], "Rate", 26)
  soft(I[2], "RotSpeed", NumberRange.new(-90, 90))
  soft(I[2], "Rotation", NumberRange.new(0, 360))
  soft(I[2], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0), NumberSequenceKeypoint.new(0.3, 0.95, 0.25), NumberSequenceKeypoint.new(0.65, 0.7, 0.2), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[2], "Speed", NumberRange.new(8, 15))
  soft(I[2], "SpreadAngle", Vector2.new(34, 60))
  I[2].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[2], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[2].Rate = 26
  I[2].Parent = I[1]
  I[3] = Instance.new("ParticleEmitter"); I[3].Name = "Spray"
  I[3]:SetAttribute("SimPath", "Wave.Spray")
  soft(I[3], "Acceleration", Vector3.new(0, -30, 14))
  soft(I[3], "Brightness", 6)
  soft(I[3], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[3], "EmissionDirection", Enum.NormalId.Back)
  soft(I[3], "Enabled", true)
  soft(I[3], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[3], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[3], "FlipbookStartRandom", true)
  soft(I[3], "Lifetime", NumberRange.new(0.45, 0.85))
  soft(I[3], "LightInfluence", 0)
  soft(I[3], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[3], "Rate", 34)
  soft(I[3], "Rotation", NumberRange.new(90, 90))
  soft(I[3], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.55, 0.2), NumberSequenceKeypoint.new(0.7, 0.4, 0.15), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[3], "Speed", NumberRange.new(12, 26))
  soft(I[3], "SpreadAngle", Vector2.new(50, 70))
  I[3].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[3], "ZOffset", 1)
  I[3].Rate = 34
  I[3].Parent = I[1]
  I[4] = Instance.new("ParticleEmitter"); I[4].Name = "Needle"
  I[4]:SetAttribute("SimPath", "Wave.Needle")
  soft(I[4], "Brightness", 4)
  soft(I[4], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[4], "EmissionDirection", Enum.NormalId.Back)
  soft(I[4], "Enabled", true)
  soft(I[4], "Lifetime", NumberRange.new(0.2, 0.36))
  soft(I[4], "LightEmission", 0.6)
  soft(I[4], "LightInfluence", 0)
  soft(I[4], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[4], "Rate", 30)
  soft(I[4], "Rotation", NumberRange.new(90, 90))
  soft(I[4], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.85, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[4], "Speed", NumberRange.new(24, 44))
  soft(I[4], "SpreadAngle", Vector2.new(40, 60))
  soft(I[4], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[4].Texture = tex(assets, "sim:spark_needle")
  I[4].Rate = 30
  I[4].Parent = I[1]
  I[5] = Instance.new("Part"); I[5].Name = "FanL"
  I[5]:SetAttribute("SimPath", "FanL")
  soft(I[5], "CFrame", CFrame.new(-2.7, 1.1, -2.6, 0.6157, -0.788, 0, 0.7405, 0.5785, -0.342, 0.2695, 0.2106, 0.9397))
  soft(I[5], "Size", Vector3.new(0.6, 0.4, 0.8))
  soft(I[5], "Transparency", 1)
  I[5].Anchored = true; I[5].CanCollide = false; I[5].CanQuery = false; I[5].CanTouch = false; I[5].CastShadow = false
  I[5].Parent = folder
  I[6] = Instance.new("ParticleEmitter"); I[6].Name = "Snow"
  I[6]:SetAttribute("SimPath", "FanL.Snow")
  soft(I[6], "Acceleration", Vector3.new(0, -26, 12))
  soft(I[6], "Brightness", 4.5)
  soft(I[6], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.6, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[6], "Drag", 1)
  soft(I[6], "Enabled", true)
  soft(I[6], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[6], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[6], "FlipbookBlendFrames", false)
  soft(I[6], "Lifetime", NumberRange.new(0.5, 0.9))
  soft(I[6], "LightInfluence", 0)
  soft(I[6], "Rate", 22)
  soft(I[6], "Rotation", NumberRange.new(0, 360))
  soft(I[6], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.35, 0.85, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[6], "Speed", NumberRange.new(11, 19))
  soft(I[6], "SpreadAngle", Vector2.new(14, 24))
  I[6].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[6], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[6].Rate = 22
  I[6].Parent = I[5]
  I[7] = Instance.new("ParticleEmitter"); I[7].Name = "Flake"
  I[7]:SetAttribute("SimPath", "FanL.Flake")
  soft(I[7], "Acceleration", Vector3.new(0, -14, 12))
  soft(I[7], "Brightness", 6)
  soft(I[7], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[7], "Drag", 1)
  soft(I[7], "Enabled", true)
  soft(I[7], "Lifetime", NumberRange.new(0.7, 1.1))
  soft(I[7], "LightEmission", 0.4)
  soft(I[7], "LightInfluence", 0)
  soft(I[7], "Rate", 7)
  soft(I[7], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[7], "Rotation", NumberRange.new(0, 360))
  soft(I[7], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.3, 0.55, 0.2), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[7], "Speed", NumberRange.new(9, 17))
  soft(I[7], "SpreadAngle", Vector2.new(30, 40))
  I[7].Texture = tex(assets, "sim:cc_flake")
  I[7].Rate = 7
  I[7].Parent = I[5]
  I[8] = Instance.new("Part"); I[8].Name = "FanR"
  I[8]:SetAttribute("SimPath", "FanR")
  soft(I[8], "CFrame", CFrame.new(2.7, 1.1, -2.6, 0.6157, 0.788, 0, -0.7405, 0.5785, -0.342, -0.2695, 0.2106, 0.9397))
  soft(I[8], "Size", Vector3.new(0.6, 0.4, 0.8))
  soft(I[8], "Transparency", 1)
  I[8].Anchored = true; I[8].CanCollide = false; I[8].CanQuery = false; I[8].CanTouch = false; I[8].CastShadow = false
  I[8].Parent = folder
  I[9] = Instance.new("ParticleEmitter"); I[9].Name = "Snow"
  I[9]:SetAttribute("SimPath", "FanR.Snow")
  soft(I[9], "Acceleration", Vector3.new(0, -26, 12))
  soft(I[9], "Brightness", 4.5)
  soft(I[9], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.6, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[9], "Drag", 1)
  soft(I[9], "Enabled", true)
  soft(I[9], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[9], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[9], "FlipbookBlendFrames", false)
  soft(I[9], "Lifetime", NumberRange.new(0.5, 0.9))
  soft(I[9], "LightInfluence", 0)
  soft(I[9], "Rate", 22)
  soft(I[9], "Rotation", NumberRange.new(0, 360))
  soft(I[9], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.35, 0.85, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[9], "Speed", NumberRange.new(11, 19))
  soft(I[9], "SpreadAngle", Vector2.new(14, 24))
  I[9].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[9], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[9].Rate = 22
  I[9].Parent = I[8]
  I[10] = Instance.new("ParticleEmitter"); I[10].Name = "Flake"
  I[10]:SetAttribute("SimPath", "FanR.Flake")
  soft(I[10], "Acceleration", Vector3.new(0, -14, 12))
  soft(I[10], "Brightness", 6)
  soft(I[10], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[10], "Drag", 1)
  soft(I[10], "Enabled", true)
  soft(I[10], "Lifetime", NumberRange.new(0.7, 1.1))
  soft(I[10], "LightEmission", 0.4)
  soft(I[10], "LightInfluence", 0)
  soft(I[10], "Rate", 7)
  soft(I[10], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[10], "Rotation", NumberRange.new(0, 360))
  soft(I[10], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.3, 0.55, 0.2), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[10], "Speed", NumberRange.new(9, 17))
  soft(I[10], "SpreadAngle", Vector2.new(30, 40))
  I[10].Texture = tex(assets, "sim:cc_flake")
  I[10].Rate = 7
  I[10].Parent = I[8]
  I[11] = meshPart(assets, "sim:plane"); I[11].Name = "Trail0"
  I[11]:SetAttribute("SimPath", "Trail0")
  soft(I[11], "CFrame", CFrame.new(0, 0.24, -2.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[11], "Size", Vector3.new(6.4, 0.05, 6.4))
  soft(I[11], "Color", Color3.new(1, 1, 1))
  soft(I[11], "Material", Enum.Material.SmoothPlastic)
  soft(I[11], "Transparency", 0.1)
  pcall(function() I[11].DoubleSided = true end)
  I[11].Anchored = true; I[11].CanCollide = false; I[11].CanQuery = false; I[11].CanTouch = false; I[11].CastShadow = false
  I[11].Parent = folder
  I[12] = Instance.new("SurfaceAppearance"); I[12].Name = "Look"
  I[12]:SetAttribute("SimPath", "Trail0.Look")
  soft(I[12], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[12], "Color", Color3.new(0.16, 0.68, 1))
  I[12].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[12], tex(assets, "sim:cc_frost__em"))
  soft(I[12], "EmissiveStrength", 1.8)
  soft(I[12], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[12].Parent = I[11]
  I[13] = meshPart(assets, "sim:plane"); I[13].Name = "Trail1"
  I[13]:SetAttribute("SimPath", "Trail1")
  soft(I[13], "CFrame", CFrame.new(0, 0.25, 13.75, 0.5, 0, 0.866, 0, 1, 0, -0.866, 0, 0.5))
  soft(I[13], "Size", Vector3.new(6.4, 0.05, 6.4))
  soft(I[13], "Color", Color3.new(1, 1, 1))
  soft(I[13], "Material", Enum.Material.SmoothPlastic)
  soft(I[13], "Transparency", 0.7)
  pcall(function() I[13].DoubleSided = true end)
  I[13].Anchored = true; I[13].CanCollide = false; I[13].CanQuery = false; I[13].CanTouch = false; I[13].CastShadow = false
  I[13].Parent = folder
  I[14] = Instance.new("SurfaceAppearance"); I[14].Name = "Look"
  I[14]:SetAttribute("SimPath", "Trail1.Look")
  soft(I[14], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[14], "Color", Color3.new(0.05, 0.3, 1))
  I[14].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[14], tex(assets, "sim:cc_frost__em"))
  soft(I[14], "EmissiveStrength", 1.8)
  soft(I[14], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[14].Parent = I[13]
  I[15] = meshPart(assets, "sim:plane"); I[15].Name = "Trail2"
  I[15]:SetAttribute("SimPath", "Trail2")
  soft(I[15], "CFrame", CFrame.new(0, 0.26, 10.5, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5))
  soft(I[15], "Size", Vector3.new(6.4, 0.05, 6.4))
  soft(I[15], "Color", Color3.new(1, 1, 1))
  soft(I[15], "Material", Enum.Material.SmoothPlastic)
  soft(I[15], "Transparency", 0.4)
  pcall(function() I[15].DoubleSided = true end)
  I[15].Anchored = true; I[15].CanCollide = false; I[15].CanQuery = false; I[15].CanTouch = false; I[15].CastShadow = false
  I[15].Parent = folder
  I[16] = Instance.new("SurfaceAppearance"); I[16].Name = "Look"
  I[16]:SetAttribute("SimPath", "Trail2.Look")
  soft(I[16], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[16], "Color", Color3.new(0.16, 0.68, 1))
  I[16].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[16], tex(assets, "sim:cc_frost__em"))
  soft(I[16], "EmissiveStrength", 1.8)
  soft(I[16], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[16].Parent = I[15]
  I[17] = meshPart(assets, "sim:plane"); I[17].Name = "Trail3"
  I[17]:SetAttribute("SimPath", "Trail3")
  soft(I[17], "CFrame", CFrame.new(0, 0.27, 7.25, -1, 0, 0, 0, 1, 0, 0, 0, -1))
  soft(I[17], "Size", Vector3.new(6.4, 0.05, 6.4))
  soft(I[17], "Color", Color3.new(1, 1, 1))
  soft(I[17], "Material", Enum.Material.SmoothPlastic)
  soft(I[17], "Transparency", 0.1)
  pcall(function() I[17].DoubleSided = true end)
  I[17].Anchored = true; I[17].CanCollide = false; I[17].CanQuery = false; I[17].CanTouch = false; I[17].CastShadow = false
  I[17].Parent = folder
  I[18] = Instance.new("SurfaceAppearance"); I[18].Name = "Look"
  I[18]:SetAttribute("SimPath", "Trail3.Look")
  soft(I[18], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[18], "Color", Color3.new(0.05, 0.3, 1))
  I[18].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[18], tex(assets, "sim:cc_frost__em"))
  soft(I[18], "EmissiveStrength", 1.8)
  soft(I[18], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[18].Parent = I[17]
  I[19] = meshPart(assets, "sim:plane"); I[19].Name = "Trail4"
  I[19]:SetAttribute("SimPath", "Trail4")
  soft(I[19], "CFrame", CFrame.new(0, 0.28, 4, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5))
  soft(I[19], "Size", Vector3.new(6.4, 0.05, 6.4))
  soft(I[19], "Color", Color3.new(1, 1, 1))
  soft(I[19], "Material", Enum.Material.SmoothPlastic)
  soft(I[19], "Transparency", 0.1)
  pcall(function() I[19].DoubleSided = true end)
  I[19].Anchored = true; I[19].CanCollide = false; I[19].CanQuery = false; I[19].CanTouch = false; I[19].CastShadow = false
  I[19].Parent = folder
  I[20] = Instance.new("SurfaceAppearance"); I[20].Name = "Look"
  I[20]:SetAttribute("SimPath", "Trail4.Look")
  soft(I[20], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[20], "Color", Color3.new(0.16, 0.68, 1))
  I[20].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[20], tex(assets, "sim:cc_frost__em"))
  soft(I[20], "EmissiveStrength", 1.8)
  soft(I[20], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[20].Parent = I[19]
  I[21] = meshPart(assets, "sim:plane"); I[21].Name = "Trail5"
  I[21]:SetAttribute("SimPath", "Trail5")
  soft(I[21], "CFrame", CFrame.new(0, 0.29, 0.75, 0.5, 0, -0.866, 0, 1, 0, 0.866, 0, 0.5))
  soft(I[21], "Size", Vector3.new(6.4, 0.05, 6.4))
  soft(I[21], "Color", Color3.new(1, 1, 1))
  soft(I[21], "Material", Enum.Material.SmoothPlastic)
  soft(I[21], "Transparency", 0.1)
  pcall(function() I[21].DoubleSided = true end)
  I[21].Anchored = true; I[21].CanCollide = false; I[21].CanQuery = false; I[21].CanTouch = false; I[21].CastShadow = false
  I[21].Parent = folder
  I[22] = Instance.new("SurfaceAppearance"); I[22].Name = "Look"
  I[22]:SetAttribute("SimPath", "Trail5.Look")
  soft(I[22], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[22], "Color", Color3.new(0.05, 0.3, 1))
  I[22].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[22], tex(assets, "sim:cc_frost__em"))
  soft(I[22], "EmissiveStrength", 1.8)
  soft(I[22], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[22].Parent = I[21]
  I[23] = Instance.new("Part"); I[23].Name = "Wind00"
  I[23]:SetAttribute("SimPath", "Wind00")
  soft(I[23], "CFrame", CFrame.new(-1.82, 2.08, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[23], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[23], "Transparency", 1)
  I[23].Anchored = true; I[23].CanCollide = false; I[23].CanQuery = false; I[23].CanTouch = false; I[23].CastShadow = false
  I[23].Parent = folder
  I[24] = Instance.new("Attachment"); I[24].Name = "T0"
  I[24]:SetAttribute("SimPath", "Wind00.T0")
  soft(I[24], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[24].Parent = I[23]
  I[25] = Instance.new("Attachment"); I[25].Name = "T1"
  I[25]:SetAttribute("SimPath", "Wind00.T1")
  soft(I[25], "CFrame", CFrame.new(0, -0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[25].Parent = I[23]
  I[26] = Instance.new("Trail"); I[26].Name = "Trail"
  I[26]:SetAttribute("SimPath", "Wind00.Trail")
  soft(I[26], "Brightness", 4)
  soft(I[26], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[26], "Enabled", true)
  soft(I[26], "FaceCamera", true)
  soft(I[26], "Lifetime", 0.2)
  soft(I[26], "LightEmission", 0.3)
  soft(I[26], "LightInfluence", 0)
  soft(I[26], "MinLength", 0.05)
  I[26].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[26], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[26], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[26].Parent = I[23]
  I[27] = Instance.new("Part"); I[27].Name = "Wind01"
  I[27]:SetAttribute("SimPath", "Wind01")
  soft(I[27], "CFrame", CFrame.new(-1.82, 2.08, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[27], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[27], "Transparency", 1)
  I[27].Anchored = true; I[27].CanCollide = false; I[27].CanQuery = false; I[27].CanTouch = false; I[27].CastShadow = false
  I[27].Parent = folder
  I[28] = Instance.new("Attachment"); I[28].Name = "T0"
  I[28]:SetAttribute("SimPath", "Wind01.T0")
  soft(I[28], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[28].Parent = I[27]
  I[29] = Instance.new("Attachment"); I[29].Name = "T1"
  I[29]:SetAttribute("SimPath", "Wind01.T1")
  soft(I[29], "CFrame", CFrame.new(0, -0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[29].Parent = I[27]
  I[30] = Instance.new("Trail"); I[30].Name = "Trail"
  I[30]:SetAttribute("SimPath", "Wind01.Trail")
  soft(I[30], "Brightness", 4)
  soft(I[30], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[30], "Enabled", true)
  soft(I[30], "FaceCamera", true)
  soft(I[30], "Lifetime", 0.2)
  soft(I[30], "LightEmission", 0.3)
  soft(I[30], "LightInfluence", 0)
  soft(I[30], "MinLength", 0.05)
  I[30].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[30], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[30], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[30].Parent = I[27]
  I[31] = Instance.new("Part"); I[31].Name = "Wind02"
  I[31]:SetAttribute("SimPath", "Wind02")
  soft(I[31], "CFrame", CFrame.new(-1.82, 2.08, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[31], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[31], "Transparency", 1)
  I[31].Anchored = true; I[31].CanCollide = false; I[31].CanQuery = false; I[31].CanTouch = false; I[31].CastShadow = false
  I[31].Parent = folder
  I[32] = Instance.new("Attachment"); I[32].Name = "T0"
  I[32]:SetAttribute("SimPath", "Wind02.T0")
  soft(I[32], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[32].Parent = I[31]
  I[33] = Instance.new("Attachment"); I[33].Name = "T1"
  I[33]:SetAttribute("SimPath", "Wind02.T1")
  soft(I[33], "CFrame", CFrame.new(0, -0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[33].Parent = I[31]
  I[34] = Instance.new("Trail"); I[34].Name = "Trail"
  I[34]:SetAttribute("SimPath", "Wind02.Trail")
  soft(I[34], "Brightness", 4)
  soft(I[34], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[34], "Enabled", true)
  soft(I[34], "FaceCamera", true)
  soft(I[34], "Lifetime", 0.2)
  soft(I[34], "LightEmission", 0.3)
  soft(I[34], "LightInfluence", 0)
  soft(I[34], "MinLength", 0.05)
  I[34].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[34], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[34], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[34].Parent = I[31]
  I[35] = Instance.new("Part"); I[35].Name = "Wind10"
  I[35]:SetAttribute("SimPath", "Wind10")
  soft(I[35], "CFrame", CFrame.new(1.82, 2.56, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[35], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[35], "Transparency", 1)
  I[35].Anchored = true; I[35].CanCollide = false; I[35].CanQuery = false; I[35].CanTouch = false; I[35].CastShadow = false
  I[35].Parent = folder
  I[36] = Instance.new("Attachment"); I[36].Name = "T0"
  I[36]:SetAttribute("SimPath", "Wind10.T0")
  soft(I[36], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[36].Parent = I[35]
  I[37] = Instance.new("Attachment"); I[37].Name = "T1"
  I[37]:SetAttribute("SimPath", "Wind10.T1")
  soft(I[37], "CFrame", CFrame.new(0, -0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[37].Parent = I[35]
  I[38] = Instance.new("Trail"); I[38].Name = "Trail"
  I[38]:SetAttribute("SimPath", "Wind10.Trail")
  soft(I[38], "Brightness", 4)
  soft(I[38], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[38], "Enabled", true)
  soft(I[38], "FaceCamera", true)
  soft(I[38], "Lifetime", 0.2)
  soft(I[38], "LightEmission", 0.3)
  soft(I[38], "LightInfluence", 0)
  soft(I[38], "MinLength", 0.05)
  I[38].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[38], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[38], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[38].Parent = I[35]
  I[39] = Instance.new("Part"); I[39].Name = "Wind11"
  I[39]:SetAttribute("SimPath", "Wind11")
  soft(I[39], "CFrame", CFrame.new(1.82, 2.56, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[39], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[39], "Transparency", 1)
  I[39].Anchored = true; I[39].CanCollide = false; I[39].CanQuery = false; I[39].CanTouch = false; I[39].CastShadow = false
  I[39].Parent = folder
  I[40] = Instance.new("Attachment"); I[40].Name = "T0"
  I[40]:SetAttribute("SimPath", "Wind11.T0")
  soft(I[40], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[40].Parent = I[39]
  I[41] = Instance.new("Attachment"); I[41].Name = "T1"
  I[41]:SetAttribute("SimPath", "Wind11.T1")
  soft(I[41], "CFrame", CFrame.new(0, -0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[41].Parent = I[39]
  I[42] = Instance.new("Trail"); I[42].Name = "Trail"
  I[42]:SetAttribute("SimPath", "Wind11.Trail")
  soft(I[42], "Brightness", 4)
  soft(I[42], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[42], "Enabled", true)
  soft(I[42], "FaceCamera", true)
  soft(I[42], "Lifetime", 0.2)
  soft(I[42], "LightEmission", 0.3)
  soft(I[42], "LightInfluence", 0)
  soft(I[42], "MinLength", 0.05)
  I[42].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[42], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[42], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[42].Parent = I[39]
  I[43] = Instance.new("Part"); I[43].Name = "Wind12"
  I[43]:SetAttribute("SimPath", "Wind12")
  soft(I[43], "CFrame", CFrame.new(1.82, 2.56, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[43], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[43], "Transparency", 1)
  I[43].Anchored = true; I[43].CanCollide = false; I[43].CanQuery = false; I[43].CanTouch = false; I[43].CastShadow = false
  I[43].Parent = folder
  I[44] = Instance.new("Attachment"); I[44].Name = "T0"
  I[44]:SetAttribute("SimPath", "Wind12.T0")
  soft(I[44], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[44].Parent = I[43]
  I[45] = Instance.new("Attachment"); I[45].Name = "T1"
  I[45]:SetAttribute("SimPath", "Wind12.T1")
  soft(I[45], "CFrame", CFrame.new(0, -0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[45].Parent = I[43]
  I[46] = Instance.new("Trail"); I[46].Name = "Trail"
  I[46]:SetAttribute("SimPath", "Wind12.Trail")
  soft(I[46], "Brightness", 4)
  soft(I[46], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[46], "Enabled", true)
  soft(I[46], "FaceCamera", true)
  soft(I[46], "Lifetime", 0.2)
  soft(I[46], "LightEmission", 0.3)
  soft(I[46], "LightInfluence", 0)
  soft(I[46], "MinLength", 0.05)
  I[46].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[46], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[46], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[46].Parent = I[43]
  I[47] = Instance.new("Part"); I[47].Name = "Wind20"
  I[47]:SetAttribute("SimPath", "Wind20")
  soft(I[47], "CFrame", CFrame.new(-1.12, 3.92, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[47], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[47], "Transparency", 1)
  I[47].Anchored = true; I[47].CanCollide = false; I[47].CanQuery = false; I[47].CanTouch = false; I[47].CastShadow = false
  I[47].Parent = folder
  I[48] = Instance.new("Attachment"); I[48].Name = "T0"
  I[48]:SetAttribute("SimPath", "Wind20.T0")
  soft(I[48], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[48].Parent = I[47]
  I[49] = Instance.new("Attachment"); I[49].Name = "T1"
  I[49]:SetAttribute("SimPath", "Wind20.T1")
  soft(I[49], "CFrame", CFrame.new(0, -0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[49].Parent = I[47]
  I[50] = Instance.new("Trail"); I[50].Name = "Trail"
  I[50]:SetAttribute("SimPath", "Wind20.Trail")
  soft(I[50], "Brightness", 4)
  soft(I[50], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[50], "Enabled", true)
  soft(I[50], "FaceCamera", true)
  soft(I[50], "Lifetime", 0.2)
  soft(I[50], "LightEmission", 0.3)
  soft(I[50], "LightInfluence", 0)
  soft(I[50], "MinLength", 0.05)
  I[50].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[50], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[50], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[50].Parent = I[47]
  I[51] = Instance.new("Part"); I[51].Name = "Wind21"
  I[51]:SetAttribute("SimPath", "Wind21")
  soft(I[51], "CFrame", CFrame.new(-1.12, 3.92, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[51], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[51], "Transparency", 1)
  I[51].Anchored = true; I[51].CanCollide = false; I[51].CanQuery = false; I[51].CanTouch = false; I[51].CastShadow = false
  I[51].Parent = folder
  I[52] = Instance.new("Attachment"); I[52].Name = "T0"
  I[52]:SetAttribute("SimPath", "Wind21.T0")
  soft(I[52], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[52].Parent = I[51]
  I[53] = Instance.new("Attachment"); I[53].Name = "T1"
  I[53]:SetAttribute("SimPath", "Wind21.T1")
  soft(I[53], "CFrame", CFrame.new(0, -0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[53].Parent = I[51]
  I[54] = Instance.new("Trail"); I[54].Name = "Trail"
  I[54]:SetAttribute("SimPath", "Wind21.Trail")
  soft(I[54], "Brightness", 4)
  soft(I[54], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[54], "Enabled", true)
  soft(I[54], "FaceCamera", true)
  soft(I[54], "Lifetime", 0.2)
  soft(I[54], "LightEmission", 0.3)
  soft(I[54], "LightInfluence", 0)
  soft(I[54], "MinLength", 0.05)
  I[54].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[54], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[54], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[54].Parent = I[51]
  I[55] = Instance.new("Part"); I[55].Name = "Wind22"
  I[55]:SetAttribute("SimPath", "Wind22")
  soft(I[55], "CFrame", CFrame.new(-1.12, 3.92, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[55], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[55], "Transparency", 1)
  I[55].Anchored = true; I[55].CanCollide = false; I[55].CanQuery = false; I[55].CanTouch = false; I[55].CastShadow = false
  I[55].Parent = folder
  I[56] = Instance.new("Attachment"); I[56].Name = "T0"
  I[56]:SetAttribute("SimPath", "Wind22.T0")
  soft(I[56], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[56].Parent = I[55]
  I[57] = Instance.new("Attachment"); I[57].Name = "T1"
  I[57]:SetAttribute("SimPath", "Wind22.T1")
  soft(I[57], "CFrame", CFrame.new(0, -0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[57].Parent = I[55]
  I[58] = Instance.new("Trail"); I[58].Name = "Trail"
  I[58]:SetAttribute("SimPath", "Wind22.Trail")
  soft(I[58], "Brightness", 4)
  soft(I[58], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[58], "Enabled", true)
  soft(I[58], "FaceCamera", true)
  soft(I[58], "Lifetime", 0.2)
  soft(I[58], "LightEmission", 0.3)
  soft(I[58], "LightInfluence", 0)
  soft(I[58], "MinLength", 0.05)
  I[58].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[58], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[58], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[58].Parent = I[55]
  I[59] = Instance.new("Part"); I[59].Name = "Wind30"
  I[59]:SetAttribute("SimPath", "Wind30")
  soft(I[59], "CFrame", CFrame.new(1.19, 4.24, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[59], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[59], "Transparency", 1)
  I[59].Anchored = true; I[59].CanCollide = false; I[59].CanQuery = false; I[59].CanTouch = false; I[59].CastShadow = false
  I[59].Parent = folder
  I[60] = Instance.new("Attachment"); I[60].Name = "T0"
  I[60]:SetAttribute("SimPath", "Wind30.T0")
  soft(I[60], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[60].Parent = I[59]
  I[61] = Instance.new("Attachment"); I[61].Name = "T1"
  I[61]:SetAttribute("SimPath", "Wind30.T1")
  soft(I[61], "CFrame", CFrame.new(0, -0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[61].Parent = I[59]
  I[62] = Instance.new("Trail"); I[62].Name = "Trail"
  I[62]:SetAttribute("SimPath", "Wind30.Trail")
  soft(I[62], "Brightness", 4)
  soft(I[62], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[62], "Enabled", true)
  soft(I[62], "FaceCamera", true)
  soft(I[62], "Lifetime", 0.2)
  soft(I[62], "LightEmission", 0.3)
  soft(I[62], "LightInfluence", 0)
  soft(I[62], "MinLength", 0.05)
  I[62].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[62], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[62], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[62].Parent = I[59]
  I[63] = Instance.new("Part"); I[63].Name = "Wind31"
  I[63]:SetAttribute("SimPath", "Wind31")
  soft(I[63], "CFrame", CFrame.new(1.19, 4.24, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[63], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[63], "Transparency", 1)
  I[63].Anchored = true; I[63].CanCollide = false; I[63].CanQuery = false; I[63].CanTouch = false; I[63].CastShadow = false
  I[63].Parent = folder
  I[64] = Instance.new("Attachment"); I[64].Name = "T0"
  I[64]:SetAttribute("SimPath", "Wind31.T0")
  soft(I[64], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[64].Parent = I[63]
  I[65] = Instance.new("Attachment"); I[65].Name = "T1"
  I[65]:SetAttribute("SimPath", "Wind31.T1")
  soft(I[65], "CFrame", CFrame.new(0, -0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[65].Parent = I[63]
  I[66] = Instance.new("Trail"); I[66].Name = "Trail"
  I[66]:SetAttribute("SimPath", "Wind31.Trail")
  soft(I[66], "Brightness", 4)
  soft(I[66], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[66], "Enabled", true)
  soft(I[66], "FaceCamera", true)
  soft(I[66], "Lifetime", 0.2)
  soft(I[66], "LightEmission", 0.3)
  soft(I[66], "LightInfluence", 0)
  soft(I[66], "MinLength", 0.05)
  I[66].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[66], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[66], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[66].Parent = I[63]
  I[67] = Instance.new("Part"); I[67].Name = "Wind32"
  I[67]:SetAttribute("SimPath", "Wind32")
  soft(I[67], "CFrame", CFrame.new(1.19, 4.24, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[67], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[67], "Transparency", 1)
  I[67].Anchored = true; I[67].CanCollide = false; I[67].CanQuery = false; I[67].CanTouch = false; I[67].CastShadow = false
  I[67].Parent = folder
  I[68] = Instance.new("Attachment"); I[68].Name = "T0"
  I[68]:SetAttribute("SimPath", "Wind32.T0")
  soft(I[68], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[68].Parent = I[67]
  I[69] = Instance.new("Attachment"); I[69].Name = "T1"
  I[69]:SetAttribute("SimPath", "Wind32.T1")
  soft(I[69], "CFrame", CFrame.new(0, -0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[69].Parent = I[67]
  I[70] = Instance.new("Trail"); I[70].Name = "Trail"
  I[70]:SetAttribute("SimPath", "Wind32.Trail")
  soft(I[70], "Brightness", 4)
  soft(I[70], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[70], "Enabled", true)
  soft(I[70], "FaceCamera", true)
  soft(I[70], "Lifetime", 0.2)
  soft(I[70], "LightEmission", 0.3)
  soft(I[70], "LightInfluence", 0)
  soft(I[70], "MinLength", 0.05)
  I[70].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[70], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[70], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[70].Parent = I[67]
  I[71] = Instance.new("Part"); I[71].Name = "Wind40"
  I[71]:SetAttribute("SimPath", "Wind40")
  soft(I[71], "CFrame", CFrame.new(-2.17, 1.04, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[71], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[71], "Transparency", 1)
  I[71].Anchored = true; I[71].CanCollide = false; I[71].CanQuery = false; I[71].CanTouch = false; I[71].CastShadow = false
  I[71].Parent = folder
  I[72] = Instance.new("Attachment"); I[72].Name = "T0"
  I[72]:SetAttribute("SimPath", "Wind40.T0")
  soft(I[72], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[72].Parent = I[71]
  I[73] = Instance.new("Attachment"); I[73].Name = "T1"
  I[73]:SetAttribute("SimPath", "Wind40.T1")
  soft(I[73], "CFrame", CFrame.new(0, -0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[73].Parent = I[71]
  I[74] = Instance.new("Trail"); I[74].Name = "Trail"
  I[74]:SetAttribute("SimPath", "Wind40.Trail")
  soft(I[74], "Brightness", 4)
  soft(I[74], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[74], "Enabled", true)
  soft(I[74], "FaceCamera", true)
  soft(I[74], "Lifetime", 0.2)
  soft(I[74], "LightEmission", 0.3)
  soft(I[74], "LightInfluence", 0)
  soft(I[74], "MinLength", 0.05)
  I[74].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[74], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[74], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[74].Parent = I[71]
  I[75] = Instance.new("Part"); I[75].Name = "Wind41"
  I[75]:SetAttribute("SimPath", "Wind41")
  soft(I[75], "CFrame", CFrame.new(-2.17, 1.04, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[75], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[75], "Transparency", 1)
  I[75].Anchored = true; I[75].CanCollide = false; I[75].CanQuery = false; I[75].CanTouch = false; I[75].CastShadow = false
  I[75].Parent = folder
  I[76] = Instance.new("Attachment"); I[76].Name = "T0"
  I[76]:SetAttribute("SimPath", "Wind41.T0")
  soft(I[76], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[76].Parent = I[75]
  I[77] = Instance.new("Attachment"); I[77].Name = "T1"
  I[77]:SetAttribute("SimPath", "Wind41.T1")
  soft(I[77], "CFrame", CFrame.new(0, -0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[77].Parent = I[75]
  I[78] = Instance.new("Trail"); I[78].Name = "Trail"
  I[78]:SetAttribute("SimPath", "Wind41.Trail")
  soft(I[78], "Brightness", 4)
  soft(I[78], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[78], "Enabled", true)
  soft(I[78], "FaceCamera", true)
  soft(I[78], "Lifetime", 0.2)
  soft(I[78], "LightEmission", 0.3)
  soft(I[78], "LightInfluence", 0)
  soft(I[78], "MinLength", 0.05)
  I[78].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[78], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[78], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[78].Parent = I[75]
  I[79] = Instance.new("Part"); I[79].Name = "Wind42"
  I[79]:SetAttribute("SimPath", "Wind42")
  soft(I[79], "CFrame", CFrame.new(-2.17, 1.04, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[79], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[79], "Transparency", 1)
  I[79].Anchored = true; I[79].CanCollide = false; I[79].CanQuery = false; I[79].CanTouch = false; I[79].CastShadow = false
  I[79].Parent = folder
  I[80] = Instance.new("Attachment"); I[80].Name = "T0"
  I[80]:SetAttribute("SimPath", "Wind42.T0")
  soft(I[80], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[80].Parent = I[79]
  I[81] = Instance.new("Attachment"); I[81].Name = "T1"
  I[81]:SetAttribute("SimPath", "Wind42.T1")
  soft(I[81], "CFrame", CFrame.new(0, -0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[81].Parent = I[79]
  I[82] = Instance.new("Trail"); I[82].Name = "Trail"
  I[82]:SetAttribute("SimPath", "Wind42.Trail")
  soft(I[82], "Brightness", 4)
  soft(I[82], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[82], "Enabled", true)
  soft(I[82], "FaceCamera", true)
  soft(I[82], "Lifetime", 0.2)
  soft(I[82], "LightEmission", 0.3)
  soft(I[82], "LightInfluence", 0)
  soft(I[82], "MinLength", 0.05)
  I[82].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[82], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[82], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[82].Parent = I[79]
  I[83] = Instance.new("Part"); I[83].Name = "Wind50"
  I[83]:SetAttribute("SimPath", "Wind50")
  soft(I[83], "CFrame", CFrame.new(2.17, 1.28, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[83], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[83], "Transparency", 1)
  I[83].Anchored = true; I[83].CanCollide = false; I[83].CanQuery = false; I[83].CanTouch = false; I[83].CastShadow = false
  I[83].Parent = folder
  I[84] = Instance.new("Attachment"); I[84].Name = "T0"
  I[84]:SetAttribute("SimPath", "Wind50.T0")
  soft(I[84], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[84].Parent = I[83]
  I[85] = Instance.new("Attachment"); I[85].Name = "T1"
  I[85]:SetAttribute("SimPath", "Wind50.T1")
  soft(I[85], "CFrame", CFrame.new(0, -0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[85].Parent = I[83]
  I[86] = Instance.new("Trail"); I[86].Name = "Trail"
  I[86]:SetAttribute("SimPath", "Wind50.Trail")
  soft(I[86], "Brightness", 4)
  soft(I[86], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[86], "Enabled", true)
  soft(I[86], "FaceCamera", true)
  soft(I[86], "Lifetime", 0.2)
  soft(I[86], "LightEmission", 0.3)
  soft(I[86], "LightInfluence", 0)
  soft(I[86], "MinLength", 0.05)
  I[86].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[86], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[86], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[86].Parent = I[83]
  I[87] = Instance.new("Part"); I[87].Name = "Wind51"
  I[87]:SetAttribute("SimPath", "Wind51")
  soft(I[87], "CFrame", CFrame.new(2.17, 1.28, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[87], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[87], "Transparency", 1)
  I[87].Anchored = true; I[87].CanCollide = false; I[87].CanQuery = false; I[87].CanTouch = false; I[87].CastShadow = false
  I[87].Parent = folder
  I[88] = Instance.new("Attachment"); I[88].Name = "T0"
  I[88]:SetAttribute("SimPath", "Wind51.T0")
  soft(I[88], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[88].Parent = I[87]
  I[89] = Instance.new("Attachment"); I[89].Name = "T1"
  I[89]:SetAttribute("SimPath", "Wind51.T1")
  soft(I[89], "CFrame", CFrame.new(0, -0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[89].Parent = I[87]
  I[90] = Instance.new("Trail"); I[90].Name = "Trail"
  I[90]:SetAttribute("SimPath", "Wind51.Trail")
  soft(I[90], "Brightness", 4)
  soft(I[90], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[90], "Enabled", true)
  soft(I[90], "FaceCamera", true)
  soft(I[90], "Lifetime", 0.2)
  soft(I[90], "LightEmission", 0.3)
  soft(I[90], "LightInfluence", 0)
  soft(I[90], "MinLength", 0.05)
  I[90].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[90], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[90], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[90].Parent = I[87]
  I[91] = Instance.new("Part"); I[91].Name = "Wind52"
  I[91]:SetAttribute("SimPath", "Wind52")
  soft(I[91], "CFrame", CFrame.new(2.17, 1.28, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[91], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[91], "Transparency", 1)
  I[91].Anchored = true; I[91].CanCollide = false; I[91].CanQuery = false; I[91].CanTouch = false; I[91].CastShadow = false
  I[91].Parent = folder
  I[92] = Instance.new("Attachment"); I[92].Name = "T0"
  I[92]:SetAttribute("SimPath", "Wind52.T0")
  soft(I[92], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[92].Parent = I[91]
  I[93] = Instance.new("Attachment"); I[93].Name = "T1"
  I[93]:SetAttribute("SimPath", "Wind52.T1")
  soft(I[93], "CFrame", CFrame.new(0, -0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[93].Parent = I[91]
  I[94] = Instance.new("Trail"); I[94].Name = "Trail"
  I[94]:SetAttribute("SimPath", "Wind52.Trail")
  soft(I[94], "Brightness", 4)
  soft(I[94], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[94], "Enabled", true)
  soft(I[94], "FaceCamera", true)
  soft(I[94], "Lifetime", 0.2)
  soft(I[94], "LightEmission", 0.3)
  soft(I[94], "LightInfluence", 0)
  soft(I[94], "MinLength", 0.05)
  I[94].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[94], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[94], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[94].Parent = I[91]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind00.T0" then I[26].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind00.T1" then I[26].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind01.T0" then I[30].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind01.T1" then I[30].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind02.T0" then I[34].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind02.T1" then I[34].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind10.T0" then I[38].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind10.T1" then I[38].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind11.T0" then I[42].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind11.T1" then I[42].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind12.T0" then I[46].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind12.T1" then I[46].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind20.T0" then I[50].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind20.T1" then I[50].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind21.T0" then I[54].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind21.T1" then I[54].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind22.T0" then I[58].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind22.T1" then I[58].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind30.T0" then I[62].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind30.T1" then I[62].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind31.T0" then I[66].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind31.T1" then I[66].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind32.T0" then I[70].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind32.T1" then I[70].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind40.T0" then I[74].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind40.T1" then I[74].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind41.T0" then I[78].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind41.T1" then I[78].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind42.T0" then I[82].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind42.T1" then I[82].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind50.T0" then I[86].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind50.T1" then I[86].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind51.T0" then I[90].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind51.T1" then I[90].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind52.T0" then I[94].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind52.T1" then I[94].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(13.5, 7.2, -7.5), Vector3.new(0, 1.9, 3)); cam.FieldOfView = 52 end
  task.delay(0.0000, function() local x = find(h, "Wave.Front"); if not x then return end; x.Rate = 26 end)
  task.delay(0.0000, function() local x = find(h, "Wave.Front"); if not x then return end; x.Enabled = true task.delay(3.6, function() local x = find(h, "Wave.Front"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0000, function() local x = find(h, "Wave.Spray"); if not x then return end; x.Rate = 34 end)
  task.delay(0.0000, function() local x = find(h, "Wave.Spray"); if not x then return end; x.Enabled = true task.delay(3.6, function() local x = find(h, "Wave.Spray"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0000, function() local x = find(h, "Wave.Needle"); if not x then return end; x.Rate = 30 end)
  task.delay(0.0000, function() local x = find(h, "Wave.Needle"); if not x then return end; x.Enabled = true task.delay(3.6, function() local x = find(h, "Wave.Needle"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0000, function() local x = find(h, "FanL.Snow"); if not x then return end; x.Rate = 22 end)
  task.delay(0.0000, function() local x = find(h, "FanL.Snow"); if not x then return end; x.Enabled = true task.delay(3.6, function() local x = find(h, "FanL.Snow"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0000, function() local x = find(h, "FanL.Flake"); if not x then return end; x.Rate = 7 end)
  task.delay(0.0000, function() local x = find(h, "FanL.Flake"); if not x then return end; x.Enabled = true task.delay(3.6, function() local x = find(h, "FanL.Flake"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0000, function() local x = find(h, "FanR.Snow"); if not x then return end; x.Rate = 22 end)
  task.delay(0.0000, function() local x = find(h, "FanR.Snow"); if not x then return end; x.Enabled = true task.delay(3.6, function() local x = find(h, "FanR.Snow"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0000, function() local x = find(h, "FanR.Flake"); if not x then return end; x.Rate = 7 end)
  task.delay(0.0000, function() local x = find(h, "FanR.Flake"); if not x then return end; x.Enabled = true task.delay(3.6, function() local x = find(h, "FanR.Flake"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0000, function() local x = find(h, "Trail0"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.24, 17, 1, 0, 0, 0, 1, 0, 0, 0, 1) end)
  task.delay(0.0000, function() local x = find(h, "Trail0"); if not x then return end; x.Transparency = 1 end)
  task.delay(0.0000, function() local x = find(h, "Trail0"); TweenService:Create(x, TweenInfo.new(0.25, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.24, 17, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 0.24, 17, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.0000, function() local x = find(h, "Trail0"); TweenService:Create(x, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.0000, function() local x = find(h, "Trail0"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.24, -2.5, 1, 0, 0, 0, 1, 0, 0, 0, 1) end)
  task.delay(0.0000, function() local x = find(h, "Trail0"); TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.24, 17, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 0.24, 17, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.0000, function() local x = find(h, "Trail0"); x.Transparency = 0.1; TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.0000, function() local x = find(h, "Trail1"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.25, 13.75, 0.5, 0, 0.866, 0, 1, 0, -0.866, 0, 0.5) end)
  task.delay(0.0000, function() local x = find(h, "Trail1"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(0.0000, function() local x = find(h, "Trail1"); TweenService:Create(x, TweenInfo.new(0.19999999999999996, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.25, 17, 0.5, 0, 0.866, 0, 1, 0, -0.866, 0, 0.5) or CFrame.new(0, 0.25, 17, 0.5, 0, 0.866, 0, 1, 0, -0.866, 0, 0.5)}):Play() end)
  task.delay(0.0000, function() local x = find(h, "Trail1"); TweenService:Create(x, TweenInfo.new(0.19999999999999996, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.0000, function() local x = find(h, "Trail2"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.26, 10.5, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) end)
  task.delay(0.0000, function() local x = find(h, "Trail2"); if not x then return end; x.Transparency = 0.4 end)
  task.delay(0.0000, function() local x = find(h, "Trail2"); TweenService:Create(x, TweenInfo.new(0.3999999999999999, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.26, 17, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) or CFrame.new(0, 0.26, 17, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5)}):Play() end)
  task.delay(0.0000, function() local x = find(h, "Trail2"); TweenService:Create(x, TweenInfo.new(0.3999999999999999, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.0000, function() local x = find(h, "Trail3"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.27, 7.25, -1, 0, 0, 0, 1, 0, 0, 0, -1) end)
  task.delay(0.0000, function() local x = find(h, "Trail3"); if not x then return end; x.Transparency = 0.1 end)
  task.delay(0.0000, function() local x = find(h, "Trail3"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.27, 17, -1, 0, 0, 0, 1, 0, 0, 0, -1) or CFrame.new(0, 0.27, 17, -1, 0, 0, 0, 1, 0, 0, 0, -1)}):Play() end)
  task.delay(0.0000, function() local x = find(h, "Trail3"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.0000, function() local x = find(h, "Trail4"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.28, 4, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) end)
  task.delay(0.0000, function() local x = find(h, "Trail4"); if not x then return end; x.Transparency = 0.1 end)
  task.delay(0.0000, function() local x = find(h, "Trail4"); TweenService:Create(x, TweenInfo.new(0.7999999999999999, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.28, 17, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) or CFrame.new(0, 0.28, 17, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5)}):Play() end)
  task.delay(0.0000, function() local x = find(h, "Trail4"); TweenService:Create(x, TweenInfo.new(0.7999999999999999, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.0000, function() local x = find(h, "Trail5"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.29, 0.75, 0.5, 0, -0.866, 0, 1, 0, 0.866, 0, 0.5) end)
  task.delay(0.0000, function() local x = find(h, "Trail5"); if not x then return end; x.Transparency = 0.1 end)
  task.delay(0.0000, function() local x = find(h, "Trail5"); TweenService:Create(x, TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.29, 17, 0.5, 0, -0.866, 0, 1, 0, 0.866, 0, 0.5) or CFrame.new(0, 0.29, 17, 0.5, 0, -0.866, 0, 1, 0, 0.866, 0, 0.5)}):Play() end)
  task.delay(0.0000, function() local x = find(h, "Trail5"); TweenService:Create(x, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.0000, function() local x = find(h, "Wind00"); local P = {Vector3.new(-1.8199999999999998, 2.08, -4), Vector3.new(-2.6, 2.6, 0), Vector3.new(-2.9899999999999998, 2.652, 6), Vector3.new(-3.12, 2.6, 12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.34, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0000, function() local x = find(h, "Wind00.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.2000, function() local x = find(h, "Trail1"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.25, -2.5, 0.5, 0, 0.866, 0, 1, 0, -0.866, 0, 0.5) end)
  task.delay(0.2000, function() local x = find(h, "Trail1"); TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.25, 17, 0.5, 0, 0.866, 0, 1, 0, -0.866, 0, 0.5) or CFrame.new(0, 0.25, 17, 0.5, 0, 0.866, 0, 1, 0, -0.866, 0, 0.5)}):Play() end)
  task.delay(0.2000, function() local x = find(h, "Trail1"); x.Transparency = 0.1; TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.2000, function() local x = find(h, "Wind10"); local P = {Vector3.new(1.8199999999999998, 2.5600000000000005, -4), Vector3.new(2.6, 3.2, 0), Vector3.new(2.9899999999999998, 3.2640000000000002, 6), Vector3.new(3.12, 3.2, 12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.34, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.2000, function() local x = find(h, "Wind10.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.3400, function() local x = find(h, "Wind00.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.4000, function() local x = find(h, "Trail2"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.26, -2.5, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) end)
  task.delay(0.4000, function() local x = find(h, "Trail2"); TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.26, 17, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) or CFrame.new(0, 0.26, 17, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5)}):Play() end)
  task.delay(0.4000, function() local x = find(h, "Trail2"); x.Transparency = 0.1; TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.4000, function() local x = find(h, "Wind20"); local P = {Vector3.new(-1.1199999999999999, 3.9200000000000004, -4), Vector3.new(-1.6, 4.9, 0), Vector3.new(-1.8399999999999999, 4.998, 6), Vector3.new(-1.92, 4.9, 12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.34, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.4000, function() local x = find(h, "Wind20.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.5400, function() local x = find(h, "Wind10.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.6000, function() local x = find(h, "Trail3"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.27, -2.5, -1, 0, 0, 0, 1, 0, 0, 0, -1) end)
  task.delay(0.6000, function() local x = find(h, "Trail3"); TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.27, 17, -1, 0, 0, 0, 1, 0, 0, 0, -1) or CFrame.new(0, 0.27, 17, -1, 0, 0, 0, 1, 0, 0, 0, -1)}):Play() end)
  task.delay(0.6000, function() local x = find(h, "Trail3"); x.Transparency = 0.1; TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.6000, function() local x = find(h, "Wind30"); local P = {Vector3.new(1.19, 4.24, -4), Vector3.new(1.7, 5.3, 0), Vector3.new(1.9549999999999998, 5.406, 6), Vector3.new(2.04, 5.3, 12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.34, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6000, function() local x = find(h, "Wind30.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.7400, function() local x = find(h, "Wind20.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.8000, function() local x = find(h, "Trail4"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.28, -2.5, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) end)
  task.delay(0.8000, function() local x = find(h, "Trail4"); TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.28, 17, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) or CFrame.new(0, 0.28, 17, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5)}):Play() end)
  task.delay(0.8000, function() local x = find(h, "Trail4"); x.Transparency = 0.1; TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.8000, function() local x = find(h, "Wind40"); local P = {Vector3.new(-2.17, 1.04, -4), Vector3.new(-3.1, 1.3, 0), Vector3.new(-3.565, 1.326, 6), Vector3.new(-3.7199999999999998, 1.3, 12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.34, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8000, function() local x = find(h, "Wind40.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.9400, function() local x = find(h, "Wind30.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.0000, function() local x = find(h, "Trail5"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.29, -2.5, 0.5, 0, -0.866, 0, 1, 0, 0.866, 0, 0.5) end)
  task.delay(1.0000, function() local x = find(h, "Trail5"); TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.29, 17, 0.5, 0, -0.866, 0, 1, 0, 0.866, 0, 0.5) or CFrame.new(0, 0.29, 17, 0.5, 0, -0.866, 0, 1, 0, 0.866, 0, 0.5)}):Play() end)
  task.delay(1.0000, function() local x = find(h, "Trail5"); x.Transparency = 0.1; TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.0000, function() local x = find(h, "Wind50"); local P = {Vector3.new(2.17, 1.2800000000000002, -4), Vector3.new(3.1, 1.6, 0), Vector3.new(3.565, 1.6320000000000001, 6), Vector3.new(3.7199999999999998, 1.6, 12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.34, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.0000, function() local x = find(h, "Wind50.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.1400, function() local x = find(h, "Wind40.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.2000, function() local x = find(h, "Trail0"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.24, -2.5, 1, 0, 0, 0, 1, 0, 0, 0, 1) end)
  task.delay(1.2000, function() local x = find(h, "Trail0"); TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.24, 17, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 0.24, 17, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.2000, function() local x = find(h, "Trail0"); x.Transparency = 0.1; TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.2000, function() local x = find(h, "Wind01"); local P = {Vector3.new(-1.8199999999999998, 2.08, -4), Vector3.new(-2.6, 2.6, 0), Vector3.new(-2.9899999999999998, 2.652, 6), Vector3.new(-3.12, 2.6, 12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.34, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.2000, function() local x = find(h, "Wind01.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.3400, function() local x = find(h, "Wind50.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.4000, function() local x = find(h, "Trail1"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.25, -2.5, 0.5, 0, 0.866, 0, 1, 0, -0.866, 0, 0.5) end)
  task.delay(1.4000, function() local x = find(h, "Trail1"); TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.25, 17, 0.5, 0, 0.866, 0, 1, 0, -0.866, 0, 0.5) or CFrame.new(0, 0.25, 17, 0.5, 0, 0.866, 0, 1, 0, -0.866, 0, 0.5)}):Play() end)
  task.delay(1.4000, function() local x = find(h, "Trail1"); x.Transparency = 0.1; TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.4000, function() local x = find(h, "Wind11"); local P = {Vector3.new(1.8199999999999998, 2.5600000000000005, -4), Vector3.new(2.6, 3.2, 0), Vector3.new(2.9899999999999998, 3.2640000000000002, 6), Vector3.new(3.12, 3.2, 12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.34, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.4000, function() local x = find(h, "Wind11.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.5400, function() local x = find(h, "Wind01.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.6000, function() local x = find(h, "Trail2"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.26, -2.5, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) end)
  task.delay(1.6000, function() local x = find(h, "Trail2"); TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.26, 17, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) or CFrame.new(0, 0.26, 17, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5)}):Play() end)
  task.delay(1.6000, function() local x = find(h, "Trail2"); x.Transparency = 0.1; TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.6000, function() local x = find(h, "Wind21"); local P = {Vector3.new(-1.1199999999999999, 3.9200000000000004, -4), Vector3.new(-1.6, 4.9, 0), Vector3.new(-1.8399999999999999, 4.998, 6), Vector3.new(-1.92, 4.9, 12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.34, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.6000, function() local x = find(h, "Wind21.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.7400, function() local x = find(h, "Wind11.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.8000, function() local x = find(h, "Trail3"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.27, -2.5, -1, 0, 0, 0, 1, 0, 0, 0, -1) end)
  task.delay(1.8000, function() local x = find(h, "Trail3"); TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.27, 17, -1, 0, 0, 0, 1, 0, 0, 0, -1) or CFrame.new(0, 0.27, 17, -1, 0, 0, 0, 1, 0, 0, 0, -1)}):Play() end)
  task.delay(1.8000, function() local x = find(h, "Trail3"); x.Transparency = 0.1; TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.8000, function() local x = find(h, "Wind31"); local P = {Vector3.new(1.19, 4.24, -4), Vector3.new(1.7, 5.3, 0), Vector3.new(1.9549999999999998, 5.406, 6), Vector3.new(2.04, 5.3, 12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.34, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8000, function() local x = find(h, "Wind31.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.9400, function() local x = find(h, "Wind21.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.0000, function() local x = find(h, "Trail4"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.28, -2.5, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) end)
  task.delay(2.0000, function() local x = find(h, "Trail4"); TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.28, 17, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) or CFrame.new(0, 0.28, 17, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5)}):Play() end)
  task.delay(2.0000, function() local x = find(h, "Trail4"); x.Transparency = 0.1; TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.0000, function() local x = find(h, "Wind41"); local P = {Vector3.new(-2.17, 1.04, -4), Vector3.new(-3.1, 1.3, 0), Vector3.new(-3.565, 1.326, 6), Vector3.new(-3.7199999999999998, 1.3, 12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.34, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Wind41.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.1400, function() local x = find(h, "Wind31.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.2000, function() local x = find(h, "Trail5"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.29, -2.5, 0.5, 0, -0.866, 0, 1, 0, 0.866, 0, 0.5) end)
  task.delay(2.2000, function() local x = find(h, "Trail5"); TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.29, 17, 0.5, 0, -0.866, 0, 1, 0, 0.866, 0, 0.5) or CFrame.new(0, 0.29, 17, 0.5, 0, -0.866, 0, 1, 0, 0.866, 0, 0.5)}):Play() end)
  task.delay(2.2000, function() local x = find(h, "Trail5"); x.Transparency = 0.1; TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.2000, function() local x = find(h, "Wind51"); local P = {Vector3.new(2.17, 1.2800000000000002, -4), Vector3.new(3.1, 1.6, 0), Vector3.new(3.565, 1.6320000000000001, 6), Vector3.new(3.7199999999999998, 1.6, 12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.34, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Wind51.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.3400, function() local x = find(h, "Wind41.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.4000, function() local x = find(h, "Trail0"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.24, -2.5, 1, 0, 0, 0, 1, 0, 0, 0, 1) end)
  task.delay(2.4000, function() local x = find(h, "Trail0"); TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.24, 17, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 0.24, 17, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.4000, function() local x = find(h, "Trail0"); x.Transparency = 0.1; TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.4000, function() local x = find(h, "Wind02"); local P = {Vector3.new(-1.8199999999999998, 2.08, -4), Vector3.new(-2.6, 2.6, 0), Vector3.new(-2.9899999999999998, 2.652, 6), Vector3.new(-3.12, 2.6, 12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.34, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4000, function() local x = find(h, "Wind02.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.5400, function() local x = find(h, "Wind51.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.6000, function() local x = find(h, "Trail1"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.25, -2.5, 0.5, 0, 0.866, 0, 1, 0, -0.866, 0, 0.5) end)
  task.delay(2.6000, function() local x = find(h, "Trail1"); TweenService:Create(x, TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.25, 17, 0.5, 0, 0.866, 0, 1, 0, -0.866, 0, 0.5) or CFrame.new(0, 0.25, 17, 0.5, 0, 0.866, 0, 1, 0, -0.866, 0, 0.5)}):Play() end)
  task.delay(2.6000, function() local x = find(h, "Trail1"); x.Transparency = 0.1; TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.6000, function() local x = find(h, "Wind12"); local P = {Vector3.new(1.8199999999999998, 2.5600000000000005, -4), Vector3.new(2.6, 3.2, 0), Vector3.new(2.9899999999999998, 3.2640000000000002, 6), Vector3.new(3.12, 3.2, 12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.34, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6000, function() local x = find(h, "Wind12.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.7400, function() local x = find(h, "Wind02.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.8000, function() local x = find(h, "Trail2"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.26, -2.5, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) end)
  task.delay(2.8000, function() local x = find(h, "Trail2"); TweenService:Create(x, TweenInfo.new(0.8000000000000003, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.26, 17, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) or CFrame.new(0, 0.26, 17, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5)}):Play() end)
  task.delay(2.8000, function() local x = find(h, "Trail2"); x.Transparency = 0.1; TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.8000, function() local x = find(h, "Wind22"); local P = {Vector3.new(-1.1199999999999999, 3.9200000000000004, -4), Vector3.new(-1.6, 4.9, 0), Vector3.new(-1.8399999999999999, 4.998, 6), Vector3.new(-1.92, 4.9, 12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.34, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.8000, function() local x = find(h, "Wind22.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.9400, function() local x = find(h, "Wind12.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.0000, function() local x = find(h, "Trail3"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.27, -2.5, -1, 0, 0, 0, 1, 0, 0, 0, -1) end)
  task.delay(3.0000, function() local x = find(h, "Trail3"); TweenService:Create(x, TweenInfo.new(0.6000000000000001, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.27, 17, -1, 0, 0, 0, 1, 0, 0, 0, -1) or CFrame.new(0, 0.27, 17, -1, 0, 0, 0, 1, 0, 0, 0, -1)}):Play() end)
  task.delay(3.0000, function() local x = find(h, "Trail3"); x.Transparency = 0.1; TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.0000, function() local x = find(h, "Wind32"); local P = {Vector3.new(1.19, 4.24, -4), Vector3.new(1.7, 5.3, 0), Vector3.new(1.9549999999999998, 5.406, 6), Vector3.new(2.04, 5.3, 12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.34, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0000, function() local x = find(h, "Wind32.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(3.1400, function() local x = find(h, "Wind22.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.2000, function() local x = find(h, "Trail4"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.28, -2.5, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) end)
  task.delay(3.2000, function() local x = find(h, "Trail4"); TweenService:Create(x, TweenInfo.new(0.40000000000000036, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.28, 17, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) or CFrame.new(0, 0.28, 17, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5)}):Play() end)
  task.delay(3.2000, function() local x = find(h, "Trail4"); x.Transparency = 0.1; TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.2000, function() local x = find(h, "Wind42"); local P = {Vector3.new(-2.17, 1.04, -4), Vector3.new(-3.1, 1.3, 0), Vector3.new(-3.565, 1.326, 6), Vector3.new(-3.7199999999999998, 1.3, 12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.34, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2000, function() local x = find(h, "Wind42.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(3.3400, function() local x = find(h, "Wind32.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.4000, function() local x = find(h, "Trail5"); if not x then return end; x.CFrame = h.origin * CFrame.new(0, 0.29, -2.5, 0.5, 0, -0.866, 0, 1, 0, 0.866, 0, 0.5) end)
  task.delay(3.4000, function() local x = find(h, "Trail5"); TweenService:Create(x, TweenInfo.new(0.20000000000000018, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 0.29, 17, 0.5, 0, -0.866, 0, 1, 0, 0.866, 0, 0.5) or CFrame.new(0, 0.29, 17, 0.5, 0, -0.866, 0, 1, 0, 0.866, 0, 0.5)}):Play() end)
  task.delay(3.4000, function() local x = find(h, "Trail5"); x.Transparency = 0.1; TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.4000, function() local x = find(h, "Wind52"); local P = {Vector3.new(2.17, 1.2800000000000002, -4), Vector3.new(3.1, 1.6, 0), Vector3.new(3.565, 1.6320000000000001, 6), Vector3.new(3.7199999999999998, 1.6, 12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.34, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4000, function() local x = find(h, "Wind52.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(3.5400, function() local x = find(h, "Wind42.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.7400, function() local x = find(h, "Wind52.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.60 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M