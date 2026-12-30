-- EvolveGrownToApex: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "EvolveGrownToApex", DURATION = 6.895}
M.NEEDS = {textures = {"sim:beam_energy__vt", "sim:beam_paint__vt", "sim:fire_cel_4x4", "sim:flame_tongue", "sim:glow_falloff", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:ring_cel_4x4", "sim:ring_paint_4x4", "sim:sigil_band", "sim:sigil_band__em", "sim:sigil_core", "sim:sigil_core__em", "sim:sigil_inner", "sim:sigil_inner__em", "sim:sigil_outer", "sim:sigil_outer__em", "sim:smoke_wisp_4x4", "sim:spark_needle"}, meshes = {"sim:dome", "sim:plane", "sim:star5"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[EvolveGrownToApex] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[EvolveGrownToApex] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[EvolveGrownToApex] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[EvolveGrownToApex] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[EvolveGrownToApex] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  I[1] = meshPart(assets, "sim:star5"); I[1].Name = "Fall"
  I[1]:SetAttribute("SimPath", "Fall")
  soft(I[1], "CFrame", CFrame.new(-8, 20, -5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(4.6, 4.37, 1.702))
  soft(I[1], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[1], "Material", Enum.Material.SmoothPlastic)
  soft(I[1], "Transparency", 1)
  pcall(function() I[1].DoubleSided = true end)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("Attachment"); I[2].Name = "T0"
  I[2]:SetAttribute("SimPath", "Fall.T0")
  soft(I[2], "CFrame", CFrame.new(0, 3.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[2].Parent = I[1]
  I[3] = Instance.new("Attachment"); I[3].Name = "T1"
  I[3]:SetAttribute("SimPath", "Fall.T1")
  soft(I[3], "CFrame", CFrame.new(0, -3.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[3].Parent = I[1]
  I[4] = Instance.new("Trail"); I[4].Name = "Trail"
  I[4]:SetAttribute("SimPath", "Fall.Trail")
  soft(I[4], "Brightness", 5)
  soft(I[4], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[4], "Enabled", true)
  soft(I[4], "FaceCamera", true)
  soft(I[4], "Lifetime", 0.664)
  soft(I[4], "LightEmission", 0.3)
  soft(I[4], "LightInfluence", 0)
  soft(I[4], "MinLength", 0.05)
  I[4].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[4], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[4], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[4].Parent = I[1]
  I[5] = Instance.new("Attachment"); I[5].Name = "A"
  I[5]:SetAttribute("SimPath", "Fall.A")
  soft(I[5], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[5].Parent = I[1]
  I[6] = Instance.new("ParticleEmitter"); I[6].Name = "Flame"
  I[6]:SetAttribute("SimPath", "Fall.A.Flame")
  soft(I[6], "Brightness", 6)
  soft(I[6], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.12, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[6], "Enabled", true)
  soft(I[6], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[6], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[6], "FlipbookBlendFrames", false)
  soft(I[6], "Lifetime", NumberRange.new(0.45, 0.75))
  soft(I[6], "LightInfluence", 0)
  soft(I[6], "Rate", 0)
  soft(I[6], "Rotation", NumberRange.new(0, 360))
  soft(I[6], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0.5), NumberSequenceKeypoint.new(0.4, 1.2, 0.4), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[6], "Speed", NumberRange.new(0.7378, 3.6889))
  I[6].Texture = tex(assets, "sim:fire_cel_4x4")
  I[6].Rate = 0
  I[6].Parent = I[5]
  I[7] = meshPart(assets, "sim:star5"); I[7].Name = "FallGlow"
  I[7]:SetAttribute("SimPath", "FallGlow")
  soft(I[7], "CFrame", CFrame.new(-8, 20, -5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[7], "Size", Vector3.new(4.784, 4.5448, 1.7701))
  soft(I[7], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[7], "Material", Enum.Material.Neon)
  soft(I[7], "Transparency", 1)
  pcall(function() I[7].DoubleSided = true end)
  I[7].Anchored = true; I[7].CanCollide = false; I[7].CanQuery = false; I[7].CanTouch = false; I[7].CastShadow = false
  I[7].Parent = folder
  I[8] = Instance.new("Part"); I[8].Name = "Pull"
  I[8]:SetAttribute("SimPath", "Pull")
  soft(I[8], "CFrame", CFrame.new(0, 7.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[8], "Size", Vector3.new(12, 12, 12))
  soft(I[8], "Transparency", 1)
  soft(I[8], "Shape", Enum.PartType.Ball)
  I[8].Anchored = true; I[8].CanCollide = false; I[8].CanQuery = false; I[8].CanTouch = false; I[8].CastShadow = false
  I[8].Parent = folder
  I[9] = Instance.new("ParticleEmitter"); I[9].Name = "Pull"
  I[9]:SetAttribute("SimPath", "Pull.Pull")
  soft(I[9], "Brightness", 6)
  soft(I[9], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[9], "Enabled", true)
  soft(I[9], "Lifetime", NumberRange.new(0.33, 0.51))
  soft(I[9], "LightEmission", 1)
  soft(I[9], "LightInfluence", 0)
  soft(I[9], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[9], "Rate", 0)
  soft(I[9], "Rotation", NumberRange.new(90, 90))
  soft(I[9], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[9], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[9], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[9], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.45, 0.15), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[9], "Speed", NumberRange.new(9.7388, 13.2802))
  I[9].Texture = tex(assets, "sim:spark_needle")
  I[9].Rate = 0
  I[9].Parent = I[8]
  I[10] = Instance.new("Part"); I[10].Name = "Pop"
  I[10]:SetAttribute("SimPath", "Pop")
  soft(I[10], "CFrame", CFrame.new(0, 7.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[10], "Size", Vector3.new(2.4, 2.4, 2.4))
  soft(I[10], "Transparency", 1)
  soft(I[10], "Shape", Enum.PartType.Ball)
  I[10].Anchored = true; I[10].CanCollide = false; I[10].CanQuery = false; I[10].CanTouch = false; I[10].CastShadow = false
  I[10].Parent = folder
  I[11] = Instance.new("Attachment"); I[11].Name = "A"
  I[11]:SetAttribute("SimPath", "Pop.A")
  soft(I[11], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[11].Parent = I[10]
  I[12] = Instance.new("ParticleEmitter"); I[12].Name = "Flash"
  I[12]:SetAttribute("SimPath", "Pop.A.Flash")
  soft(I[12], "Brightness", 5)
  soft(I[12], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[12], "Enabled", true)
  soft(I[12], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[12], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[12], "FlipbookStartRandom", true)
  soft(I[12], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[12], "LightEmission", 1)
  soft(I[12], "LightInfluence", 0)
  soft(I[12], "Rate", 0)
  soft(I[12], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6, 0), NumberSequenceKeypoint.new(1, 9, 0)}))
  soft(I[12], "Speed", NumberRange.new(0, 0))
  I[12].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[12], "ZOffset", 4)
  I[12].Rate = 0
  I[12].Parent = I[11]
  I[13] = Instance.new("ParticleEmitter"); I[13].Name = "Burst"
  I[13]:SetAttribute("SimPath", "Pop.A.Burst")
  soft(I[13], "Brightness", 9)
  soft(I[13], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.6, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[13], "Enabled", true)
  soft(I[13], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[13], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[13], "FlipbookBlendFrames", false)
  soft(I[13], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[13], "LightInfluence", 0)
  soft(I[13], "Rate", 0)
  soft(I[13], "Rotation", NumberRange.new(0, 360))
  soft(I[13], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.08, 0), NumberSequenceKeypoint.new(1, 7.92, 0)}))
  soft(I[13], "Speed", NumberRange.new(0, 0))
  I[13].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[13], "ZOffset", 2)
  I[13].Rate = 0
  I[13].Parent = I[11]
  I[14] = Instance.new("ParticleEmitter"); I[14].Name = "Dark"
  I[14]:SetAttribute("SimPath", "Pop.A.Dark")
  soft(I[14], "Brightness", 3)
  soft(I[14], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.05, 0.03, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.03, 0.14))}))
  soft(I[14], "Enabled", true)
  soft(I[14], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[14], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[14], "FlipbookBlendFrames", false)
  soft(I[14], "Lifetime", NumberRange.new(0.54, 0.54))
  soft(I[14], "LightInfluence", 0)
  soft(I[14], "Rate", 0)
  soft(I[14], "Rotation", NumberRange.new(0, 360))
  soft(I[14], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 5.04, 0), NumberSequenceKeypoint.new(1, 9.6, 0)}))
  soft(I[14], "Speed", NumberRange.new(0, 0))
  I[14].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[14], "ZOffset", 1)
  I[14].Rate = 0
  I[14].Parent = I[11]
  I[15] = Instance.new("ParticleEmitter"); I[15].Name = "Bits"
  I[15]:SetAttribute("SimPath", "Pop.Bits")
  soft(I[15], "Acceleration", Vector3.new(0, -7.318, 0))
  soft(I[15], "Brightness", 5)
  soft(I[15], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[15], "Drag", 2.213)
  soft(I[15], "Enabled", true)
  soft(I[15], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[15], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[15], "FlipbookStartRandom", true)
  soft(I[15], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[15], "LightEmission", 0.6)
  soft(I[15], "LightInfluence", 0)
  soft(I[15], "Rate", 0)
  soft(I[15], "RotSpeed", NumberRange.new(-173.3333, 173.3333))
  soft(I[15], "Rotation", NumberRange.new(0, 360))
  soft(I[15], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[15], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.32, 0.36), NumberSequenceKeypoint.new(0.6, 0.96, 0.24), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[15], "Speed", NumberRange.new(15.9362, 35.4138))
  I[15].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[15], "ZOffset", 3)
  I[15].Rate = 0
  I[15].Parent = I[10]
  I[16] = Instance.new("ParticleEmitter"); I[16].Name = "Streaks"
  I[16]:SetAttribute("SimPath", "Pop.Streaks")
  soft(I[16], "Brightness", 5)
  soft(I[16], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[16], "Drag", 2.951)
  soft(I[16], "Enabled", true)
  soft(I[16], "Lifetime", NumberRange.new(0.24, 0.48))
  soft(I[16], "LightEmission", 1)
  soft(I[16], "LightInfluence", 0)
  soft(I[16], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[16], "Rate", 0)
  soft(I[16], "Rotation", NumberRange.new(90, 90))
  soft(I[16], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[16], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0.36), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[16], "Speed", NumberRange.new(42.4966, 74.369))
  soft(I[16], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4, 0), NumberSequenceKeypoint.new(1, 1.4, 0)}))
  I[16].Texture = tex(assets, "sim:spark_needle")
  I[16].Rate = 0
  I[16].Parent = I[10]
  I[17] = Instance.new("ParticleEmitter"); I[17].Name = "Puffs"
  I[17]:SetAttribute("SimPath", "Pop.Puffs")
  soft(I[17], "Brightness", 4)
  soft(I[17], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.8, 0.78, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.42, 0.36, 0.75))}))
  soft(I[17], "Drag", 2.951)
  soft(I[17], "Enabled", true)
  soft(I[17], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[17], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[17], "FlipbookBlendFrames", false)
  soft(I[17], "Lifetime", NumberRange.new(0.525, 0.9))
  soft(I[17], "LightInfluence", 0.1)
  soft(I[17], "Rate", 0)
  soft(I[17], "Rotation", NumberRange.new(0, 360))
  soft(I[17], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[17], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[17], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.96, 0), NumberSequenceKeypoint.new(1, 2.64, 0)}))
  soft(I[17], "Speed", NumberRange.new(12.3948, 21.2483))
  I[17].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[17], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0), NumberSequenceKeypoint.new(0.6, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[17].Rate = 0
  I[17].Parent = I[10]
  I[18] = meshPart(assets, "sim:dome"); I[18].Name = "Dome"
  I[18]:SetAttribute("SimPath", "Dome")
  soft(I[18], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[18], "Size", Vector3.new(2, 1, 2))
  soft(I[18], "Color", Color3.new(1, 1, 1))
  soft(I[18], "Material", Enum.Material.SmoothPlastic)
  soft(I[18], "Transparency", 1)
  pcall(function() I[18].DoubleSided = true end)
  I[18].Anchored = true; I[18].CanCollide = false; I[18].CanQuery = false; I[18].CanTouch = false; I[18].CastShadow = false
  I[18].Parent = folder
  I[19] = Instance.new("SurfaceAppearance"); I[19].Name = "Look"
  I[19]:SetAttribute("SimPath", "Dome.Look")
  soft(I[19], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[19], "Color", Color3.new(0.28, 0.52, 1))
  I[19].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[19], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[19], "EmissiveStrength", 3)
  soft(I[19], "EmissiveTint", Color3.new(0.7, 0.8, 1))
  I[19].Parent = I[18]
  I[20] = meshPart(assets, "sim:dome"); I[20].Name = "DomeShell"
  I[20]:SetAttribute("SimPath", "DomeShell")
  soft(I[20], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[20], "Size", Vector3.new(2, 1, 2))
  soft(I[20], "Color", Color3.new(0.12, 0.2, 0.7))
  soft(I[20], "Material", Enum.Material.Neon)
  soft(I[20], "Transparency", 1)
  pcall(function() I[20].DoubleSided = true end)
  I[20].Anchored = true; I[20].CanCollide = false; I[20].CanQuery = false; I[20].CanTouch = false; I[20].CastShadow = false
  I[20].Parent = folder
  I[21] = Instance.new("Part"); I[21].Name = "Shock"
  I[21]:SetAttribute("SimPath", "Shock")
  soft(I[21], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[21], "Size", Vector3.new(1, 0.1, 1))
  soft(I[21], "Transparency", 1)
  I[21].Anchored = true; I[21].CanCollide = false; I[21].CanQuery = false; I[21].CanTouch = false; I[21].CastShadow = false
  I[21].Parent = folder
  I[22] = Instance.new("Attachment"); I[22].Name = "A"
  I[22]:SetAttribute("SimPath", "Shock.A")
  soft(I[22], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[22].Parent = I[21]
  I[23] = Instance.new("ParticleEmitter"); I[23].Name = "Ring"
  I[23]:SetAttribute("SimPath", "Shock.A.Ring")
  soft(I[23], "Brightness", 7)
  soft(I[23], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[23], "Enabled", true)
  soft(I[23], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[23], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[23], "FlipbookBlendFrames", false)
  soft(I[23], "Lifetime", NumberRange.new(0.825, 0.825))
  soft(I[23], "LightEmission", 0.5)
  soft(I[23], "LightInfluence", 0)
  soft(I[23], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[23], "Rate", 0)
  soft(I[23], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4, 0), NumberSequenceKeypoint.new(1, 16, 0)}))
  soft(I[23], "Speed", NumberRange.new(0.0074, 0.0074))
  I[23].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[23], "ZOffset", 0.3)
  I[23].Rate = 0
  I[23].Parent = I[22]
  I[24] = Instance.new("ParticleEmitter"); I[24].Name = "Ring2"
  I[24]:SetAttribute("SimPath", "Shock.A.Ring2")
  soft(I[24], "Brightness", 7)
  soft(I[24], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[24], "Enabled", true)
  soft(I[24], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[24], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[24], "FlipbookBlendFrames", false)
  soft(I[24], "Lifetime", NumberRange.new(1.0725, 1.0725))
  soft(I[24], "LightEmission", 0.2)
  soft(I[24], "LightInfluence", 0)
  soft(I[24], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[24], "Rate", 0)
  soft(I[24], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.4, 0), NumberSequenceKeypoint.new(1, 11.2, 0)}))
  soft(I[24], "Speed", NumberRange.new(0.0074, 0.0074))
  I[24].Texture = tex(assets, "sim:ring_cel_4x4")
  soft(I[24], "ZOffset", 0.2)
  I[24].Rate = 0
  I[24].Parent = I[22]
  I[25] = Instance.new("Part"); I[25].Name = "Pillar0"
  I[25]:SetAttribute("SimPath", "Pillar0")
  soft(I[25], "CFrame", CFrame.new(0, 0.3, 0, 0, -1, 0, 1, 0, 0, 0, 0, 1))
  soft(I[25], "Size", Vector3.new(1, 1, 1))
  soft(I[25], "Transparency", 1)
  I[25].Anchored = true; I[25].CanCollide = false; I[25].CanQuery = false; I[25].CanTouch = false; I[25].CastShadow = false
  I[25].Parent = folder
  I[26] = Instance.new("Attachment"); I[26].Name = "A"
  I[26]:SetAttribute("SimPath", "Pillar0.A")
  soft(I[26], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[26].Parent = I[25]
  I[27] = Instance.new("Part"); I[27].Name = "Pillar1"
  I[27]:SetAttribute("SimPath", "Pillar1")
  soft(I[27], "CFrame", CFrame.new(0, 30.3, 0, 0, -1, 0, 1, 0, 0, 0, 0, 1))
  soft(I[27], "Size", Vector3.new(1, 1, 1))
  soft(I[27], "Transparency", 1)
  I[27].Anchored = true; I[27].CanCollide = false; I[27].CanQuery = false; I[27].CanTouch = false; I[27].CastShadow = false
  I[27].Parent = folder
  I[28] = Instance.new("Attachment"); I[28].Name = "A"
  I[28]:SetAttribute("SimPath", "Pillar1.A")
  soft(I[28], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[28].Parent = I[27]
  I[29] = Instance.new("Beam"); I[29].Name = "PillarOut"
  I[29]:SetAttribute("SimPath", "PillarOut")
  soft(I[29], "Brightness", 4)
  soft(I[29], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[29], "Enabled", false)
  soft(I[29], "FaceCamera", true)
  soft(I[29], "LightEmission", 0.3)
  soft(I[29], "LightInfluence", 0)
  soft(I[29], "Segments", 24)
  I[29].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[29], "TextureLength", 9)
  soft(I[29], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[29], "TextureSpeed", 4)
  soft(I[29], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[29], "Width0", 5.1)
  soft(I[29], "Width1", 0.1)
  I[29].Parent = folder
  I[30] = Instance.new("Beam"); I[30].Name = "PillarMid"
  I[30]:SetAttribute("SimPath", "PillarMid")
  soft(I[30], "Brightness", 5)
  soft(I[30], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[30], "Enabled", false)
  soft(I[30], "FaceCamera", true)
  soft(I[30], "LightEmission", 0.4)
  soft(I[30], "LightInfluence", 0)
  soft(I[30], "Segments", 24)
  I[30].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[30], "TextureLength", 9)
  soft(I[30], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[30], "TextureSpeed", 4)
  soft(I[30], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[30], "Width0", 3.315)
  soft(I[30], "Width1", 0.1)
  I[30].Parent = folder
  I[31] = Instance.new("Beam"); I[31].Name = "PillarCore"
  I[31]:SetAttribute("SimPath", "PillarCore")
  soft(I[31], "Brightness", 5)
  soft(I[31], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[31], "Enabled", false)
  soft(I[31], "FaceCamera", true)
  soft(I[31], "LightEmission", 1)
  soft(I[31], "LightInfluence", 0)
  soft(I[31], "Segments", 24)
  I[31].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[31], "TextureLength", 9)
  soft(I[31], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[31], "TextureSpeed", 4)
  soft(I[31], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[31], "Width0", 1.326)
  soft(I[31], "Width1", 0.1)
  I[31].Parent = folder
  I[32] = Instance.new("Part"); I[32].Name = "Rib0"
  I[32]:SetAttribute("SimPath", "Rib0")
  soft(I[32], "CFrame", CFrame.new(7, 0.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[32], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[32], "Transparency", 1)
  I[32].Anchored = true; I[32].CanCollide = false; I[32].CanQuery = false; I[32].CanTouch = false; I[32].CastShadow = false
  I[32].Parent = folder
  I[33] = Instance.new("Attachment"); I[33].Name = "T0"
  I[33]:SetAttribute("SimPath", "Rib0.T0")
  soft(I[33], "CFrame", CFrame.new(0, 0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[33].Parent = I[32]
  I[34] = Instance.new("Attachment"); I[34].Name = "T1"
  I[34]:SetAttribute("SimPath", "Rib0.T1")
  soft(I[34], "CFrame", CFrame.new(0, -0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[34].Parent = I[32]
  I[35] = Instance.new("Trail"); I[35].Name = "Trail"
  I[35]:SetAttribute("SimPath", "Rib0.Trail")
  soft(I[35], "Brightness", 5)
  soft(I[35], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[35], "Enabled", true)
  soft(I[35], "FaceCamera", true)
  soft(I[35], "Lifetime", 0.531)
  soft(I[35], "LightEmission", 0.4)
  soft(I[35], "LightInfluence", 0)
  soft(I[35], "MinLength", 0.05)
  I[35].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[35], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[35], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[35].Parent = I[32]
  I[36] = Instance.new("Part"); I[36].Name = "Rib1"
  I[36]:SetAttribute("SimPath", "Rib1")
  soft(I[36], "CFrame", CFrame.new(0, 0.8, 7, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[36], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[36], "Transparency", 1)
  I[36].Anchored = true; I[36].CanCollide = false; I[36].CanQuery = false; I[36].CanTouch = false; I[36].CastShadow = false
  I[36].Parent = folder
  I[37] = Instance.new("Attachment"); I[37].Name = "T0"
  I[37]:SetAttribute("SimPath", "Rib1.T0")
  soft(I[37], "CFrame", CFrame.new(0, 0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[37].Parent = I[36]
  I[38] = Instance.new("Attachment"); I[38].Name = "T1"
  I[38]:SetAttribute("SimPath", "Rib1.T1")
  soft(I[38], "CFrame", CFrame.new(0, -0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[38].Parent = I[36]
  I[39] = Instance.new("Trail"); I[39].Name = "Trail"
  I[39]:SetAttribute("SimPath", "Rib1.Trail")
  soft(I[39], "Brightness", 5)
  soft(I[39], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[39], "Enabled", true)
  soft(I[39], "FaceCamera", true)
  soft(I[39], "Lifetime", 0.531)
  soft(I[39], "LightEmission", 0.4)
  soft(I[39], "LightInfluence", 0)
  soft(I[39], "MinLength", 0.05)
  I[39].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[39], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[39], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[39].Parent = I[36]
  I[40] = Instance.new("Part"); I[40].Name = "Rib2"
  I[40]:SetAttribute("SimPath", "Rib2")
  soft(I[40], "CFrame", CFrame.new(-7, 0.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[40], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[40], "Transparency", 1)
  I[40].Anchored = true; I[40].CanCollide = false; I[40].CanQuery = false; I[40].CanTouch = false; I[40].CastShadow = false
  I[40].Parent = folder
  I[41] = Instance.new("Attachment"); I[41].Name = "T0"
  I[41]:SetAttribute("SimPath", "Rib2.T0")
  soft(I[41], "CFrame", CFrame.new(0, 0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[41].Parent = I[40]
  I[42] = Instance.new("Attachment"); I[42].Name = "T1"
  I[42]:SetAttribute("SimPath", "Rib2.T1")
  soft(I[42], "CFrame", CFrame.new(0, -0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[42].Parent = I[40]
  I[43] = Instance.new("Trail"); I[43].Name = "Trail"
  I[43]:SetAttribute("SimPath", "Rib2.Trail")
  soft(I[43], "Brightness", 5)
  soft(I[43], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[43], "Enabled", true)
  soft(I[43], "FaceCamera", true)
  soft(I[43], "Lifetime", 0.531)
  soft(I[43], "LightEmission", 0.4)
  soft(I[43], "LightInfluence", 0)
  soft(I[43], "MinLength", 0.05)
  I[43].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[43], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[43], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[43].Parent = I[40]
  I[44] = Instance.new("Part"); I[44].Name = "Rib3"
  I[44]:SetAttribute("SimPath", "Rib3")
  soft(I[44], "CFrame", CFrame.new(0, 0.8, -7, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[44], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[44], "Transparency", 1)
  I[44].Anchored = true; I[44].CanCollide = false; I[44].CanQuery = false; I[44].CanTouch = false; I[44].CastShadow = false
  I[44].Parent = folder
  I[45] = Instance.new("Attachment"); I[45].Name = "T0"
  I[45]:SetAttribute("SimPath", "Rib3.T0")
  soft(I[45], "CFrame", CFrame.new(0, 0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[45].Parent = I[44]
  I[46] = Instance.new("Attachment"); I[46].Name = "T1"
  I[46]:SetAttribute("SimPath", "Rib3.T1")
  soft(I[46], "CFrame", CFrame.new(0, -0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[46].Parent = I[44]
  I[47] = Instance.new("Trail"); I[47].Name = "Trail"
  I[47]:SetAttribute("SimPath", "Rib3.Trail")
  soft(I[47], "Brightness", 5)
  soft(I[47], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[47], "Enabled", true)
  soft(I[47], "FaceCamera", true)
  soft(I[47], "Lifetime", 0.531)
  soft(I[47], "LightEmission", 0.4)
  soft(I[47], "LightInfluence", 0)
  soft(I[47], "MinLength", 0.05)
  I[47].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[47], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[47], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[47].Parent = I[44]
  I[48] = Instance.new("Part"); I[48].Name = "Cloud"
  I[48]:SetAttribute("SimPath", "Cloud")
  soft(I[48], "CFrame", CFrame.new(0, 6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[48], "Size", Vector3.new(8, 6, 6))
  soft(I[48], "Transparency", 1)
  soft(I[48], "Shape", Enum.PartType.Ball)
  I[48].Anchored = true; I[48].CanCollide = false; I[48].CanQuery = false; I[48].CanTouch = false; I[48].CastShadow = false
  I[48].Parent = folder
  I[49] = Instance.new("ParticleEmitter"); I[49].Name = "Cloud"
  I[49]:SetAttribute("SimPath", "Cloud.Cloud")
  soft(I[49], "Brightness", 2.2)
  soft(I[49], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.55, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[49], "Drag", 1.476)
  soft(I[49], "Enabled", true)
  soft(I[49], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[49], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[49], "FlipbookBlendFrames", false)
  soft(I[49], "Lifetime", NumberRange.new(1.35, 2.25))
  soft(I[49], "LightEmission", 0.3)
  soft(I[49], "LightInfluence", 0)
  soft(I[49], "Rate", 0)
  soft(I[49], "RotSpeed", NumberRange.new(-20, 20))
  soft(I[49], "Rotation", NumberRange.new(0, 360))
  soft(I[49], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[49], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2, 0), NumberSequenceKeypoint.new(1, 4, 0)}))
  soft(I[49], "Speed", NumberRange.new(0.7378, 2.9512))
  I[49].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[49], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.2, 0.76, 0), NumberSequenceKeypoint.new(0.7, 0.84, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[49], "ZOffset", -1)
  I[49].Rate = 0
  I[49].Parent = I[48]
  I[50] = Instance.new("ParticleEmitter"); I[50].Name = "Mist"
  I[50]:SetAttribute("SimPath", "Cloud.Mist")
  soft(I[50], "Brightness", 1.4)
  soft(I[50], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[50], "Enabled", true)
  soft(I[50], "Lifetime", NumberRange.new(1.35, 2.25))
  soft(I[50], "LightEmission", 0.6)
  soft(I[50], "LightInfluence", 0)
  soft(I[50], "Rate", 0)
  soft(I[50], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[50], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4, 0), NumberSequenceKeypoint.new(1, 5.6, 0)}))
  soft(I[50], "Speed", NumberRange.new(0.3689, 1.4756))
  I[50].Texture = tex(assets, "sim:glow_soft")
  soft(I[50], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.25, 0.8, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[50], "ZOffset", -2)
  I[50].Rate = 0
  I[50].Parent = I[48]
  I[51] = meshPart(assets, "sim:plane"); I[51].Name = "Floor_outer"
  I[51]:SetAttribute("SimPath", "Floor_outer")
  soft(I[51], "CFrame", CFrame.new(0, 0.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[51], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[51], "Color", Color3.new(1, 1, 1))
  soft(I[51], "Material", Enum.Material.SmoothPlastic)
  soft(I[51], "Transparency", 1)
  pcall(function() I[51].DoubleSided = true end)
  I[51].Anchored = true; I[51].CanCollide = false; I[51].CanQuery = false; I[51].CanTouch = false; I[51].CastShadow = false
  I[51].Parent = folder
  I[52] = Instance.new("SurfaceAppearance"); I[52].Name = "Look"
  I[52]:SetAttribute("SimPath", "Floor_outer.Look")
  soft(I[52], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[52], "Color", Color3.new(0.28, 0.52, 1))
  I[52].ColorMap = tex(assets, "sim:sigil_outer")
  emissiveMask(I[52], tex(assets, "sim:sigil_outer__em"))
  soft(I[52], "EmissiveStrength", 2.2)
  soft(I[52], "EmissiveTint", Color3.new(0.28, 0.52, 1))
  I[52].Parent = I[51]
  I[53] = meshPart(assets, "sim:plane"); I[53].Name = "Floor_band"
  I[53]:SetAttribute("SimPath", "Floor_band")
  soft(I[53], "CFrame", CFrame.new(0, 0.235, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[53], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[53], "Color", Color3.new(1, 1, 1))
  soft(I[53], "Material", Enum.Material.SmoothPlastic)
  soft(I[53], "Transparency", 1)
  pcall(function() I[53].DoubleSided = true end)
  I[53].Anchored = true; I[53].CanCollide = false; I[53].CanQuery = false; I[53].CanTouch = false; I[53].CastShadow = false
  I[53].Parent = folder
  I[54] = Instance.new("SurfaceAppearance"); I[54].Name = "Look"
  I[54]:SetAttribute("SimPath", "Floor_band.Look")
  soft(I[54], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[54], "Color", Color3.new(0.28, 0.52, 1))
  I[54].ColorMap = tex(assets, "sim:sigil_band")
  emissiveMask(I[54], tex(assets, "sim:sigil_band__em"))
  soft(I[54], "EmissiveStrength", 2.2)
  soft(I[54], "EmissiveTint", Color3.new(0.28, 0.52, 1))
  I[54].Parent = I[53]
  I[55] = meshPart(assets, "sim:plane"); I[55].Name = "Floor_inner"
  I[55]:SetAttribute("SimPath", "Floor_inner")
  soft(I[55], "CFrame", CFrame.new(0, 0.27, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[55], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[55], "Color", Color3.new(1, 1, 1))
  soft(I[55], "Material", Enum.Material.SmoothPlastic)
  soft(I[55], "Transparency", 1)
  pcall(function() I[55].DoubleSided = true end)
  I[55].Anchored = true; I[55].CanCollide = false; I[55].CanQuery = false; I[55].CanTouch = false; I[55].CastShadow = false
  I[55].Parent = folder
  I[56] = Instance.new("SurfaceAppearance"); I[56].Name = "Look"
  I[56]:SetAttribute("SimPath", "Floor_inner.Look")
  soft(I[56], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[56], "Color", Color3.new(0.28, 0.52, 1))
  I[56].ColorMap = tex(assets, "sim:sigil_inner")
  emissiveMask(I[56], tex(assets, "sim:sigil_inner__em"))
  soft(I[56], "EmissiveStrength", 2.2)
  soft(I[56], "EmissiveTint", Color3.new(0.28, 0.52, 1))
  I[56].Parent = I[55]
  I[57] = meshPart(assets, "sim:plane"); I[57].Name = "Floor_core"
  I[57]:SetAttribute("SimPath", "Floor_core")
  soft(I[57], "CFrame", CFrame.new(0, 0.305, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[57], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[57], "Color", Color3.new(1, 1, 1))
  soft(I[57], "Material", Enum.Material.SmoothPlastic)
  soft(I[57], "Transparency", 1)
  pcall(function() I[57].DoubleSided = true end)
  I[57].Anchored = true; I[57].CanCollide = false; I[57].CanQuery = false; I[57].CanTouch = false; I[57].CastShadow = false
  I[57].Parent = folder
  I[58] = Instance.new("SurfaceAppearance"); I[58].Name = "Look"
  I[58]:SetAttribute("SimPath", "Floor_core.Look")
  soft(I[58], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[58], "Color", Color3.new(0.28, 0.52, 1))
  I[58].ColorMap = tex(assets, "sim:sigil_core")
  emissiveMask(I[58], tex(assets, "sim:sigil_core__em"))
  soft(I[58], "EmissiveStrength", 2.2)
  soft(I[58], "EmissiveTint", Color3.new(0.28, 0.52, 1))
  I[58].Parent = I[57]
  I[59] = Instance.new("Part"); I[59].Name = "F0"
  I[59]:SetAttribute("SimPath", "F0")
  soft(I[59], "CFrame", CFrame.new(9.3, 0.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[59], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[59], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[59], "Material", Enum.Material.Neon)
  soft(I[59], "Transparency", 1)
  soft(I[59], "Shape", Enum.PartType.Ball)
  I[59].Anchored = true; I[59].CanCollide = false; I[59].CanQuery = false; I[59].CanTouch = false; I[59].CastShadow = false
  I[59].Parent = folder
  I[60] = Instance.new("Attachment"); I[60].Name = "A"
  I[60]:SetAttribute("SimPath", "F0.A")
  soft(I[60], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[60].Parent = I[59]
  I[61] = Instance.new("ParticleEmitter"); I[61].Name = "Tw"
  I[61]:SetAttribute("SimPath", "F0.A.Tw")
  soft(I[61], "Brightness", 4)
  soft(I[61], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[61], "Enabled", true)
  soft(I[61], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[61], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[61], "FlipbookStartRandom", true)
  soft(I[61], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[61], "LightEmission", 1)
  soft(I[61], "LightInfluence", 0)
  soft(I[61], "LockedToPart", true)
  soft(I[61], "Rate", 0)
  soft(I[61], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.5, 1.25, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  soft(I[61], "Speed", NumberRange.new(0, 0))
  I[61].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[61], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[61].Rate = 0
  I[61].Parent = I[60]
  I[62] = Instance.new("Part"); I[62].Name = "F1"
  I[62]:SetAttribute("SimPath", "F1")
  soft(I[62], "CFrame", CFrame.new(9.9593, 0.6, 5.75, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[62], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[62], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[62], "Material", Enum.Material.Neon)
  soft(I[62], "Transparency", 1)
  soft(I[62], "Shape", Enum.PartType.Ball)
  I[62].Anchored = true; I[62].CanCollide = false; I[62].CanQuery = false; I[62].CanTouch = false; I[62].CastShadow = false
  I[62].Parent = folder
  I[63] = Instance.new("Attachment"); I[63].Name = "A"
  I[63]:SetAttribute("SimPath", "F1.A")
  soft(I[63], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[63].Parent = I[62]
  I[64] = Instance.new("ParticleEmitter"); I[64].Name = "Tw"
  I[64]:SetAttribute("SimPath", "F1.A.Tw")
  soft(I[64], "Brightness", 4)
  soft(I[64], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[64], "Enabled", true)
  soft(I[64], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[64], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[64], "FlipbookStartRandom", true)
  soft(I[64], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[64], "LightEmission", 1)
  soft(I[64], "LightInfluence", 0)
  soft(I[64], "LockedToPart", true)
  soft(I[64], "Rate", 0)
  soft(I[64], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.5, 1.25, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  soft(I[64], "Speed", NumberRange.new(0, 0))
  I[64].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[64], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[64].Rate = 0
  I[64].Parent = I[63]
  I[65] = Instance.new("Part"); I[65].Name = "F2"
  I[65]:SetAttribute("SimPath", "F2")
  soft(I[65], "CFrame", CFrame.new(4.65, 0.6, 8.054, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[65], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[65], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[65], "Material", Enum.Material.Neon)
  soft(I[65], "Transparency", 1)
  soft(I[65], "Shape", Enum.PartType.Ball)
  I[65].Anchored = true; I[65].CanCollide = false; I[65].CanQuery = false; I[65].CanTouch = false; I[65].CastShadow = false
  I[65].Parent = folder
  I[66] = Instance.new("Attachment"); I[66].Name = "A"
  I[66]:SetAttribute("SimPath", "F2.A")
  soft(I[66], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[66].Parent = I[65]
  I[67] = Instance.new("ParticleEmitter"); I[67].Name = "Tw"
  I[67]:SetAttribute("SimPath", "F2.A.Tw")
  soft(I[67], "Brightness", 4)
  soft(I[67], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[67], "Enabled", true)
  soft(I[67], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[67], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[67], "FlipbookStartRandom", true)
  soft(I[67], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[67], "LightEmission", 1)
  soft(I[67], "LightInfluence", 0)
  soft(I[67], "LockedToPart", true)
  soft(I[67], "Rate", 0)
  soft(I[67], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.5, 1.25, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  soft(I[67], "Speed", NumberRange.new(0, 0))
  I[67].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[67], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[67].Rate = 0
  I[67].Parent = I[66]
  I[68] = Instance.new("Part"); I[68].Name = "F3"
  I[68]:SetAttribute("SimPath", "F3")
  soft(I[68], "CFrame", CFrame.new(0, 0.6, 11.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[68], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[68], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[68], "Material", Enum.Material.Neon)
  soft(I[68], "Transparency", 1)
  soft(I[68], "Shape", Enum.PartType.Ball)
  I[68].Anchored = true; I[68].CanCollide = false; I[68].CanQuery = false; I[68].CanTouch = false; I[68].CastShadow = false
  I[68].Parent = folder
  I[69] = Instance.new("Attachment"); I[69].Name = "A"
  I[69]:SetAttribute("SimPath", "F3.A")
  soft(I[69], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[69].Parent = I[68]
  I[70] = Instance.new("ParticleEmitter"); I[70].Name = "Tw"
  I[70]:SetAttribute("SimPath", "F3.A.Tw")
  soft(I[70], "Brightness", 4)
  soft(I[70], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[70], "Enabled", true)
  soft(I[70], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[70], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[70], "FlipbookStartRandom", true)
  soft(I[70], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[70], "LightEmission", 1)
  soft(I[70], "LightInfluence", 0)
  soft(I[70], "LockedToPart", true)
  soft(I[70], "Rate", 0)
  soft(I[70], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.5, 1.25, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  soft(I[70], "Speed", NumberRange.new(0, 0))
  I[70].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[70], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[70].Rate = 0
  I[70].Parent = I[69]
  I[71] = Instance.new("Part"); I[71].Name = "F4"
  I[71]:SetAttribute("SimPath", "F4")
  soft(I[71], "CFrame", CFrame.new(-4.65, 0.6, 8.054, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[71], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[71], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[71], "Material", Enum.Material.Neon)
  soft(I[71], "Transparency", 1)
  soft(I[71], "Shape", Enum.PartType.Ball)
  I[71].Anchored = true; I[71].CanCollide = false; I[71].CanQuery = false; I[71].CanTouch = false; I[71].CastShadow = false
  I[71].Parent = folder
  I[72] = Instance.new("Attachment"); I[72].Name = "A"
  I[72]:SetAttribute("SimPath", "F4.A")
  soft(I[72], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[72].Parent = I[71]
  I[73] = Instance.new("ParticleEmitter"); I[73].Name = "Tw"
  I[73]:SetAttribute("SimPath", "F4.A.Tw")
  soft(I[73], "Brightness", 4)
  soft(I[73], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[73], "Enabled", true)
  soft(I[73], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[73], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[73], "FlipbookStartRandom", true)
  soft(I[73], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[73], "LightEmission", 1)
  soft(I[73], "LightInfluence", 0)
  soft(I[73], "LockedToPart", true)
  soft(I[73], "Rate", 0)
  soft(I[73], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.5, 1.25, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  soft(I[73], "Speed", NumberRange.new(0, 0))
  I[73].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[73], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[73].Rate = 0
  I[73].Parent = I[72]
  I[74] = Instance.new("Part"); I[74].Name = "F5"
  I[74]:SetAttribute("SimPath", "F5")
  soft(I[74], "CFrame", CFrame.new(-9.9593, 0.6, 5.75, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[74], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[74], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[74], "Material", Enum.Material.Neon)
  soft(I[74], "Transparency", 1)
  soft(I[74], "Shape", Enum.PartType.Ball)
  I[74].Anchored = true; I[74].CanCollide = false; I[74].CanQuery = false; I[74].CanTouch = false; I[74].CastShadow = false
  I[74].Parent = folder
  I[75] = Instance.new("Attachment"); I[75].Name = "A"
  I[75]:SetAttribute("SimPath", "F5.A")
  soft(I[75], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[75].Parent = I[74]
  I[76] = Instance.new("ParticleEmitter"); I[76].Name = "Tw"
  I[76]:SetAttribute("SimPath", "F5.A.Tw")
  soft(I[76], "Brightness", 4)
  soft(I[76], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[76], "Enabled", true)
  soft(I[76], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[76], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[76], "FlipbookStartRandom", true)
  soft(I[76], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[76], "LightEmission", 1)
  soft(I[76], "LightInfluence", 0)
  soft(I[76], "LockedToPart", true)
  soft(I[76], "Rate", 0)
  soft(I[76], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.5, 1.25, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  soft(I[76], "Speed", NumberRange.new(0, 0))
  I[76].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[76], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[76].Rate = 0
  I[76].Parent = I[75]
  I[77] = Instance.new("Part"); I[77].Name = "F6"
  I[77]:SetAttribute("SimPath", "F6")
  soft(I[77], "CFrame", CFrame.new(-9.3, 0.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[77], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[77], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[77], "Material", Enum.Material.Neon)
  soft(I[77], "Transparency", 1)
  soft(I[77], "Shape", Enum.PartType.Ball)
  I[77].Anchored = true; I[77].CanCollide = false; I[77].CanQuery = false; I[77].CanTouch = false; I[77].CastShadow = false
  I[77].Parent = folder
  I[78] = Instance.new("Attachment"); I[78].Name = "A"
  I[78]:SetAttribute("SimPath", "F6.A")
  soft(I[78], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[78].Parent = I[77]
  I[79] = Instance.new("ParticleEmitter"); I[79].Name = "Tw"
  I[79]:SetAttribute("SimPath", "F6.A.Tw")
  soft(I[79], "Brightness", 4)
  soft(I[79], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[79], "Enabled", true)
  soft(I[79], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[79], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[79], "FlipbookStartRandom", true)
  soft(I[79], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[79], "LightEmission", 1)
  soft(I[79], "LightInfluence", 0)
  soft(I[79], "LockedToPart", true)
  soft(I[79], "Rate", 0)
  soft(I[79], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.5, 1.25, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  soft(I[79], "Speed", NumberRange.new(0, 0))
  I[79].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[79], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[79].Rate = 0
  I[79].Parent = I[78]
  I[80] = Instance.new("Part"); I[80].Name = "F7"
  I[80]:SetAttribute("SimPath", "F7")
  soft(I[80], "CFrame", CFrame.new(-9.9593, 0.6, -5.75, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[80], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[80], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[80], "Material", Enum.Material.Neon)
  soft(I[80], "Transparency", 1)
  soft(I[80], "Shape", Enum.PartType.Ball)
  I[80].Anchored = true; I[80].CanCollide = false; I[80].CanQuery = false; I[80].CanTouch = false; I[80].CastShadow = false
  I[80].Parent = folder
  I[81] = Instance.new("Attachment"); I[81].Name = "A"
  I[81]:SetAttribute("SimPath", "F7.A")
  soft(I[81], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[81].Parent = I[80]
  I[82] = Instance.new("ParticleEmitter"); I[82].Name = "Tw"
  I[82]:SetAttribute("SimPath", "F7.A.Tw")
  soft(I[82], "Brightness", 4)
  soft(I[82], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[82], "Enabled", true)
  soft(I[82], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[82], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[82], "FlipbookStartRandom", true)
  soft(I[82], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[82], "LightEmission", 1)
  soft(I[82], "LightInfluence", 0)
  soft(I[82], "LockedToPart", true)
  soft(I[82], "Rate", 0)
  soft(I[82], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.5, 1.25, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  soft(I[82], "Speed", NumberRange.new(0, 0))
  I[82].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[82], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[82].Rate = 0
  I[82].Parent = I[81]
  I[83] = Instance.new("Part"); I[83].Name = "F8"
  I[83]:SetAttribute("SimPath", "F8")
  soft(I[83], "CFrame", CFrame.new(-4.65, 0.6, -8.054, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[83], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[83], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[83], "Material", Enum.Material.Neon)
  soft(I[83], "Transparency", 1)
  soft(I[83], "Shape", Enum.PartType.Ball)
  I[83].Anchored = true; I[83].CanCollide = false; I[83].CanQuery = false; I[83].CanTouch = false; I[83].CastShadow = false
  I[83].Parent = folder
  I[84] = Instance.new("Attachment"); I[84].Name = "A"
  I[84]:SetAttribute("SimPath", "F8.A")
  soft(I[84], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[84].Parent = I[83]
  I[85] = Instance.new("ParticleEmitter"); I[85].Name = "Tw"
  I[85]:SetAttribute("SimPath", "F8.A.Tw")
  soft(I[85], "Brightness", 4)
  soft(I[85], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[85], "Enabled", true)
  soft(I[85], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[85], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[85], "FlipbookStartRandom", true)
  soft(I[85], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[85], "LightEmission", 1)
  soft(I[85], "LightInfluence", 0)
  soft(I[85], "LockedToPart", true)
  soft(I[85], "Rate", 0)
  soft(I[85], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.5, 1.25, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  soft(I[85], "Speed", NumberRange.new(0, 0))
  I[85].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[85], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[85].Rate = 0
  I[85].Parent = I[84]
  I[86] = Instance.new("Part"); I[86].Name = "F9"
  I[86]:SetAttribute("SimPath", "F9")
  soft(I[86], "CFrame", CFrame.new(0, 0.6, -11.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[86], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[86], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[86], "Material", Enum.Material.Neon)
  soft(I[86], "Transparency", 1)
  soft(I[86], "Shape", Enum.PartType.Ball)
  I[86].Anchored = true; I[86].CanCollide = false; I[86].CanQuery = false; I[86].CanTouch = false; I[86].CastShadow = false
  I[86].Parent = folder
  I[87] = Instance.new("Attachment"); I[87].Name = "A"
  I[87]:SetAttribute("SimPath", "F9.A")
  soft(I[87], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[87].Parent = I[86]
  I[88] = Instance.new("ParticleEmitter"); I[88].Name = "Tw"
  I[88]:SetAttribute("SimPath", "F9.A.Tw")
  soft(I[88], "Brightness", 4)
  soft(I[88], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[88], "Enabled", true)
  soft(I[88], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[88], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[88], "FlipbookStartRandom", true)
  soft(I[88], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[88], "LightEmission", 1)
  soft(I[88], "LightInfluence", 0)
  soft(I[88], "LockedToPart", true)
  soft(I[88], "Rate", 0)
  soft(I[88], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.5, 1.25, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  soft(I[88], "Speed", NumberRange.new(0, 0))
  I[88].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[88], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[88].Rate = 0
  I[88].Parent = I[87]
  I[89] = Instance.new("Part"); I[89].Name = "F10"
  I[89]:SetAttribute("SimPath", "F10")
  soft(I[89], "CFrame", CFrame.new(4.65, 0.6, -8.054, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[89], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[89], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[89], "Material", Enum.Material.Neon)
  soft(I[89], "Transparency", 1)
  soft(I[89], "Shape", Enum.PartType.Ball)
  I[89].Anchored = true; I[89].CanCollide = false; I[89].CanQuery = false; I[89].CanTouch = false; I[89].CastShadow = false
  I[89].Parent = folder
  I[90] = Instance.new("Attachment"); I[90].Name = "A"
  I[90]:SetAttribute("SimPath", "F10.A")
  soft(I[90], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[90].Parent = I[89]
  I[91] = Instance.new("ParticleEmitter"); I[91].Name = "Tw"
  I[91]:SetAttribute("SimPath", "F10.A.Tw")
  soft(I[91], "Brightness", 4)
  soft(I[91], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[91], "Enabled", true)
  soft(I[91], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[91], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[91], "FlipbookStartRandom", true)
  soft(I[91], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[91], "LightEmission", 1)
  soft(I[91], "LightInfluence", 0)
  soft(I[91], "LockedToPart", true)
  soft(I[91], "Rate", 0)
  soft(I[91], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.5, 1.25, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  soft(I[91], "Speed", NumberRange.new(0, 0))
  I[91].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[91], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[91].Rate = 0
  I[91].Parent = I[90]
  I[92] = Instance.new("Part"); I[92].Name = "F11"
  I[92]:SetAttribute("SimPath", "F11")
  soft(I[92], "CFrame", CFrame.new(9.9593, 0.6, -5.75, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[92], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[92], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[92], "Material", Enum.Material.Neon)
  soft(I[92], "Transparency", 1)
  soft(I[92], "Shape", Enum.PartType.Ball)
  I[92].Anchored = true; I[92].CanCollide = false; I[92].CanQuery = false; I[92].CanTouch = false; I[92].CastShadow = false
  I[92].Parent = folder
  I[93] = Instance.new("Attachment"); I[93].Name = "A"
  I[93]:SetAttribute("SimPath", "F11.A")
  soft(I[93], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[93].Parent = I[92]
  I[94] = Instance.new("ParticleEmitter"); I[94].Name = "Tw"
  I[94]:SetAttribute("SimPath", "F11.A.Tw")
  soft(I[94], "Brightness", 4)
  soft(I[94], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[94], "Enabled", true)
  soft(I[94], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[94], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[94], "FlipbookStartRandom", true)
  soft(I[94], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[94], "LightEmission", 1)
  soft(I[94], "LightInfluence", 0)
  soft(I[94], "LockedToPart", true)
  soft(I[94], "Rate", 0)
  soft(I[94], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.5, 1.25, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  soft(I[94], "Speed", NumberRange.new(0, 0))
  I[94].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[94], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[94].Rate = 0
  I[94].Parent = I[93]
  I[95] = Instance.new("Beam"); I[95].Name = "FL0"
  I[95]:SetAttribute("SimPath", "FL0")
  soft(I[95], "Brightness", 5)
  soft(I[95], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[95], "Enabled", false)
  soft(I[95], "FaceCamera", true)
  soft(I[95], "LightEmission", 0.8)
  soft(I[95], "LightInfluence", 0)
  soft(I[95], "Segments", 24)
  I[95].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[95], "TextureLength", 9)
  soft(I[95], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[95], "TextureSpeed", 2)
  soft(I[95], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[95], "Width0", 0)
  soft(I[95], "Width1", 0)
  I[95].Parent = folder
  I[96] = Instance.new("Beam"); I[96].Name = "FL1"
  I[96]:SetAttribute("SimPath", "FL1")
  soft(I[96], "Brightness", 5)
  soft(I[96], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[96], "Enabled", false)
  soft(I[96], "FaceCamera", true)
  soft(I[96], "LightEmission", 0.8)
  soft(I[96], "LightInfluence", 0)
  soft(I[96], "Segments", 24)
  I[96].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[96], "TextureLength", 9)
  soft(I[96], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[96], "TextureSpeed", 2)
  soft(I[96], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[96], "Width0", 0)
  soft(I[96], "Width1", 0)
  I[96].Parent = folder
  I[97] = Instance.new("Beam"); I[97].Name = "FL2"
  I[97]:SetAttribute("SimPath", "FL2")
  soft(I[97], "Brightness", 5)
  soft(I[97], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[97], "Enabled", false)
  soft(I[97], "FaceCamera", true)
  soft(I[97], "LightEmission", 0.8)
  soft(I[97], "LightInfluence", 0)
  soft(I[97], "Segments", 24)
  I[97].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[97], "TextureLength", 9)
  soft(I[97], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[97], "TextureSpeed", 2)
  soft(I[97], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[97], "Width0", 0)
  soft(I[97], "Width1", 0)
  I[97].Parent = folder
  I[98] = Instance.new("Beam"); I[98].Name = "FL3"
  I[98]:SetAttribute("SimPath", "FL3")
  soft(I[98], "Brightness", 5)
  soft(I[98], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[98], "Enabled", false)
  soft(I[98], "FaceCamera", true)
  soft(I[98], "LightEmission", 0.8)
  soft(I[98], "LightInfluence", 0)
  soft(I[98], "Segments", 24)
  I[98].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[98], "TextureLength", 9)
  soft(I[98], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[98], "TextureSpeed", 2)
  soft(I[98], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[98], "Width0", 0)
  soft(I[98], "Width1", 0)
  I[98].Parent = folder
  I[99] = Instance.new("Beam"); I[99].Name = "FL4"
  I[99]:SetAttribute("SimPath", "FL4")
  soft(I[99], "Brightness", 5)
  soft(I[99], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[99], "Enabled", false)
  soft(I[99], "FaceCamera", true)
  soft(I[99], "LightEmission", 0.8)
  soft(I[99], "LightInfluence", 0)
  soft(I[99], "Segments", 24)
  I[99].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[99], "TextureLength", 9)
  soft(I[99], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[99], "TextureSpeed", 2)
  soft(I[99], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[99], "Width0", 0)
  soft(I[99], "Width1", 0)
  I[99].Parent = folder
  I[100] = Instance.new("Beam"); I[100].Name = "FL5"
  I[100]:SetAttribute("SimPath", "FL5")
  soft(I[100], "Brightness", 5)
  soft(I[100], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[100], "Enabled", false)
  soft(I[100], "FaceCamera", true)
  soft(I[100], "LightEmission", 0.8)
  soft(I[100], "LightInfluence", 0)
  soft(I[100], "Segments", 24)
  I[100].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[100], "TextureLength", 9)
  soft(I[100], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[100], "TextureSpeed", 2)
  soft(I[100], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[100], "Width0", 0)
  soft(I[100], "Width1", 0)
  I[100].Parent = folder
  I[101] = Instance.new("Beam"); I[101].Name = "FL6"
  I[101]:SetAttribute("SimPath", "FL6")
  soft(I[101], "Brightness", 5)
  soft(I[101], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[101], "Enabled", false)
  soft(I[101], "FaceCamera", true)
  soft(I[101], "LightEmission", 0.8)
  soft(I[101], "LightInfluence", 0)
  soft(I[101], "Segments", 24)
  I[101].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[101], "TextureLength", 9)
  soft(I[101], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[101], "TextureSpeed", 2)
  soft(I[101], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[101], "Width0", 0)
  soft(I[101], "Width1", 0)
  I[101].Parent = folder
  I[102] = Instance.new("Beam"); I[102].Name = "FL7"
  I[102]:SetAttribute("SimPath", "FL7")
  soft(I[102], "Brightness", 5)
  soft(I[102], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[102], "Enabled", false)
  soft(I[102], "FaceCamera", true)
  soft(I[102], "LightEmission", 0.8)
  soft(I[102], "LightInfluence", 0)
  soft(I[102], "Segments", 24)
  I[102].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[102], "TextureLength", 9)
  soft(I[102], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[102], "TextureSpeed", 2)
  soft(I[102], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[102], "Width0", 0)
  soft(I[102], "Width1", 0)
  I[102].Parent = folder
  I[103] = Instance.new("Beam"); I[103].Name = "FL8"
  I[103]:SetAttribute("SimPath", "FL8")
  soft(I[103], "Brightness", 5)
  soft(I[103], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[103], "Enabled", false)
  soft(I[103], "FaceCamera", true)
  soft(I[103], "LightEmission", 0.8)
  soft(I[103], "LightInfluence", 0)
  soft(I[103], "Segments", 24)
  I[103].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[103], "TextureLength", 9)
  soft(I[103], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[103], "TextureSpeed", 2)
  soft(I[103], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[103], "Width0", 0)
  soft(I[103], "Width1", 0)
  I[103].Parent = folder
  I[104] = Instance.new("Beam"); I[104].Name = "FL9"
  I[104]:SetAttribute("SimPath", "FL9")
  soft(I[104], "Brightness", 5)
  soft(I[104], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[104], "Enabled", false)
  soft(I[104], "FaceCamera", true)
  soft(I[104], "LightEmission", 0.8)
  soft(I[104], "LightInfluence", 0)
  soft(I[104], "Segments", 24)
  I[104].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[104], "TextureLength", 9)
  soft(I[104], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[104], "TextureSpeed", 2)
  soft(I[104], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[104], "Width0", 0)
  soft(I[104], "Width1", 0)
  I[104].Parent = folder
  I[105] = Instance.new("Beam"); I[105].Name = "FL10"
  I[105]:SetAttribute("SimPath", "FL10")
  soft(I[105], "Brightness", 5)
  soft(I[105], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[105], "Enabled", false)
  soft(I[105], "FaceCamera", true)
  soft(I[105], "LightEmission", 0.8)
  soft(I[105], "LightInfluence", 0)
  soft(I[105], "Segments", 24)
  I[105].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[105], "TextureLength", 9)
  soft(I[105], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[105], "TextureSpeed", 2)
  soft(I[105], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[105], "Width0", 0)
  soft(I[105], "Width1", 0)
  I[105].Parent = folder
  I[106] = Instance.new("Beam"); I[106].Name = "FL11"
  I[106]:SetAttribute("SimPath", "FL11")
  soft(I[106], "Brightness", 5)
  soft(I[106], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[106], "Enabled", false)
  soft(I[106], "FaceCamera", true)
  soft(I[106], "LightEmission", 0.8)
  soft(I[106], "LightInfluence", 0)
  soft(I[106], "Segments", 24)
  I[106].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[106], "TextureLength", 9)
  soft(I[106], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[106], "TextureSpeed", 2)
  soft(I[106], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[106], "Width0", 0)
  soft(I[106], "Width1", 0)
  I[106].Parent = folder
  I[107] = meshPart(assets, "sim:star5"); I[107].Name = "Halo0"
  I[107]:SetAttribute("SimPath", "Halo0")
  soft(I[107], "CFrame", CFrame.new(0, 15.1, 1.5362, 0.9375, 0, 0.3479, -0.112, 0.9467, 0.3019, -0.3294, -0.322, 0.8876))
  soft(I[107], "Size", Vector3.new(2.4, 1.008, 0.72))
  soft(I[107], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[107], "Material", Enum.Material.SmoothPlastic)
  soft(I[107], "Transparency", 1)
  pcall(function() I[107].DoubleSided = true end)
  I[107].Anchored = true; I[107].CanCollide = false; I[107].CanQuery = false; I[107].CanTouch = false; I[107].CastShadow = false
  I[107].Parent = folder
  I[108] = Instance.new("Attachment"); I[108].Name = "A"
  I[108]:SetAttribute("SimPath", "Halo0.A")
  soft(I[108], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[108].Parent = I[107]
  I[109] = Instance.new("ParticleEmitter"); I[109].Name = "Click"
  I[109]:SetAttribute("SimPath", "Halo0.A.Click")
  soft(I[109], "Brightness", 5)
  soft(I[109], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[109], "Enabled", true)
  soft(I[109], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[109], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[109], "FlipbookStartRandom", true)
  soft(I[109], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[109], "LightEmission", 1)
  soft(I[109], "LightInfluence", 0)
  soft(I[109], "Rate", 0)
  soft(I[109], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.44, 0), NumberSequenceKeypoint.new(1, 3.12, 0)}))
  soft(I[109], "Speed", NumberRange.new(0, 0))
  I[109].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[109], "ZOffset", 2)
  I[109].Rate = 0
  I[109].Parent = I[108]
  I[110] = meshPart(assets, "sim:star5"); I[110].Name = "Halo1"
  I[110]:SetAttribute("SimPath", "Halo1")
  soft(I[110], "CFrame", CFrame.new(-3.84, 14.2426, -3.6908, -0.088, 0, -0.9961, 0.8558, 0.5117, -0.0756, 0.5097, -0.8591, -0.0451))
  soft(I[110], "Size", Vector3.new(2.4, 1.008, 0.72))
  soft(I[110], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[110], "Material", Enum.Material.SmoothPlastic)
  soft(I[110], "Transparency", 1)
  pcall(function() I[110].DoubleSided = true end)
  I[110].Anchored = true; I[110].CanCollide = false; I[110].CanQuery = false; I[110].CanTouch = false; I[110].CastShadow = false
  I[110].Parent = folder
  I[111] = Instance.new("Attachment"); I[111].Name = "A"
  I[111]:SetAttribute("SimPath", "Halo1.A")
  soft(I[111], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[111].Parent = I[110]
  I[112] = Instance.new("ParticleEmitter"); I[112].Name = "Click"
  I[112]:SetAttribute("SimPath", "Halo1.A.Click")
  soft(I[112], "Brightness", 5)
  soft(I[112], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[112], "Enabled", true)
  soft(I[112], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[112], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[112], "FlipbookStartRandom", true)
  soft(I[112], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[112], "LightEmission", 1)
  soft(I[112], "LightInfluence", 0)
  soft(I[112], "Rate", 0)
  soft(I[112], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.44, 0), NumberSequenceKeypoint.new(1, 3.12, 0)}))
  soft(I[112], "Speed", NumberRange.new(0, 0))
  I[112].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[112], "ZOffset", 2)
  I[112].Rate = 0
  I[112].Parent = I[111]
  I[113] = meshPart(assets, "sim:star5"); I[113].Name = "Halo2"
  I[113]:SetAttribute("SimPath", "Halo2")
  soft(I[113], "CFrame", CFrame.new(-6.6511, 11.9, -0.1816, -0.7865, 0, -0.6176, -0.5768, -0.3572, 0.7346, -0.2206, 0.934, 0.2809))
  soft(I[113], "Size", Vector3.new(2.4, 1.008, 0.72))
  soft(I[113], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[113], "Material", Enum.Material.SmoothPlastic)
  soft(I[113], "Transparency", 1)
  pcall(function() I[113].DoubleSided = true end)
  I[113].Anchored = true; I[113].CanCollide = false; I[113].CanQuery = false; I[113].CanTouch = false; I[113].CastShadow = false
  I[113].Parent = folder
  I[114] = Instance.new("Attachment"); I[114].Name = "A"
  I[114]:SetAttribute("SimPath", "Halo2.A")
  soft(I[114], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[114].Parent = I[113]
  I[115] = Instance.new("ParticleEmitter"); I[115].Name = "Click"
  I[115]:SetAttribute("SimPath", "Halo2.A.Click")
  soft(I[115], "Brightness", 5)
  soft(I[115], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[115], "Enabled", true)
  soft(I[115], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[115], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[115], "FlipbookStartRandom", true)
  soft(I[115], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[115], "LightEmission", 1)
  soft(I[115], "LightInfluence", 0)
  soft(I[115], "Rate", 0)
  soft(I[115], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.44, 0), NumberSequenceKeypoint.new(1, 3.12, 0)}))
  soft(I[115], "Speed", NumberRange.new(0, 0))
  I[115].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[115], "ZOffset", 2)
  I[115].Rate = 0
  I[115].Parent = I[114]
  I[116] = meshPart(assets, "sim:star5"); I[116].Name = "Halo3"
  I[116]:SetAttribute("SimPath", "Halo3")
  soft(I[116], "CFrame", CFrame.new(-7.68, 8.7, -0.5592, 0.5444, 0, 0.8388, -0.4097, -0.8726, 0.2659, 0.732, -0.4884, -0.475))
  soft(I[116], "Size", Vector3.new(2.4, 1.008, 0.72))
  soft(I[116], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[116], "Material", Enum.Material.SmoothPlastic)
  soft(I[116], "Transparency", 1)
  pcall(function() I[116].DoubleSided = true end)
  I[116].Anchored = true; I[116].CanCollide = false; I[116].CanQuery = false; I[116].CanTouch = false; I[116].CastShadow = false
  I[116].Parent = folder
  I[117] = Instance.new("Attachment"); I[117].Name = "A"
  I[117]:SetAttribute("SimPath", "Halo3.A")
  soft(I[117], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[117].Parent = I[116]
  I[118] = Instance.new("ParticleEmitter"); I[118].Name = "Click"
  I[118]:SetAttribute("SimPath", "Halo3.A.Click")
  soft(I[118], "Brightness", 5)
  soft(I[118], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[118], "Enabled", true)
  soft(I[118], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[118], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[118], "FlipbookStartRandom", true)
  soft(I[118], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[118], "LightEmission", 1)
  soft(I[118], "LightInfluence", 0)
  soft(I[118], "Rate", 0)
  soft(I[118], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.44, 0), NumberSequenceKeypoint.new(1, 3.12, 0)}))
  soft(I[118], "Speed", NumberRange.new(0, 0))
  I[118].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[118], "ZOffset", 2)
  I[118].Rate = 0
  I[118].Parent = I[117]
  I[119] = meshPart(assets, "sim:star5"); I[119].Name = "Halo4"
  I[119]:SetAttribute("SimPath", "Halo4")
  soft(I[119], "CFrame", CFrame.new(-6.6511, 5.5, -1.616, -0.1688, 0, -0.9857, -0.6113, -0.7845, 0.1047, -0.7732, 0.6202, 0.1324))
  soft(I[119], "Size", Vector3.new(2.4, 1.008, 0.72))
  soft(I[119], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[119], "Material", Enum.Material.SmoothPlastic)
  soft(I[119], "Transparency", 1)
  pcall(function() I[119].DoubleSided = true end)
  I[119].Anchored = true; I[119].CanCollide = false; I[119].CanQuery = false; I[119].CanTouch = false; I[119].CastShadow = false
  I[119].Parent = folder
  I[120] = Instance.new("Attachment"); I[120].Name = "A"
  I[120]:SetAttribute("SimPath", "Halo4.A")
  soft(I[120], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[120].Parent = I[119]
  I[121] = Instance.new("ParticleEmitter"); I[121].Name = "Click"
  I[121]:SetAttribute("SimPath", "Halo4.A.Click")
  soft(I[121], "Brightness", 5)
  soft(I[121], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[121], "Enabled", true)
  soft(I[121], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[121], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[121], "FlipbookStartRandom", true)
  soft(I[121], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[121], "LightEmission", 1)
  soft(I[121], "LightInfluence", 0)
  soft(I[121], "Rate", 0)
  soft(I[121], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.44, 0), NumberSequenceKeypoint.new(1, 3.12, 0)}))
  soft(I[121], "Speed", NumberRange.new(0, 0))
  I[121].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[121], "ZOffset", 2)
  I[121].Rate = 0
  I[121].Parent = I[120]
  I[122] = meshPart(assets, "sim:star5"); I[122].Name = "Halo5"
  I[122]:SetAttribute("SimPath", "Halo5")
  soft(I[122], "CFrame", CFrame.new(-3.84, 3.1574, 1.7689, -0.9617, 0, -0.274, 0.0857, 0.9499, -0.3007, 0.2603, -0.3126, -0.9135))
  soft(I[122], "Size", Vector3.new(2.4, 1.008, 0.72))
  soft(I[122], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[122], "Material", Enum.Material.SmoothPlastic)
  soft(I[122], "Transparency", 1)
  pcall(function() I[122].DoubleSided = true end)
  I[122].Anchored = true; I[122].CanCollide = false; I[122].CanQuery = false; I[122].CanTouch = false; I[122].CastShadow = false
  I[122].Parent = folder
  I[123] = Instance.new("Attachment"); I[123].Name = "A"
  I[123]:SetAttribute("SimPath", "Halo5.A")
  soft(I[123], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[123].Parent = I[122]
  I[124] = Instance.new("ParticleEmitter"); I[124].Name = "Click"
  I[124]:SetAttribute("SimPath", "Halo5.A.Click")
  soft(I[124], "Brightness", 5)
  soft(I[124], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[124], "Enabled", true)
  soft(I[124], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[124], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[124], "FlipbookStartRandom", true)
  soft(I[124], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[124], "LightEmission", 1)
  soft(I[124], "LightInfluence", 0)
  soft(I[124], "Rate", 0)
  soft(I[124], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.44, 0), NumberSequenceKeypoint.new(1, 3.12, 0)}))
  soft(I[124], "Speed", NumberRange.new(0, 0))
  I[124].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[124], "ZOffset", 2)
  I[124].Rate = 0
  I[124].Parent = I[123]
  I[125] = meshPart(assets, "sim:star5"); I[125].Name = "Halo6"
  I[125]:SetAttribute("SimPath", "Halo6")
  soft(I[125], "CFrame", CFrame.new(0, 2.3, -1.5309, 0.9746, 0, 0.2238, 0.2223, -0.1144, -0.9682, 0.0256, 0.9934, -0.1115))
  soft(I[125], "Size", Vector3.new(2.4, 1.008, 0.72))
  soft(I[125], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[125], "Material", Enum.Material.SmoothPlastic)
  soft(I[125], "Transparency", 1)
  pcall(function() I[125].DoubleSided = true end)
  I[125].Anchored = true; I[125].CanCollide = false; I[125].CanQuery = false; I[125].CanTouch = false; I[125].CastShadow = false
  I[125].Parent = folder
  I[126] = Instance.new("Attachment"); I[126].Name = "A"
  I[126]:SetAttribute("SimPath", "Halo6.A")
  soft(I[126], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[126].Parent = I[125]
  I[127] = Instance.new("ParticleEmitter"); I[127].Name = "Click"
  I[127]:SetAttribute("SimPath", "Halo6.A.Click")
  soft(I[127], "Brightness", 5)
  soft(I[127], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[127], "Enabled", true)
  soft(I[127], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[127], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[127], "FlipbookStartRandom", true)
  soft(I[127], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[127], "LightEmission", 1)
  soft(I[127], "LightInfluence", 0)
  soft(I[127], "Rate", 0)
  soft(I[127], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.44, 0), NumberSequenceKeypoint.new(1, 3.12, 0)}))
  soft(I[127], "Speed", NumberRange.new(0, 0))
  I[127].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[127], "ZOffset", 2)
  I[127].Rate = 0
  I[127].Parent = I[126]
  I[128] = meshPart(assets, "sim:star5"); I[128].Name = "Halo7"
  I[128]:SetAttribute("SimPath", "Halo7")
  soft(I[128], "CFrame", CFrame.new(3.84, 3.1574, -4.0353, -0.417, 0, 0.9089, 0.1989, -0.9758, 0.0912, 0.8869, 0.2188, 0.4069))
  soft(I[128], "Size", Vector3.new(2.4, 1.008, 0.72))
  soft(I[128], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[128], "Material", Enum.Material.SmoothPlastic)
  soft(I[128], "Transparency", 1)
  pcall(function() I[128].DoubleSided = true end)
  I[128].Anchored = true; I[128].CanCollide = false; I[128].CanQuery = false; I[128].CanTouch = false; I[128].CastShadow = false
  I[128].Parent = folder
  I[129] = Instance.new("Attachment"); I[129].Name = "A"
  I[129]:SetAttribute("SimPath", "Halo7.A")
  soft(I[129], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[129].Parent = I[128]
  I[130] = Instance.new("ParticleEmitter"); I[130].Name = "Click"
  I[130]:SetAttribute("SimPath", "Halo7.A.Click")
  soft(I[130], "Brightness", 5)
  soft(I[130], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[130], "Enabled", true)
  soft(I[130], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[130], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[130], "FlipbookStartRandom", true)
  soft(I[130], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[130], "LightEmission", 1)
  soft(I[130], "LightInfluence", 0)
  soft(I[130], "Rate", 0)
  soft(I[130], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.44, 0), NumberSequenceKeypoint.new(1, 3.12, 0)}))
  soft(I[130], "Speed", NumberRange.new(0, 0))
  I[130].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[130], "ZOffset", 2)
  I[130].Rate = 0
  I[130].Parent = I[129]
  I[131] = meshPart(assets, "sim:star5"); I[131].Name = "Halo8"
  I[131]:SetAttribute("SimPath", "Halo8")
  soft(I[131], "CFrame", CFrame.new(6.6511, 5.5, -1.9199, -0.9869, 0, -0.1611, 0.1013, 0.7776, -0.6205, 0.1253, -0.6287, -0.7675))
  soft(I[131], "Size", Vector3.new(2.4, 1.008, 0.72))
  soft(I[131], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[131], "Material", Enum.Material.SmoothPlastic)
  soft(I[131], "Transparency", 1)
  pcall(function() I[131].DoubleSided = true end)
  I[131].Anchored = true; I[131].CanCollide = false; I[131].CanQuery = false; I[131].CanTouch = false; I[131].CastShadow = false
  I[131].Parent = folder
  I[132] = Instance.new("Attachment"); I[132].Name = "A"
  I[132]:SetAttribute("SimPath", "Halo8.A")
  soft(I[132], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[132].Parent = I[131]
  I[133] = Instance.new("ParticleEmitter"); I[133].Name = "Click"
  I[133]:SetAttribute("SimPath", "Halo8.A.Click")
  soft(I[133], "Brightness", 5)
  soft(I[133], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[133], "Enabled", true)
  soft(I[133], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[133], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[133], "FlipbookStartRandom", true)
  soft(I[133], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[133], "LightEmission", 1)
  soft(I[133], "LightInfluence", 0)
  soft(I[133], "Rate", 0)
  soft(I[133], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.44, 0), NumberSequenceKeypoint.new(1, 3.12, 0)}))
  soft(I[133], "Speed", NumberRange.new(0, 0))
  I[133].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[133], "ZOffset", 2)
  I[133].Rate = 0
  I[133].Parent = I[132]
  I[134] = meshPart(assets, "sim:star5"); I[134].Name = "Halo9"
  I[134]:SetAttribute("SimPath", "Halo9")
  soft(I[134], "CFrame", CFrame.new(7.68, 8.7, -0.8369, 0.9888, 0, 0.1493, 0.1488, 0.0871, -0.985, -0.013, 0.9962, 0.0861))
  soft(I[134], "Size", Vector3.new(2.4, 1.008, 0.72))
  soft(I[134], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[134], "Material", Enum.Material.SmoothPlastic)
  soft(I[134], "Transparency", 1)
  pcall(function() I[134].DoubleSided = true end)
  I[134].Anchored = true; I[134].CanCollide = false; I[134].CanQuery = false; I[134].CanTouch = false; I[134].CastShadow = false
  I[134].Parent = folder
  I[135] = Instance.new("Attachment"); I[135].Name = "A"
  I[135]:SetAttribute("SimPath", "Halo9.A")
  soft(I[135], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[135].Parent = I[134]
  I[136] = Instance.new("ParticleEmitter"); I[136].Name = "Click"
  I[136]:SetAttribute("SimPath", "Halo9.A.Click")
  soft(I[136], "Brightness", 5)
  soft(I[136], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[136], "Enabled", true)
  soft(I[136], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[136], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[136], "FlipbookStartRandom", true)
  soft(I[136], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[136], "LightEmission", 1)
  soft(I[136], "LightInfluence", 0)
  soft(I[136], "Rate", 0)
  soft(I[136], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.44, 0), NumberSequenceKeypoint.new(1, 3.12, 0)}))
  soft(I[136], "Speed", NumberRange.new(0, 0))
  I[136].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[136], "ZOffset", 2)
  I[136].Rate = 0
  I[136].Parent = I[135]
  I[137] = meshPart(assets, "sim:star5"); I[137].Name = "Halo10"
  I[137]:SetAttribute("SimPath", "Halo10")
  soft(I[137], "CFrame", CFrame.new(6.6511, 11.9, -2.2491, -0.9979, 0, -0.0642, -0.0486, 0.6533, 0.7556, 0.0419, 0.7571, -0.6519))
  soft(I[137], "Size", Vector3.new(2.4, 1.008, 0.72))
  soft(I[137], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[137], "Material", Enum.Material.SmoothPlastic)
  soft(I[137], "Transparency", 1)
  pcall(function() I[137].DoubleSided = true end)
  I[137].Anchored = true; I[137].CanCollide = false; I[137].CanQuery = false; I[137].CanTouch = false; I[137].CastShadow = false
  I[137].Parent = folder
  I[138] = Instance.new("Attachment"); I[138].Name = "A"
  I[138]:SetAttribute("SimPath", "Halo10.A")
  soft(I[138], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[138].Parent = I[137]
  I[139] = Instance.new("ParticleEmitter"); I[139].Name = "Click"
  I[139]:SetAttribute("SimPath", "Halo10.A.Click")
  soft(I[139], "Brightness", 5)
  soft(I[139], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[139], "Enabled", true)
  soft(I[139], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[139], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[139], "FlipbookStartRandom", true)
  soft(I[139], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[139], "LightEmission", 1)
  soft(I[139], "LightInfluence", 0)
  soft(I[139], "Rate", 0)
  soft(I[139], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.44, 0), NumberSequenceKeypoint.new(1, 3.12, 0)}))
  soft(I[139], "Speed", NumberRange.new(0, 0))
  I[139].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[139], "ZOffset", 2)
  I[139].Rate = 0
  I[139].Parent = I[138]
  I[140] = meshPart(assets, "sim:star5"); I[140].Name = "Halo11"
  I[140]:SetAttribute("SimPath", "Halo11")
  soft(I[140], "CFrame", CFrame.new(3.84, 14.2426, 1.7921, 0.4153, 0, 0.9097, -0.8092, -0.4569, 0.3694, 0.4156, -0.8895, -0.1897))
  soft(I[140], "Size", Vector3.new(2.4, 1.008, 0.72))
  soft(I[140], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[140], "Material", Enum.Material.SmoothPlastic)
  soft(I[140], "Transparency", 1)
  pcall(function() I[140].DoubleSided = true end)
  I[140].Anchored = true; I[140].CanCollide = false; I[140].CanQuery = false; I[140].CanTouch = false; I[140].CastShadow = false
  I[140].Parent = folder
  I[141] = Instance.new("Attachment"); I[141].Name = "A"
  I[141]:SetAttribute("SimPath", "Halo11.A")
  soft(I[141], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[141].Parent = I[140]
  I[142] = Instance.new("ParticleEmitter"); I[142].Name = "Click"
  I[142]:SetAttribute("SimPath", "Halo11.A.Click")
  soft(I[142], "Brightness", 5)
  soft(I[142], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[142], "Enabled", true)
  soft(I[142], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[142], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[142], "FlipbookStartRandom", true)
  soft(I[142], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[142], "LightEmission", 1)
  soft(I[142], "LightInfluence", 0)
  soft(I[142], "Rate", 0)
  soft(I[142], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.44, 0), NumberSequenceKeypoint.new(1, 3.12, 0)}))
  soft(I[142], "Speed", NumberRange.new(0, 0))
  I[142].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[142], "ZOffset", 2)
  I[142].Rate = 0
  I[142].Parent = I[141]
  I[143] = Instance.new("Part"); I[143].Name = "HaloGlow"
  I[143]:SetAttribute("SimPath", "HaloGlow")
  soft(I[143], "CFrame", CFrame.new(0, 8.2, -1.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[143], "Size", Vector3.new(1, 1, 1))
  soft(I[143], "Transparency", 1)
  I[143].Anchored = true; I[143].CanCollide = false; I[143].CanQuery = false; I[143].CanTouch = false; I[143].CastShadow = false
  I[143].Parent = folder
  I[144] = Instance.new("Attachment"); I[144].Name = "A"
  I[144]:SetAttribute("SimPath", "HaloGlow.A")
  soft(I[144], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[144].Parent = I[143]
  I[145] = Instance.new("ParticleEmitter"); I[145].Name = "Glow"
  I[145]:SetAttribute("SimPath", "HaloGlow.A.Glow")
  soft(I[145], "Brightness", 1.6)
  soft(I[145], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[145], "Enabled", true)
  soft(I[145], "Lifetime", NumberRange.new(1.35, 1.35))
  soft(I[145], "LightEmission", 1)
  soft(I[145], "LightInfluence", 0)
  soft(I[145], "Rate", 0)
  soft(I[145], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.5, 0), NumberSequenceKeypoint.new(0.2, 6, 0), NumberSequenceKeypoint.new(1, 4, 0)}))
  soft(I[145], "Speed", NumberRange.new(0, 0))
  I[145].Texture = tex(assets, "sim:glow_soft")
  soft(I[145], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.15, 0.45, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[145], "ZOffset", -2)
  I[145].Rate = 0
  I[145].Parent = I[144]
  I[146] = Instance.new("Part"); I[146].Name = "HaloRing"
  I[146]:SetAttribute("SimPath", "HaloRing")
  soft(I[146], "CFrame", CFrame.new(0, 8.2, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[146], "Size", Vector3.new(1, 1, 1))
  soft(I[146], "Transparency", 1)
  I[146].Anchored = true; I[146].CanCollide = false; I[146].CanQuery = false; I[146].CanTouch = false; I[146].CastShadow = false
  I[146].Parent = folder
  I[147] = Instance.new("Attachment"); I[147].Name = "A"
  I[147]:SetAttribute("SimPath", "HaloRing.A")
  soft(I[147], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[147].Parent = I[146]
  I[148] = Instance.new("ParticleEmitter"); I[148].Name = "Ring"
  I[148]:SetAttribute("SimPath", "HaloRing.A.Ring")
  soft(I[148], "Brightness", 7)
  soft(I[148], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[148], "EmissionDirection", Enum.NormalId.Back)
  soft(I[148], "Enabled", true)
  soft(I[148], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[148], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[148], "FlipbookBlendFrames", false)
  soft(I[148], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[148], "LightEmission", 0.5)
  soft(I[148], "LightInfluence", 0)
  soft(I[148], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[148], "Rate", 0)
  soft(I[148], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.875, 0), NumberSequenceKeypoint.new(1, 7.5, 0)}))
  soft(I[148], "Speed", NumberRange.new(0.0074, 0.0074))
  I[148].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[148], "ZOffset", 0.4)
  I[148].Rate = 0
  I[148].Parent = I[147]
  I[149] = Instance.new("Part"); I[149].Name = "Land"
  I[149]:SetAttribute("SimPath", "Land")
  soft(I[149], "CFrame", CFrame.new(0, 0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[149], "Size", Vector3.new(1, 0.1, 1))
  soft(I[149], "Transparency", 1)
  I[149].Anchored = true; I[149].CanCollide = false; I[149].CanQuery = false; I[149].CanTouch = false; I[149].CastShadow = false
  I[149].Parent = folder
  I[150] = Instance.new("Attachment"); I[150].Name = "A"
  I[150]:SetAttribute("SimPath", "Land.A")
  soft(I[150], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[150].Parent = I[149]
  I[151] = Instance.new("ParticleEmitter"); I[151].Name = "Ring"
  I[151]:SetAttribute("SimPath", "Land.A.Ring")
  soft(I[151], "Brightness", 7)
  soft(I[151], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[151], "Enabled", true)
  soft(I[151], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[151], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[151], "FlipbookBlendFrames", false)
  soft(I[151], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[151], "LightEmission", 0.5)
  soft(I[151], "LightInfluence", 0)
  soft(I[151], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[151], "Rate", 0)
  soft(I[151], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.25, 0), NumberSequenceKeypoint.new(1, 9, 0)}))
  soft(I[151], "Speed", NumberRange.new(0.0074, 0.0074))
  I[151].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[151], "ZOffset", 0.3)
  I[151].Rate = 0
  I[151].Parent = I[150]
  I[152] = Instance.new("ParticleEmitter"); I[152].Name = "Ring2"
  I[152]:SetAttribute("SimPath", "Land.A.Ring2")
  soft(I[152], "Brightness", 7)
  soft(I[152], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[152], "Enabled", true)
  soft(I[152], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[152], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[152], "FlipbookBlendFrames", false)
  soft(I[152], "Lifetime", NumberRange.new(0.8775, 0.8775))
  soft(I[152], "LightEmission", 0.2)
  soft(I[152], "LightInfluence", 0)
  soft(I[152], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[152], "Rate", 0)
  soft(I[152], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.35, 0), NumberSequenceKeypoint.new(1, 6.3, 0)}))
  soft(I[152], "Speed", NumberRange.new(0.0074, 0.0074))
  I[152].Texture = tex(assets, "sim:ring_cel_4x4")
  soft(I[152], "ZOffset", 0.2)
  I[152].Rate = 0
  I[152].Parent = I[150]
  I[153] = Instance.new("Part"); I[153].Name = "Rim"
  I[153]:SetAttribute("SimPath", "Rim")
  soft(I[153], "CFrame", CFrame.new(0, 1.9, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[153], "Size", Vector3.new(9, 0.3, 9))
  soft(I[153], "Transparency", 1)
  I[153].Anchored = true; I[153].CanCollide = false; I[153].CanQuery = false; I[153].CanTouch = false; I[153].CastShadow = false
  I[153].Parent = folder
  I[154] = Instance.new("ParticleEmitter"); I[154].Name = "Fire"
  I[154]:SetAttribute("SimPath", "Rim.Fire")
  soft(I[154], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[154], "Brightness", 3)
  soft(I[154], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.1, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[154], "Enabled", true)
  soft(I[154], "Lifetime", NumberRange.new(0.375, 0.75))
  soft(I[154], "LightEmission", 0.4)
  soft(I[154], "LightInfluence", 0)
  soft(I[154], "Orientation", Enum.ParticleOrientation.FacingCameraWorldUp)
  soft(I[154], "Rate", 0)
  soft(I[154], "Rotation", NumberRange.new(-14, 14))
  soft(I[154], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[154], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[154], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.595, 0), NumberSequenceKeypoint.new(0.3, 1.7, 0.425), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[154], "Speed", NumberRange.new(0.1476, 0.7378))
  soft(I[154], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.7, 0)}))
  I[154].Texture = tex(assets, "sim:flame_tongue")
  soft(I[154], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.6, 0.25, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[154], "ZOffset", 1)
  I[154].Rate = 0
  I[154].Parent = I[153]
  I[155] = Instance.new("Part"); I[155].Name = "Twinkle"
  I[155]:SetAttribute("SimPath", "Twinkle")
  soft(I[155], "CFrame", CFrame.new(0, 5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[155], "Size", Vector3.new(14, 8, 12))
  soft(I[155], "Transparency", 1)
  soft(I[155], "Shape", Enum.PartType.Ball)
  I[155].Anchored = true; I[155].CanCollide = false; I[155].CanQuery = false; I[155].CanTouch = false; I[155].CastShadow = false
  I[155].Parent = folder
  I[156] = Instance.new("ParticleEmitter"); I[156].Name = "Up"
  I[156]:SetAttribute("SimPath", "Twinkle.Up")
  soft(I[156], "Acceleration", Vector3.new(0, 1.045, 0))
  soft(I[156], "Brightness", 5)
  soft(I[156], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[156], "Enabled", false)
  soft(I[156], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[156], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[156], "FlipbookStartRandom", true)
  soft(I[156], "Lifetime", NumberRange.new(1.05, 1.95))
  soft(I[156], "LightEmission", 0.7)
  soft(I[156], "LightInfluence", 0)
  soft(I[156], "Rate", 0)
  soft(I[156], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[156], "Rotation", NumberRange.new(-20, 20))
  soft(I[156], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[156], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.25, 0.6, 0.21), NumberSequenceKeypoint.new(0.5, 0.3, 0.12), NumberSequenceKeypoint.new(0.7, 0.54, 0.18), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[156], "Speed", NumberRange.new(0.2951, 1.1805))
  I[156].Texture = tex(assets, "sim:impact_star4_2x2")
  I[156].Rate = 0
  I[156].Parent = I[155]
  I[157] = Instance.new("Part"); I[157].Name = "Lamp"
  I[157]:SetAttribute("SimPath", "Lamp")
  soft(I[157], "CFrame", CFrame.new(0, 6, 1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[157], "Size", Vector3.new(1, 1, 1))
  soft(I[157], "Transparency", 1)
  I[157].Anchored = true; I[157].CanCollide = false; I[157].CanQuery = false; I[157].CanTouch = false; I[157].CastShadow = false
  I[157].Parent = folder
  I[158] = Instance.new("PointLight"); I[158].Name = "L"
  I[158]:SetAttribute("SimPath", "Lamp.L")
  soft(I[158], "Brightness", 0)
  soft(I[158], "Color", Color3.new(0.62, 0.66, 1))
  soft(I[158], "Enabled", true)
  soft(I[158], "Range", 30)
  I[158].Parent = I[157]
  I[159] = meshPart(assets, "sim:star5"); I[159].Name = "Halo0Glow"
  I[159]:SetAttribute("SimPath", "Halo0Glow")
  soft(I[159], "CFrame", CFrame.new(0, 15.1, 1.5362, 0.9375, 0, 0.3479, -0.112, 0.9467, 0.3019, -0.3294, -0.322, 0.8876))
  soft(I[159], "Size", Vector3.new(2.496, 1.0483, 0.7488))
  soft(I[159], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[159], "Material", Enum.Material.Neon)
  soft(I[159], "Transparency", 1)
  pcall(function() I[159].DoubleSided = true end)
  I[159].Anchored = true; I[159].CanCollide = false; I[159].CanQuery = false; I[159].CanTouch = false; I[159].CastShadow = false
  I[159].Parent = folder
  I[160] = meshPart(assets, "sim:star5"); I[160].Name = "Halo1Glow"
  I[160]:SetAttribute("SimPath", "Halo1Glow")
  soft(I[160], "CFrame", CFrame.new(-3.84, 14.2426, -3.6908, -0.088, 0, -0.9961, 0.8558, 0.5117, -0.0756, 0.5097, -0.8591, -0.0451))
  soft(I[160], "Size", Vector3.new(2.496, 1.0483, 0.7488))
  soft(I[160], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[160], "Material", Enum.Material.Neon)
  soft(I[160], "Transparency", 1)
  pcall(function() I[160].DoubleSided = true end)
  I[160].Anchored = true; I[160].CanCollide = false; I[160].CanQuery = false; I[160].CanTouch = false; I[160].CastShadow = false
  I[160].Parent = folder
  I[161] = meshPart(assets, "sim:star5"); I[161].Name = "Halo2Glow"
  I[161]:SetAttribute("SimPath", "Halo2Glow")
  soft(I[161], "CFrame", CFrame.new(-6.6511, 11.9, -0.1816, -0.7865, 0, -0.6176, -0.5768, -0.3572, 0.7346, -0.2206, 0.934, 0.2809))
  soft(I[161], "Size", Vector3.new(2.496, 1.0483, 0.7488))
  soft(I[161], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[161], "Material", Enum.Material.Neon)
  soft(I[161], "Transparency", 1)
  pcall(function() I[161].DoubleSided = true end)
  I[161].Anchored = true; I[161].CanCollide = false; I[161].CanQuery = false; I[161].CanTouch = false; I[161].CastShadow = false
  I[161].Parent = folder
  I[162] = meshPart(assets, "sim:star5"); I[162].Name = "Halo3Glow"
  I[162]:SetAttribute("SimPath", "Halo3Glow")
  soft(I[162], "CFrame", CFrame.new(-7.68, 8.7, -0.5592, 0.5444, 0, 0.8388, -0.4097, -0.8726, 0.2659, 0.732, -0.4884, -0.475))
  soft(I[162], "Size", Vector3.new(2.496, 1.0483, 0.7488))
  soft(I[162], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[162], "Material", Enum.Material.Neon)
  soft(I[162], "Transparency", 1)
  pcall(function() I[162].DoubleSided = true end)
  I[162].Anchored = true; I[162].CanCollide = false; I[162].CanQuery = false; I[162].CanTouch = false; I[162].CastShadow = false
  I[162].Parent = folder
  I[163] = meshPart(assets, "sim:star5"); I[163].Name = "Halo4Glow"
  I[163]:SetAttribute("SimPath", "Halo4Glow")
  soft(I[163], "CFrame", CFrame.new(-6.6511, 5.5, -1.616, -0.1688, 0, -0.9857, -0.6113, -0.7845, 0.1047, -0.7732, 0.6202, 0.1324))
  soft(I[163], "Size", Vector3.new(2.496, 1.0483, 0.7488))
  soft(I[163], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[163], "Material", Enum.Material.Neon)
  soft(I[163], "Transparency", 1)
  pcall(function() I[163].DoubleSided = true end)
  I[163].Anchored = true; I[163].CanCollide = false; I[163].CanQuery = false; I[163].CanTouch = false; I[163].CastShadow = false
  I[163].Parent = folder
  I[164] = meshPart(assets, "sim:star5"); I[164].Name = "Halo5Glow"
  I[164]:SetAttribute("SimPath", "Halo5Glow")
  soft(I[164], "CFrame", CFrame.new(-3.84, 3.1574, 1.7689, -0.9617, 0, -0.274, 0.0857, 0.9499, -0.3007, 0.2603, -0.3126, -0.9135))
  soft(I[164], "Size", Vector3.new(2.496, 1.0483, 0.7488))
  soft(I[164], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[164], "Material", Enum.Material.Neon)
  soft(I[164], "Transparency", 1)
  pcall(function() I[164].DoubleSided = true end)
  I[164].Anchored = true; I[164].CanCollide = false; I[164].CanQuery = false; I[164].CanTouch = false; I[164].CastShadow = false
  I[164].Parent = folder
  I[165] = meshPart(assets, "sim:star5"); I[165].Name = "Halo6Glow"
  I[165]:SetAttribute("SimPath", "Halo6Glow")
  soft(I[165], "CFrame", CFrame.new(0, 2.3, -1.5309, 0.9746, 0, 0.2238, 0.2223, -0.1144, -0.9682, 0.0256, 0.9934, -0.1115))
  soft(I[165], "Size", Vector3.new(2.496, 1.0483, 0.7488))
  soft(I[165], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[165], "Material", Enum.Material.Neon)
  soft(I[165], "Transparency", 1)
  pcall(function() I[165].DoubleSided = true end)
  I[165].Anchored = true; I[165].CanCollide = false; I[165].CanQuery = false; I[165].CanTouch = false; I[165].CastShadow = false
  I[165].Parent = folder
  I[166] = meshPart(assets, "sim:star5"); I[166].Name = "Halo7Glow"
  I[166]:SetAttribute("SimPath", "Halo7Glow")
  soft(I[166], "CFrame", CFrame.new(3.84, 3.1574, -4.0353, -0.417, 0, 0.9089, 0.1989, -0.9758, 0.0912, 0.8869, 0.2188, 0.4069))
  soft(I[166], "Size", Vector3.new(2.496, 1.0483, 0.7488))
  soft(I[166], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[166], "Material", Enum.Material.Neon)
  soft(I[166], "Transparency", 1)
  pcall(function() I[166].DoubleSided = true end)
  I[166].Anchored = true; I[166].CanCollide = false; I[166].CanQuery = false; I[166].CanTouch = false; I[166].CastShadow = false
  I[166].Parent = folder
  I[167] = meshPart(assets, "sim:star5"); I[167].Name = "Halo8Glow"
  I[167]:SetAttribute("SimPath", "Halo8Glow")
  soft(I[167], "CFrame", CFrame.new(6.6511, 5.5, -1.9199, -0.9869, 0, -0.1611, 0.1013, 0.7776, -0.6205, 0.1253, -0.6287, -0.7675))
  soft(I[167], "Size", Vector3.new(2.496, 1.0483, 0.7488))
  soft(I[167], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[167], "Material", Enum.Material.Neon)
  soft(I[167], "Transparency", 1)
  pcall(function() I[167].DoubleSided = true end)
  I[167].Anchored = true; I[167].CanCollide = false; I[167].CanQuery = false; I[167].CanTouch = false; I[167].CastShadow = false
  I[167].Parent = folder
  I[168] = meshPart(assets, "sim:star5"); I[168].Name = "Halo9Glow"
  I[168]:SetAttribute("SimPath", "Halo9Glow")
  soft(I[168], "CFrame", CFrame.new(7.68, 8.7, -0.8369, 0.9888, 0, 0.1493, 0.1488, 0.0871, -0.985, -0.013, 0.9962, 0.0861))
  soft(I[168], "Size", Vector3.new(2.496, 1.0483, 0.7488))
  soft(I[168], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[168], "Material", Enum.Material.Neon)
  soft(I[168], "Transparency", 1)
  pcall(function() I[168].DoubleSided = true end)
  I[168].Anchored = true; I[168].CanCollide = false; I[168].CanQuery = false; I[168].CanTouch = false; I[168].CastShadow = false
  I[168].Parent = folder
  I[169] = meshPart(assets, "sim:star5"); I[169].Name = "Halo10Glow"
  I[169]:SetAttribute("SimPath", "Halo10Glow")
  soft(I[169], "CFrame", CFrame.new(6.6511, 11.9, -2.2491, -0.9979, 0, -0.0642, -0.0486, 0.6533, 0.7556, 0.0419, 0.7571, -0.6519))
  soft(I[169], "Size", Vector3.new(2.496, 1.0483, 0.7488))
  soft(I[169], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[169], "Material", Enum.Material.Neon)
  soft(I[169], "Transparency", 1)
  pcall(function() I[169].DoubleSided = true end)
  I[169].Anchored = true; I[169].CanCollide = false; I[169].CanQuery = false; I[169].CanTouch = false; I[169].CastShadow = false
  I[169].Parent = folder
  I[170] = meshPart(assets, "sim:star5"); I[170].Name = "Halo11Glow"
  I[170]:SetAttribute("SimPath", "Halo11Glow")
  soft(I[170], "CFrame", CFrame.new(3.84, 14.2426, 1.7921, 0.4153, 0, 0.9097, -0.8092, -0.4569, 0.3694, 0.4156, -0.8895, -0.1897))
  soft(I[170], "Size", Vector3.new(2.496, 1.0483, 0.7488))
  soft(I[170], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[170], "Material", Enum.Material.Neon)
  soft(I[170], "Transparency", 1)
  pcall(function() I[170].DoubleSided = true end)
  I[170].Anchored = true; I[170].CanCollide = false; I[170].CanQuery = false; I[170].CanTouch = false; I[170].CastShadow = false
  I[170].Parent = folder
  I[171] = Instance.new("Part"); I[171].Name = "Late0"
  I[171]:SetAttribute("SimPath", "Late0")
  soft(I[171], "CFrame", CFrame.new(0, 1.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[171], "Size", Vector3.new(10.8, 2.4, 10.8))
  soft(I[171], "Transparency", 1)
  I[171].Anchored = true; I[171].CanCollide = false; I[171].CanQuery = false; I[171].CanTouch = false; I[171].CastShadow = false
  I[171].Parent = folder
  I[172] = Instance.new("ParticleEmitter"); I[172].Name = "Mote"
  I[172]:SetAttribute("SimPath", "Late0.Mote")
  soft(I[172], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[172], "Brightness", 6)
  soft(I[172], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.5, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[172], "Drag", 0.6)
  soft(I[172], "Enabled", true)
  soft(I[172], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[172], "LightEmission", 1)
  soft(I[172], "LightInfluence", 0)
  soft(I[172], "Rate", 0)
  soft(I[172], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[172], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.252, 0.096), NumberSequenceKeypoint.new(0.7, 0.18, 0.072), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[172], "Speed", NumberRange.new(0.4, 1.6))
  I[172].Texture = tex(assets, "sim:glow_soft")
  I[172].Rate = 0
  I[172].Parent = I[171]
  I[173] = Instance.new("ParticleEmitter"); I[173].Name = "Wink"
  I[173]:SetAttribute("SimPath", "Late0.Wink")
  soft(I[173], "Brightness", 4)
  soft(I[173], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[173], "Enabled", true)
  soft(I[173], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[173], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[173], "FlipbookStartRandom", true)
  soft(I[173], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[173], "LightEmission", 0.9)
  soft(I[173], "LightInfluence", 0)
  soft(I[173], "Rate", 0)
  soft(I[173], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[173], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.9, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[173], "Speed", NumberRange.new(0.1, 0.1))
  I[173].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[173], "ZOffset", 2)
  I[173].Rate = 0
  I[173].Parent = I[171]
  I[174] = Instance.new("Part"); I[174].Name = "Late0Floor"
  I[174]:SetAttribute("SimPath", "Late0Floor")
  soft(I[174], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[174], "Size", Vector3.new(1, 1, 1))
  soft(I[174], "Transparency", 1)
  I[174].Anchored = true; I[174].CanCollide = false; I[174].CanQuery = false; I[174].CanTouch = false; I[174].CastShadow = false
  I[174].Parent = folder
  I[175] = Instance.new("Attachment"); I[175].Name = "A"
  I[175]:SetAttribute("SimPath", "Late0Floor.A")
  soft(I[175], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[175].Parent = I[174]
  I[176] = Instance.new("ParticleEmitter"); I[176].Name = "Ring"
  I[176]:SetAttribute("SimPath", "Late0Floor.A.Ring")
  soft(I[176], "Brightness", 4)
  soft(I[176], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[176], "Enabled", true)
  soft(I[176], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[176], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[176], "FlipbookBlendFrames", false)
  soft(I[176], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[176], "LightEmission", 0.4)
  soft(I[176], "LightInfluence", 0)
  soft(I[176], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[176], "Rate", 0)
  soft(I[176], "Rotation", NumberRange.new(0, 360))
  soft(I[176], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3, 0), NumberSequenceKeypoint.new(0.4, 10.2, 0), NumberSequenceKeypoint.new(1, 14.4, 0)}))
  soft(I[176], "Speed", NumberRange.new(0.01, 0.01))
  I[176].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[176], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[176].Rate = 0
  I[176].Parent = I[175]
  I[177] = Instance.new("ParticleEmitter"); I[177].Name = "Pool"
  I[177]:SetAttribute("SimPath", "Late0Floor.A.Pool")
  soft(I[177], "Brightness", 2)
  soft(I[177], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[177], "Enabled", true)
  soft(I[177], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[177], "LightEmission", 0.8)
  soft(I[177], "LightInfluence", 0)
  soft(I[177], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[177], "Rate", 0)
  soft(I[177], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 7.2, 0), NumberSequenceKeypoint.new(1, 10.2, 0)}))
  soft(I[177], "Speed", NumberRange.new(0.01, 0.01))
  I[177].Texture = tex(assets, "sim:glow_falloff")
  soft(I[177], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[177].Rate = 0
  I[177].Parent = I[175]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fall.T0" then I[4].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fall.T1" then I[4].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[29].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[29].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[30].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[30].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[31].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[31].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rib0.T0" then I[35].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rib0.T1" then I[35].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rib1.T0" then I[39].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rib1.T1" then I[39].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rib2.T0" then I[43].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rib2.T1" then I[43].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rib3.T0" then I[47].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rib3.T1" then I[47].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F0.A" then I[95].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F1.A" then I[95].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F1.A" then I[96].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F2.A" then I[96].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F2.A" then I[97].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F3.A" then I[97].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F3.A" then I[98].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F4.A" then I[98].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F4.A" then I[99].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F5.A" then I[99].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F5.A" then I[100].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F6.A" then I[100].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F6.A" then I[101].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F7.A" then I[101].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F7.A" then I[102].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F8.A" then I[102].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F8.A" then I[103].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F9.A" then I[103].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F9.A" then I[104].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F10.A" then I[104].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F10.A" then I[105].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F11.A" then I[105].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F11.A" then I[106].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "F0.A" then I[106].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(10, 10.5, 23), Vector3.new(0, 6, 0)); cam.FieldOfView = 58 end
  task.delay(0.1900, function() local x = find(h, "Fall"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.1900, function() local x = find(h, "FallGlow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(0.1900, function() local x = find(h, "Fall"); x.Size = Vector3.new(0.46, 0.437, 0.1702); TweenService:Create(x, TweenInfo.new(0.475, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.6, 4.37, 1.702)}):Play() end)
  task.delay(0.1900, function() local x = find(h, "FallGlow"); x.Size = Vector3.new(0.4784, 0.4545, 0.177); TweenService:Create(x, TweenInfo.new(0.475, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.784, 4.5448, 1.7701)}):Play() end)
  task.delay(0.5700, function() local x = find(h, "Fall"); local P = {Vector3.new(-8, 20, -5), Vector3.new(0, 7.5, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.33, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 0, -1, 0, 1, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.5700, function() local x = find(h, "FallGlow"); local P = {Vector3.new(-8, 20, -5), Vector3.new(0, 7.5, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.33, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 0, -1, 0, 1, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.5700, function() local x = find(h, "Fall.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.5700, function() local x = find(h, "Fall.A.Flame"); if not x then return end; x.Rate = 82.82 end)
  task.delay(0.5700, function() local x = find(h, "Fall.A.Flame"); if not x then return end; x.Enabled = true task.delay(1.33, function() local x = find(h, "Fall.A.Flame"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.9500, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Rate = 45.17 end)
  task.delay(0.9500, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = true task.delay(0.798, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.9000, function() local x = find(h, "Fall"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.9000, function() local x = find(h, "FallGlow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.9000, function() local x = find(h, "Fall.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.9000, function() local x = find(h, "Pop.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9000, function() local x = find(h, "Pop.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9000, function() local x = find(h, "Pop.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9000, function() local x = find(h, "Pop.Bits"); if x then if x:IsA("ParticleEmitter") then x:Emit(28) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9000, function() local x = find(h, "Pop.Streaks"); if x then if x:IsA("ParticleEmitter") then x:Emit(50) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9000, function() local x = find(h, "Pop.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9000, function() local x = find(h, "PillarOut"); if not x then return end; x.Enabled = true end)
  task.delay(1.9000, function() local x = find(h, "PillarOut"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 8.5}):Play() end)
  task.delay(1.9000, function() local x = find(h, "PillarOut"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.189, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 3.825}):Play() end)
  task.delay(1.9000, function() local x = find(h, "PillarMid"); if not x then return end; x.Enabled = true end)
  task.delay(1.9000, function() local x = find(h, "PillarMid"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 5.525}):Play() end)
  task.delay(1.9000, function() local x = find(h, "PillarMid"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.189, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 2.4863}):Play() end)
  task.delay(1.9000, function() local x = find(h, "PillarCore"); if not x then return end; x.Enabled = true end)
  task.delay(1.9000, function() local x = find(h, "PillarCore"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 2.21}):Play() end)
  task.delay(1.9000, function() local x = find(h, "PillarCore"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.189, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.9945}):Play() end)
  task.delay(1.9000, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 0.81 end)
  task.delay(1.9000, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.32 end)
  task.delay(1.9000, function() if h.screen == false then return end; camfx("shake", {amp = 0.5, freq = 24, time = 0.63}) end)
  task.delay(1.9500, function() local x = find(h, "Late0Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9675, function() local x = find(h, "Dome"); if not x then return end; x.Transparency = 0.1 end)
  task.delay(1.9675, function() local x = find(h, "Dome"); TweenService:Create(x, TweenInfo.new(0.815, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(24, 10.8, 24)}):Play() end)
  task.delay(1.9675, function() local x = find(h, "DomeShell"); if not x then return end; x.Transparency = 0.6 end)
  task.delay(1.9675, function() local x = find(h, "DomeShell"); TweenService:Create(x, TweenInfo.new(0.815, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(21.6, 9.72, 21.6)}):Play() end)
  task.delay(1.9675, function() local x = find(h, "Shock.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9675, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(2.74, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Brightness = 0}):Play() end)
  task.delay(1.9675, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(2.0080, function() local x = find(h, "Rib0"); local P = {Vector3.new(7, 0.8, 0), Vector3.new(6.541, 1.161, 2.125), Vector3.new(5.465, 1.522, 3.971), Vector3.new(3.899, 1.883, 5.366), Vector3.new(2.012, 2.244, 6.192), Vector3.new(0, 2.606, 6.389), Vector3.new(-1.937, 2.967, 5.96), Vector3.new(-3.612, 3.328, 4.971), Vector3.new(-4.872, 3.689, 3.54), Vector3.new(-5.611, 4.05, 1.823), Vector3.new(-5.778, 4.411, 0), Vector3.new(-5.379, 4.772, -1.748), Vector3.new(-4.477, 5.133, -3.252), Vector3.new(-3.181, 5.494, -4.378), Vector3.new(-1.634, 5.856, -5.03), Vector3.new(0, 6.217, -5.167), Vector3.new(1.559, 6.578, -4.798), Vector3.new(2.893, 6.939, -3.982), Vector3.new(3.883, 7.3, -2.821), Vector3.new(4.449, 7.661, -1.446), Vector3.new(4.556, 8.022, 0), Vector3.new(4.216, 8.383, 1.37), Vector3.new(3.488, 8.744, 2.534), Vector3.new(2.462, 9.106, 3.389), Vector3.new(1.257, 9.467, 3.868), Vector3.new(0, 9.828, 3.944), Vector3.new(-1.181, 10.189, 3.635), Vector3.new(-2.175, 10.55, 2.993), Vector3.new(-2.894, 10.911, 2.103), Vector3.new(-3.286, 11.272, 1.068), Vector3.new(-3.333, 11.633, 0), Vector3.new(-3.054, 11.994, -0.992), Vector3.new(-2.499, 12.356, -1.816), Vector3.new(-1.744, 12.717, -2.4), Vector3.new(-0.879, 13.078, -2.705), Vector3.new(0, 13.439, -2.722), Vector3.new(0.803, 13.8, -2.473)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4395, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0080, function() local x = find(h, "Rib0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.0080, function() local x = find(h, "Rib2"); local P = {Vector3.new(-7, 0.8, 0), Vector3.new(-6.541, 1.161, -2.125), Vector3.new(-5.465, 1.522, -3.971), Vector3.new(-3.899, 1.883, -5.366), Vector3.new(-2.012, 2.244, -6.192), Vector3.new(0, 2.606, -6.389), Vector3.new(1.937, 2.967, -5.96), Vector3.new(3.612, 3.328, -4.971), Vector3.new(4.872, 3.689, -3.54), Vector3.new(5.611, 4.05, -1.823), Vector3.new(5.778, 4.411, 0), Vector3.new(5.379, 4.772, 1.748), Vector3.new(4.477, 5.133, 3.252), Vector3.new(3.181, 5.494, 4.378), Vector3.new(1.634, 5.856, 5.03), Vector3.new(0, 6.217, 5.167), Vector3.new(-1.559, 6.578, 4.798), Vector3.new(-2.893, 6.939, 3.982), Vector3.new(-3.883, 7.3, 2.821), Vector3.new(-4.449, 7.661, 1.446), Vector3.new(-4.556, 8.022, 0), Vector3.new(-4.216, 8.383, -1.37), Vector3.new(-3.488, 8.744, -2.534), Vector3.new(-2.462, 9.106, -3.389), Vector3.new(-1.257, 9.467, -3.868), Vector3.new(0, 9.828, -3.944), Vector3.new(1.181, 10.189, -3.635), Vector3.new(2.175, 10.55, -2.993), Vector3.new(2.894, 10.911, -2.103), Vector3.new(3.286, 11.272, -1.068), Vector3.new(3.333, 11.633, 0), Vector3.new(3.054, 11.994, 0.992), Vector3.new(2.499, 12.356, 1.816), Vector3.new(1.744, 12.717, 2.4), Vector3.new(0.879, 13.078, 2.705), Vector3.new(0, 13.439, 2.722), Vector3.new(-0.803, 13.8, 2.473)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4395, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0080, function() local x = find(h, "Rib2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.0200, function() local x = find(h, "Late0.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(31) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0350, function() local x = find(h, "Cloud.Cloud"); if not x then return end; x.Rate = 9.03 end)
  task.delay(2.0350, function() local x = find(h, "Cloud.Cloud"); if not x then return end; x.Enabled = true task.delay(1.71, function() local x = find(h, "Cloud.Cloud"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0350, function() local x = find(h, "Cloud.Mist"); if not x then return end; x.Rate = 3.01 end)
  task.delay(2.0350, function() local x = find(h, "Cloud.Mist"); if not x then return end; x.Enabled = true task.delay(1.71, function() local x = find(h, "Cloud.Mist"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0350, function() local x = find(h, "Rim.Fire"); if not x then return end; x.Rate = 52.7 end)
  task.delay(2.0350, function() local x = find(h, "Rim.Fire"); if not x then return end; x.Enabled = true task.delay(1.71, function() local x = find(h, "Rim.Fire"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0600, function() local x = find(h, "Late0Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0620, function() local x = find(h, "Shock.A.Ring2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1362, function() local x = find(h, "Dome"); TweenService:Create(x, TweenInfo.new(0.6462, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.1362, function() local x = find(h, "DomeShell"); TweenService:Create(x, TweenInfo.new(0.6462, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.1700, function() local x = find(h, "Rib1"); local P = {Vector3.new(0, 0.8, 7), Vector3.new(-2.125, 1.161, 6.541), Vector3.new(-3.971, 1.522, 5.465), Vector3.new(-5.366, 1.883, 3.899), Vector3.new(-6.192, 2.244, 2.012), Vector3.new(-6.389, 2.606, 0), Vector3.new(-5.96, 2.967, -1.937), Vector3.new(-4.971, 3.328, -3.612), Vector3.new(-3.54, 3.689, -4.872), Vector3.new(-1.823, 4.05, -5.611), Vector3.new(0, 4.411, -5.778), Vector3.new(1.748, 4.772, -5.379), Vector3.new(3.252, 5.133, -4.477), Vector3.new(4.378, 5.494, -3.181), Vector3.new(5.03, 5.856, -1.634), Vector3.new(5.167, 6.217, 0), Vector3.new(4.798, 6.578, 1.559), Vector3.new(3.982, 6.939, 2.893), Vector3.new(2.821, 7.3, 3.883), Vector3.new(1.446, 7.661, 4.449), Vector3.new(0, 8.022, 4.556), Vector3.new(-1.37, 8.383, 4.216), Vector3.new(-2.534, 8.744, 3.488), Vector3.new(-3.389, 9.106, 2.462), Vector3.new(-3.868, 9.467, 1.257), Vector3.new(-3.944, 9.828, 0), Vector3.new(-3.635, 10.189, -1.181), Vector3.new(-2.993, 10.55, -2.175), Vector3.new(-2.103, 10.911, -2.894), Vector3.new(-1.068, 11.272, -3.286), Vector3.new(0, 11.633, -3.333), Vector3.new(0.992, 11.994, -3.054), Vector3.new(1.816, 12.356, -2.499), Vector3.new(2.4, 12.717, -1.744), Vector3.new(2.705, 13.078, -0.879), Vector3.new(2.722, 13.439, 0), Vector3.new(2.473, 13.8, 0.803)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.1700, function() local x = find(h, "Rib1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.1700, function() local x = find(h, "Rib3"); local P = {Vector3.new(0, 0.8, -7), Vector3.new(2.125, 1.161, -6.541), Vector3.new(3.971, 1.522, -5.465), Vector3.new(5.366, 1.883, -3.899), Vector3.new(6.192, 2.244, -2.012), Vector3.new(6.389, 2.606, 0), Vector3.new(5.96, 2.967, 1.937), Vector3.new(4.971, 3.328, 3.612), Vector3.new(3.54, 3.689, 4.872), Vector3.new(1.823, 4.05, 5.611), Vector3.new(0, 4.411, 5.778), Vector3.new(-1.748, 4.772, 5.379), Vector3.new(-3.252, 5.133, 4.477), Vector3.new(-4.378, 5.494, 3.181), Vector3.new(-5.03, 5.856, 1.634), Vector3.new(-5.167, 6.217, 0), Vector3.new(-4.798, 6.578, -1.559), Vector3.new(-3.982, 6.939, -2.893), Vector3.new(-2.821, 7.3, -3.883), Vector3.new(-1.446, 7.661, -4.449), Vector3.new(0, 8.022, -4.556), Vector3.new(1.37, 8.383, -4.216), Vector3.new(2.534, 8.744, -3.488), Vector3.new(3.389, 9.106, -2.462), Vector3.new(3.868, 9.467, -1.257), Vector3.new(3.944, 9.828, 0), Vector3.new(3.635, 10.189, 1.181), Vector3.new(2.993, 10.55, 2.175), Vector3.new(2.103, 10.911, 2.894), Vector3.new(1.068, 11.272, 3.286), Vector3.new(0, 11.633, 3.333), Vector3.new(-0.992, 11.994, 3.054), Vector3.new(-1.816, 12.356, 2.499), Vector3.new(-2.4, 12.717, 1.744), Vector3.new(-2.705, 13.078, 0.879), Vector3.new(-2.722, 13.439, 0), Vector3.new(-2.473, 13.8, -0.803)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.1700, function() local x = find(h, "Rib3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.2500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(2.2500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2575, function() local x = find(h, "Floor_outer"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(2.2575, function() local x = find(h, "Floor_outer"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(19, 0.05, 19)}):Play() end)
  task.delay(2.2575, function() local x = find(h, "Floor_outer"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 4.1125); local ang = math.rad(13.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 4.1125 then c:Disconnect() end end) end)
  task.delay(2.3450, function() local x = find(h, "Floor_band"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(2.3450, function() local x = find(h, "Floor_band"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(17.67, 0.05, 17.67)}):Play() end)
  task.delay(2.3450, function() local x = find(h, "Floor_band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 4.025); local ang = math.rad(-19.2 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 4.025 then c:Disconnect() end end) end)
  task.delay(2.3450, function() local x = find(h, "Twinkle.Up"); if not x then return end; x.Rate = 27.1 end)
  task.delay(2.3450, function() local x = find(h, "Twinkle.Up"); if not x then return end; x.Enabled = true task.delay(3.325, function() local x = find(h, "Twinkle.Up"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.4325, function() local x = find(h, "Floor_inner"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(2.4325, function() local x = find(h, "Floor_inner"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(16.34, 0.05, 16.34)}):Play() end)
  task.delay(2.4325, function() local x = find(h, "Floor_inner"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 3.9375); local ang = math.rad(13.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 3.9375 then c:Disconnect() end end) end)
  task.delay(2.4325, function() local x = find(h, "F0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4325, function() local x = find(h, "F0"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.5, 0.5, 0.5)}):Play() end)
  task.delay(2.4325, function() local x = find(h, "F0.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(2.4325, function() local x = find(h, "F0.A.Tw"); if not x then return end; x.Enabled = true task.delay(3.4125, function() local x = find(h, "F0.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5112, function() local x = find(h, "F1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5112, function() local x = find(h, "F1"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.5, 0.5, 0.5)}):Play() end)
  task.delay(2.5112, function() local x = find(h, "F1.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(2.5112, function() local x = find(h, "F1.A.Tw"); if not x then return end; x.Enabled = true task.delay(3.3337, function() local x = find(h, "F1.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5200, function() local x = find(h, "Floor_core"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(2.5200, function() local x = find(h, "Floor_core"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(15.01, 0.05, 15.01)}):Play() end)
  task.delay(2.5200, function() local x = find(h, "Floor_core"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 3.85); local ang = math.rad(-19.2 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 3.85 then c:Disconnect() end end) end)
  task.delay(2.5900, function() local x = find(h, "F2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5900, function() local x = find(h, "F2"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.5, 0.5, 0.5)}):Play() end)
  task.delay(2.5900, function() local x = find(h, "F2.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(2.5900, function() local x = find(h, "F2.A.Tw"); if not x then return end; x.Enabled = true task.delay(3.255, function() local x = find(h, "F2.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.6338, function() local x = find(h, "FL0"); if not x then return end; x.Enabled = true end)
  task.delay(2.6338, function() local x = find(h, "FL0"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.3}):Play() end)
  task.delay(2.6338, function() local x = find(h, "FL0"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.3}):Play() end)
  task.delay(2.6688, function() local x = find(h, "F3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.6688, function() local x = find(h, "F3"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.5, 0.5, 0.5)}):Play() end)
  task.delay(2.6688, function() local x = find(h, "F3.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(2.6688, function() local x = find(h, "F3.A.Tw"); if not x then return end; x.Enabled = true task.delay(3.1762, function() local x = find(h, "F3.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.7125, function() local x = find(h, "FL1"); if not x then return end; x.Enabled = true end)
  task.delay(2.7125, function() local x = find(h, "FL1"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.3}):Play() end)
  task.delay(2.7125, function() local x = find(h, "FL1"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.3}):Play() end)
  task.delay(2.7475, function() local x = find(h, "F4"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.7475, function() local x = find(h, "F4"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.5, 0.5, 0.5)}):Play() end)
  task.delay(2.7475, function() local x = find(h, "F4.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(2.7475, function() local x = find(h, "F4.A.Tw"); if not x then return end; x.Enabled = true task.delay(3.0975, function() local x = find(h, "F4.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.7912, function() local x = find(h, "FL2"); if not x then return end; x.Enabled = true end)
  task.delay(2.7912, function() local x = find(h, "FL2"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.3}):Play() end)
  task.delay(2.7912, function() local x = find(h, "FL2"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.3}):Play() end)
  task.delay(2.8262, function() local x = find(h, "F5"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.8262, function() local x = find(h, "F5"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.5, 0.5, 0.5)}):Play() end)
  task.delay(2.8262, function() local x = find(h, "F5.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(2.8262, function() local x = find(h, "F5.A.Tw"); if not x then return end; x.Enabled = true task.delay(3.0187, function() local x = find(h, "F5.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.8700, function() local x = find(h, "FL3"); if not x then return end; x.Enabled = true end)
  task.delay(2.8700, function() local x = find(h, "FL3"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.3}):Play() end)
  task.delay(2.8700, function() local x = find(h, "FL3"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.3}):Play() end)
  task.delay(2.9050, function() local x = find(h, "F6"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.9050, function() local x = find(h, "F6"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.5, 0.5, 0.5)}):Play() end)
  task.delay(2.9050, function() local x = find(h, "F6.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(2.9050, function() local x = find(h, "F6.A.Tw"); if not x then return end; x.Enabled = true task.delay(2.94, function() local x = find(h, "F6.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.9487, function() local x = find(h, "FL4"); if not x then return end; x.Enabled = true end)
  task.delay(2.9487, function() local x = find(h, "FL4"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.3}):Play() end)
  task.delay(2.9487, function() local x = find(h, "FL4"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.3}):Play() end)
  task.delay(2.9575, function() local x = find(h, "Halo0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.9575, function() local x = find(h, "Halo0"); x.Size = Vector3.new(0.24, 0.1008, 0.072); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.4, 1.008, 0.72)}):Play() end)
  task.delay(2.9575, function() local x = find(h, "Halo0"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 11.4, -1.2, 0, -1, 0, 1, 0, 0, 0, 0, 1) or CFrame.new(0, 11.4, -1.2, 0, -1, 0, 1, 0, 0, 0, 0, 1)}):Play() end)
  task.delay(2.9575, function() local x = find(h, "Halo0Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(2.9575, function() local x = find(h, "Halo0Glow"); x.Size = Vector3.new(0.2496, 0.1048, 0.0749); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.496, 1.0483, 0.7488)}):Play() end)
  task.delay(2.9575, function() local x = find(h, "Halo0Glow"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 11.4, -1.2, 0, -1, 0, 1, 0, 0, 0, 0, 1) or CFrame.new(0, 11.4, -1.2, 0, -1, 0, 1, 0, 0, 0, 0, 1)}):Play() end)
  task.delay(2.9838, function() local x = find(h, "F7"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.9838, function() local x = find(h, "F7"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.5, 0.5, 0.5)}):Play() end)
  task.delay(2.9838, function() local x = find(h, "F7.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(2.9838, function() local x = find(h, "F7.A.Tw"); if not x then return end; x.Enabled = true task.delay(2.8612, function() local x = find(h, "F7.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(3.0275, function() local x = find(h, "FL5"); if not x then return end; x.Enabled = true end)
  task.delay(3.0275, function() local x = find(h, "FL5"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.3}):Play() end)
  task.delay(3.0275, function() local x = find(h, "FL5"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.3}):Play() end)
  task.delay(3.0450, function() local x = find(h, "Halo1"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.0450, function() local x = find(h, "Halo1"); x.Size = Vector3.new(0.24, 0.1008, 0.072); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.4, 1.008, 0.72)}):Play() end)
  task.delay(3.0450, function() local x = find(h, "Halo1"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.6, 10.9713, -1.2, -0.5, -0.866, 0, 0.866, -0.5, 0, 0, 0, 1) or CFrame.new(-1.6, 10.9713, -1.2, -0.5, -0.866, 0, 0.866, -0.5, 0, 0, 0, 1)}):Play() end)
  task.delay(3.0450, function() local x = find(h, "Halo1Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(3.0450, function() local x = find(h, "Halo1Glow"); x.Size = Vector3.new(0.2496, 0.1048, 0.0749); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.496, 1.0483, 0.7488)}):Play() end)
  task.delay(3.0450, function() local x = find(h, "Halo1Glow"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.6, 10.9713, -1.2, -0.5, -0.866, 0, 0.866, -0.5, 0, 0, 0, 1) or CFrame.new(-1.6, 10.9713, -1.2, -0.5, -0.866, 0, 0.866, -0.5, 0, 0, 0, 1)}):Play() end)
  task.delay(3.0625, function() local x = find(h, "F8"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.0625, function() local x = find(h, "F8"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.5, 0.5, 0.5)}):Play() end)
  task.delay(3.0625, function() local x = find(h, "F8.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(3.0625, function() local x = find(h, "F8.A.Tw"); if not x then return end; x.Enabled = true task.delay(2.7825, function() local x = find(h, "F8.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(3.1063, function() local x = find(h, "FL6"); if not x then return end; x.Enabled = true end)
  task.delay(3.1063, function() local x = find(h, "FL6"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.3}):Play() end)
  task.delay(3.1063, function() local x = find(h, "FL6"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.3}):Play() end)
  task.delay(3.1325, function() local x = find(h, "PillarOut"); TweenService:Create(x, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(3.1325, function() local x = find(h, "PillarOut"); TweenService:Create(x, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(3.1325, function() local x = find(h, "PillarMid"); TweenService:Create(x, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(3.1325, function() local x = find(h, "PillarMid"); TweenService:Create(x, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(3.1325, function() local x = find(h, "PillarCore"); TweenService:Create(x, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(3.1325, function() local x = find(h, "PillarCore"); TweenService:Create(x, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(3.1325, function() local x = find(h, "Halo2"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.1325, function() local x = find(h, "Halo2"); x.Size = Vector3.new(0.24, 0.1008, 0.072); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.4, 1.008, 0.72)}):Play() end)
  task.delay(3.1325, function() local x = find(h, "Halo2"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.7713, 9.8, -1.2, -0.866, -0.5, 0, 0.5, -0.866, 0, 0, 0, 1) or CFrame.new(-2.7713, 9.8, -1.2, -0.866, -0.5, 0, 0.5, -0.866, 0, 0, 0, 1)}):Play() end)
  task.delay(3.1325, function() local x = find(h, "Halo2Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(3.1325, function() local x = find(h, "Halo2Glow"); x.Size = Vector3.new(0.2496, 0.1048, 0.0749); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.496, 1.0483, 0.7488)}):Play() end)
  task.delay(3.1325, function() local x = find(h, "Halo2Glow"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.7713, 9.8, -1.2, -0.866, -0.5, 0, 0.5, -0.866, 0, 0, 0, 1) or CFrame.new(-2.7713, 9.8, -1.2, -0.866, -0.5, 0, 0.5, -0.866, 0, 0, 0, 1)}):Play() end)
  task.delay(3.1412, function() local x = find(h, "F9"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.1412, function() local x = find(h, "F9"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.5, 0.5, 0.5)}):Play() end)
  task.delay(3.1412, function() local x = find(h, "F9.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(3.1412, function() local x = find(h, "F9.A.Tw"); if not x then return end; x.Enabled = true task.delay(2.7037, function() local x = find(h, "F9.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(3.1850, function() local x = find(h, "FL7"); if not x then return end; x.Enabled = true end)
  task.delay(3.1850, function() local x = find(h, "FL7"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.3}):Play() end)
  task.delay(3.1850, function() local x = find(h, "FL7"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.3}):Play() end)
  task.delay(3.2200, function() local x = find(h, "F10"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.2200, function() local x = find(h, "F10"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.5, 0.5, 0.5)}):Play() end)
  task.delay(3.2200, function() local x = find(h, "F10.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(3.2200, function() local x = find(h, "F10.A.Tw"); if not x then return end; x.Enabled = true task.delay(2.625, function() local x = find(h, "F10.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(3.2200, function() local x = find(h, "Halo3"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.2200, function() local x = find(h, "Halo3"); x.Size = Vector3.new(0.24, 0.1008, 0.072); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.4, 1.008, 0.72)}):Play() end)
  task.delay(3.2200, function() local x = find(h, "Halo3"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.2, 8.2, -1.2, -1, 0, 0, 0, -1, 0, 0, 0, 1) or CFrame.new(-3.2, 8.2, -1.2, -1, 0, 0, 0, -1, 0, 0, 0, 1)}):Play() end)
  task.delay(3.2200, function() local x = find(h, "Halo3Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(3.2200, function() local x = find(h, "Halo3Glow"); x.Size = Vector3.new(0.2496, 0.1048, 0.0749); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.496, 1.0483, 0.7488)}):Play() end)
  task.delay(3.2200, function() local x = find(h, "Halo3Glow"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.2, 8.2, -1.2, -1, 0, 0, 0, -1, 0, 0, 0, 1) or CFrame.new(-3.2, 8.2, -1.2, -1, 0, 0, 0, -1, 0, 0, 0, 1)}):Play() end)
  task.delay(3.2637, function() local x = find(h, "FL8"); if not x then return end; x.Enabled = true end)
  task.delay(3.2637, function() local x = find(h, "FL8"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.3}):Play() end)
  task.delay(3.2637, function() local x = find(h, "FL8"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.3}):Play() end)
  task.delay(3.2988, function() local x = find(h, "F11"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.2988, function() local x = find(h, "F11"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.5, 0.5, 0.5)}):Play() end)
  task.delay(3.2988, function() local x = find(h, "F11.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(3.2988, function() local x = find(h, "F11.A.Tw"); if not x then return end; x.Enabled = true task.delay(2.5462, function() local x = find(h, "F11.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(3.3075, function() local x = find(h, "Halo0.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3075, function() local x = find(h, "Halo4"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.3075, function() local x = find(h, "Halo4"); x.Size = Vector3.new(0.24, 0.1008, 0.072); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.4, 1.008, 0.72)}):Play() end)
  task.delay(3.3075, function() local x = find(h, "Halo4"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.7713, 6.6, -1.2, -0.866, 0.5, 0, -0.5, -0.866, 0, 0, 0, 1) or CFrame.new(-2.7713, 6.6, -1.2, -0.866, 0.5, 0, -0.5, -0.866, 0, 0, 0, 1)}):Play() end)
  task.delay(3.3075, function() local x = find(h, "Halo4Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(3.3075, function() local x = find(h, "Halo4Glow"); x.Size = Vector3.new(0.2496, 0.1048, 0.0749); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.496, 1.0483, 0.7488)}):Play() end)
  task.delay(3.3075, function() local x = find(h, "Halo4Glow"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.7713, 6.6, -1.2, -0.866, 0.5, 0, -0.5, -0.866, 0, 0, 0, 1) or CFrame.new(-2.7713, 6.6, -1.2, -0.866, 0.5, 0, -0.5, -0.866, 0, 0, 0, 1)}):Play() end)
  task.delay(3.3425, function() local x = find(h, "FL9"); if not x then return end; x.Enabled = true end)
  task.delay(3.3425, function() local x = find(h, "FL9"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.3}):Play() end)
  task.delay(3.3425, function() local x = find(h, "FL9"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.3}):Play() end)
  task.delay(3.3950, function() local x = find(h, "Halo1.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3950, function() local x = find(h, "Halo5"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.3950, function() local x = find(h, "Halo5"); x.Size = Vector3.new(0.24, 0.1008, 0.072); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.4, 1.008, 0.72)}):Play() end)
  task.delay(3.3950, function() local x = find(h, "Halo5"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.6, 5.4287, -1.2, -0.5, 0.866, 0, -0.866, -0.5, 0, 0, 0, 1) or CFrame.new(-1.6, 5.4287, -1.2, -0.5, 0.866, 0, -0.866, -0.5, 0, 0, 0, 1)}):Play() end)
  task.delay(3.3950, function() local x = find(h, "Halo5Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(3.3950, function() local x = find(h, "Halo5Glow"); x.Size = Vector3.new(0.2496, 0.1048, 0.0749); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.496, 1.0483, 0.7488)}):Play() end)
  task.delay(3.3950, function() local x = find(h, "Halo5Glow"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.6, 5.4287, -1.2, -0.5, 0.866, 0, -0.866, -0.5, 0, 0, 0, 1) or CFrame.new(-1.6, 5.4287, -1.2, -0.5, 0.866, 0, -0.866, -0.5, 0, 0, 0, 1)}):Play() end)
  task.delay(3.4213, function() local x = find(h, "FL10"); if not x then return end; x.Enabled = true end)
  task.delay(3.4213, function() local x = find(h, "FL10"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.3}):Play() end)
  task.delay(3.4213, function() local x = find(h, "FL10"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.3}):Play() end)
  task.delay(3.4475, function() local x = find(h, "Rib0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.4475, function() local x = find(h, "Rib2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.4825, function() local x = find(h, "Halo2.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4825, function() local x = find(h, "Halo6"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.4825, function() local x = find(h, "Halo6"); x.Size = Vector3.new(0.24, 0.1008, 0.072); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.4, 1.008, 0.72)}):Play() end)
  task.delay(3.4825, function() local x = find(h, "Halo6"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 5, -1.2, 0, 1, 0, -1, 0, 0, 0, 0, 1) or CFrame.new(0, 5, -1.2, 0, 1, 0, -1, 0, 0, 0, 0, 1)}):Play() end)
  task.delay(3.4825, function() local x = find(h, "Halo6Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(3.4825, function() local x = find(h, "Halo6Glow"); x.Size = Vector3.new(0.2496, 0.1048, 0.0749); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.496, 1.0483, 0.7488)}):Play() end)
  task.delay(3.4825, function() local x = find(h, "Halo6Glow"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 5, -1.2, 0, 1, 0, -1, 0, 0, 0, 0, 1) or CFrame.new(0, 5, -1.2, 0, 1, 0, -1, 0, 0, 0, 0, 1)}):Play() end)
  task.delay(3.5000, function() local x = find(h, "FL11"); if not x then return end; x.Enabled = true end)
  task.delay(3.5000, function() local x = find(h, "FL11"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.3}):Play() end)
  task.delay(3.5000, function() local x = find(h, "FL11"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.3}):Play() end)
  task.delay(3.5700, function() local x = find(h, "Halo3.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.5700, function() local x = find(h, "Halo7"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.5700, function() local x = find(h, "Halo7"); x.Size = Vector3.new(0.24, 0.1008, 0.072); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.4, 1.008, 0.72)}):Play() end)
  task.delay(3.5700, function() local x = find(h, "Halo7"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.6, 5.4287, -1.2, 0.5, 0.866, 0, -0.866, 0.5, 0, 0, 0, 1) or CFrame.new(1.6, 5.4287, -1.2, 0.5, 0.866, 0, -0.866, 0.5, 0, 0, 0, 1)}):Play() end)
  task.delay(3.5700, function() local x = find(h, "Halo7Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(3.5700, function() local x = find(h, "Halo7Glow"); x.Size = Vector3.new(0.2496, 0.1048, 0.0749); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.496, 1.0483, 0.7488)}):Play() end)
  task.delay(3.5700, function() local x = find(h, "Halo7Glow"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.6, 5.4287, -1.2, 0.5, 0.866, 0, -0.866, 0.5, 0, 0, 0, 1) or CFrame.new(1.6, 5.4287, -1.2, 0.5, 0.866, 0, -0.866, 0.5, 0, 0, 0, 1)}):Play() end)
  task.delay(3.6575, function() local x = find(h, "Rib1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.6575, function() local x = find(h, "Rib3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.6575, function() local x = find(h, "Halo4.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6575, function() local x = find(h, "Halo8"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.6575, function() local x = find(h, "Halo8"); x.Size = Vector3.new(0.24, 0.1008, 0.072); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.4, 1.008, 0.72)}):Play() end)
  task.delay(3.6575, function() local x = find(h, "Halo8"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.7713, 6.6, -1.2, 0.866, 0.5, 0, -0.5, 0.866, 0, 0, 0, 1) or CFrame.new(2.7713, 6.6, -1.2, 0.866, 0.5, 0, -0.5, 0.866, 0, 0, 0, 1)}):Play() end)
  task.delay(3.6575, function() local x = find(h, "Halo8Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(3.6575, function() local x = find(h, "Halo8Glow"); x.Size = Vector3.new(0.2496, 0.1048, 0.0749); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.496, 1.0483, 0.7488)}):Play() end)
  task.delay(3.6575, function() local x = find(h, "Halo8Glow"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.7713, 6.6, -1.2, 0.866, 0.5, 0, -0.5, 0.866, 0, 0, 0, 1) or CFrame.new(2.7713, 6.6, -1.2, 0.866, 0.5, 0, -0.5, 0.866, 0, 0, 0, 1)}):Play() end)
  task.delay(3.7450, function() local x = find(h, "Halo5.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7450, function() local x = find(h, "Halo9"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.7450, function() local x = find(h, "Halo9"); x.Size = Vector3.new(0.24, 0.1008, 0.072); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.4, 1.008, 0.72)}):Play() end)
  task.delay(3.7450, function() local x = find(h, "Halo9"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.2, 8.2, -1.2, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(3.2, 8.2, -1.2, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(3.7450, function() local x = find(h, "Halo9Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(3.7450, function() local x = find(h, "Halo9Glow"); x.Size = Vector3.new(0.2496, 0.1048, 0.0749); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.496, 1.0483, 0.7488)}):Play() end)
  task.delay(3.7450, function() local x = find(h, "Halo9Glow"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.2, 8.2, -1.2, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(3.2, 8.2, -1.2, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(3.8325, function() local x = find(h, "Halo6.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.8325, function() local x = find(h, "Halo10"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.8325, function() local x = find(h, "Halo10"); x.Size = Vector3.new(0.24, 0.1008, 0.072); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.4, 1.008, 0.72)}):Play() end)
  task.delay(3.8325, function() local x = find(h, "Halo10"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.7713, 9.8, -1.2, 0.866, -0.5, 0, 0.5, 0.866, 0, 0, 0, 1) or CFrame.new(2.7713, 9.8, -1.2, 0.866, -0.5, 0, 0.5, 0.866, 0, 0, 0, 1)}):Play() end)
  task.delay(3.8325, function() local x = find(h, "Halo10Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(3.8325, function() local x = find(h, "Halo10Glow"); x.Size = Vector3.new(0.2496, 0.1048, 0.0749); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.496, 1.0483, 0.7488)}):Play() end)
  task.delay(3.8325, function() local x = find(h, "Halo10Glow"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.7713, 9.8, -1.2, 0.866, -0.5, 0, 0.5, 0.866, 0, 0, 0, 1) or CFrame.new(2.7713, 9.8, -1.2, 0.866, -0.5, 0, 0.5, 0.866, 0, 0, 0, 1)}):Play() end)
  task.delay(3.8675, function() local x = find(h, "PillarOut"); if not x then return end; x.Enabled = false end)
  task.delay(3.8675, function() local x = find(h, "PillarMid"); if not x then return end; x.Enabled = false end)
  task.delay(3.8675, function() local x = find(h, "PillarCore"); if not x then return end; x.Enabled = false end)
  task.delay(3.9200, function() local x = find(h, "Halo7.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.9200, function() local x = find(h, "Halo11"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.9200, function() local x = find(h, "Halo11"); x.Size = Vector3.new(0.24, 0.1008, 0.072); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.4, 1.008, 0.72)}):Play() end)
  task.delay(3.9200, function() local x = find(h, "Halo11"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.6, 10.9713, -1.2, 0.5, -0.866, 0, 0.866, 0.5, 0, 0, 0, 1) or CFrame.new(1.6, 10.9713, -1.2, 0.5, -0.866, 0, 0.866, 0.5, 0, 0, 0, 1)}):Play() end)
  task.delay(3.9200, function() local x = find(h, "Halo11Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(3.9200, function() local x = find(h, "Halo11Glow"); x.Size = Vector3.new(0.2496, 0.1048, 0.0749); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.496, 1.0483, 0.7488)}):Play() end)
  task.delay(3.9200, function() local x = find(h, "Halo11Glow"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.6, 10.9713, -1.2, 0.5, -0.866, 0, 0.866, 0.5, 0, 0, 0, 1) or CFrame.new(1.6, 10.9713, -1.2, 0.5, -0.866, 0, 0.866, 0.5, 0, 0, 0, 1)}):Play() end)
  task.delay(4.0075, function() local x = find(h, "Halo8.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.0950, function() local x = find(h, "Halo9.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.1825, function() local x = find(h, "Halo10.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.2700, function() local x = find(h, "Halo11.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.3050, function() local x = find(h, "HaloGlow.A.Glow"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.3050, function() local x = find(h, "HaloRing.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.7950, function() local x = find(h, "Land.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.9175, function() local x = find(h, "Land.A.Ring2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.5825, function() local x = find(h, "FL0"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL0"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL1"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL1"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL2"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL2"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL3"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL3"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL4"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL4"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL5"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL5"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL6"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL6"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL7"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL7"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL8"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL8"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL9"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL9"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL10"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL10"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL11"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(5.5825, function() local x = find(h, "FL11"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo0"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.12, 0.0504, 0.036)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo1"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.12, 0.0504, 0.036)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo2"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.12, 0.0504, 0.036)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo3"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.12, 0.0504, 0.036)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo4"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.12, 0.0504, 0.036)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo5"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.12, 0.0504, 0.036)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo6"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.12, 0.0504, 0.036)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo7"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.12, 0.0504, 0.036)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo8"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.12, 0.0504, 0.036)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo9"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.12, 0.0504, 0.036)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo10"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.12, 0.0504, 0.036)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo11"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.12, 0.0504, 0.036)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo0Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1248, 0.0524, 0.0374)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo1Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1248, 0.0524, 0.0374)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo2Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1248, 0.0524, 0.0374)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo3Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1248, 0.0524, 0.0374)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo4Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1248, 0.0524, 0.0374)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo5Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1248, 0.0524, 0.0374)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo6Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1248, 0.0524, 0.0374)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo7Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1248, 0.0524, 0.0374)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo8Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1248, 0.0524, 0.0374)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo9Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1248, 0.0524, 0.0374)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo10Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1248, 0.0524, 0.0374)}):Play() end)
  task.delay(5.7050, function() local x = find(h, "Halo11Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1248, 0.0524, 0.0374)}):Play() end)
  task.delay(5.8450, function() local x = find(h, "Floor_outer"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.8450, function() local x = find(h, "Floor_outer"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(23.75, 0.05, 23.75)}):Play() end)
  task.delay(5.8450, function() local x = find(h, "Floor_band"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.8450, function() local x = find(h, "Floor_band"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(22.0875, 0.05, 22.0875)}):Play() end)
  task.delay(5.8450, function() local x = find(h, "Floor_inner"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.8450, function() local x = find(h, "Floor_inner"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(20.425, 0.05, 20.425)}):Play() end)
  task.delay(5.8450, function() local x = find(h, "Floor_core"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.8450, function() local x = find(h, "Floor_core"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(18.7625, 0.05, 18.7625)}):Play() end)
  task.delay(5.8450, function() local x = find(h, "F0"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8450, function() local x = find(h, "F1"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8450, function() local x = find(h, "F2"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8450, function() local x = find(h, "F3"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8450, function() local x = find(h, "F4"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8450, function() local x = find(h, "F5"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8450, function() local x = find(h, "F6"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8450, function() local x = find(h, "F7"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8450, function() local x = find(h, "F8"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8450, function() local x = find(h, "F9"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8450, function() local x = find(h, "F10"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8450, function() local x = find(h, "F11"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8450, function() local x = find(h, "FL0"); if not x then return end; x.Enabled = false end)
  task.delay(5.8450, function() local x = find(h, "FL1"); if not x then return end; x.Enabled = false end)
  task.delay(5.8450, function() local x = find(h, "FL2"); if not x then return end; x.Enabled = false end)
  task.delay(5.8450, function() local x = find(h, "FL3"); if not x then return end; x.Enabled = false end)
  task.delay(5.8450, function() local x = find(h, "FL4"); if not x then return end; x.Enabled = false end)
  task.delay(5.8450, function() local x = find(h, "FL5"); if not x then return end; x.Enabled = false end)
  task.delay(5.8450, function() local x = find(h, "FL6"); if not x then return end; x.Enabled = false end)
  task.delay(5.8450, function() local x = find(h, "FL7"); if not x then return end; x.Enabled = false end)
  task.delay(5.8450, function() local x = find(h, "FL8"); if not x then return end; x.Enabled = false end)
  task.delay(5.8450, function() local x = find(h, "FL9"); if not x then return end; x.Enabled = false end)
  task.delay(5.8450, function() local x = find(h, "FL10"); if not x then return end; x.Enabled = false end)
  task.delay(5.8450, function() local x = find(h, "FL11"); if not x then return end; x.Enabled = false end)
  task.delay(6.0200, function() local x = find(h, "Halo0"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo1"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo2"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo3"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo4"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo5"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo6"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo7"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo8"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo9"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo10"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo11"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo1Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo3Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo4Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo5Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo6Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo7Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo8Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo9Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo10Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0200, function() local x = find(h, "Halo11Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.89 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M