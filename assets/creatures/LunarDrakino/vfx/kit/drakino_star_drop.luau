-- StarDrop: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "StarDrop", DURATION = 6.1}
M.NEEDS = {textures = {"sim:beam_energy__vt", "sim:beam_paint__vt", "sim:crack_glow", "sim:crack_glow__em", "sim:fire_cel_4x4", "sim:flame_tongue", "sim:glow_falloff", "sim:glow_falloff__em", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:ring_cel_4x4", "sim:ring_paint_4x4", "sim:sigil_band", "sim:sigil_band__em", "sim:sigil_core", "sim:sigil_core__em", "sim:sigil_inner", "sim:sigil_inner__em", "sim:sigil_outer", "sim:sigil_outer__em", "sim:smoke_wisp_4x4", "sim:spark_needle", "sim:stone_cel", "sim:stone_cel__em"}, meshes = {"sim:crater_rim", "sim:dome", "sim:plane", "sim:rock_0", "sim:rock_1", "sim:rock_2", "sim:rock_3", "sim:rock_4", "sim:star5"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[StarDrop] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[StarDrop] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[StarDrop] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[StarDrop] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[StarDrop] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  I[1] = meshPart(assets, "sim:plane"); I[1].Name = "Warn_outer"
  I[1]:SetAttribute("SimPath", "Warn_outer")
  soft(I[1], "CFrame", CFrame.new(0, 0.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[1], "Color", Color3.new(1, 1, 1))
  soft(I[1], "Material", Enum.Material.SmoothPlastic)
  soft(I[1], "Transparency", 0.02)
  pcall(function() I[1].DoubleSided = true end)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("SurfaceAppearance"); I[2].Name = "Look"
  I[2]:SetAttribute("SimPath", "Warn_outer.Look")
  soft(I[2], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[2], "Color", Color3.new(0.28, 0.52, 1))
  I[2].ColorMap = tex(assets, "sim:sigil_outer")
  emissiveMask(I[2], tex(assets, "sim:sigil_outer__em"))
  soft(I[2], "EmissiveStrength", 2.2)
  soft(I[2], "EmissiveTint", Color3.new(0.28, 0.52, 1))
  I[2].Parent = I[1]
  I[3] = meshPart(assets, "sim:plane"); I[3].Name = "Warn_band"
  I[3]:SetAttribute("SimPath", "Warn_band")
  soft(I[3], "CFrame", CFrame.new(0, 0.235, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[3], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[3], "Color", Color3.new(1, 1, 1))
  soft(I[3], "Material", Enum.Material.SmoothPlastic)
  soft(I[3], "Transparency", 1)
  pcall(function() I[3].DoubleSided = true end)
  I[3].Anchored = true; I[3].CanCollide = false; I[3].CanQuery = false; I[3].CanTouch = false; I[3].CastShadow = false
  I[3].Parent = folder
  I[4] = Instance.new("SurfaceAppearance"); I[4].Name = "Look"
  I[4]:SetAttribute("SimPath", "Warn_band.Look")
  soft(I[4], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[4], "Color", Color3.new(0.28, 0.52, 1))
  I[4].ColorMap = tex(assets, "sim:sigil_band")
  emissiveMask(I[4], tex(assets, "sim:sigil_band__em"))
  soft(I[4], "EmissiveStrength", 2.2)
  soft(I[4], "EmissiveTint", Color3.new(0.28, 0.52, 1))
  I[4].Parent = I[3]
  I[5] = meshPart(assets, "sim:plane"); I[5].Name = "Warn_inner"
  I[5]:SetAttribute("SimPath", "Warn_inner")
  soft(I[5], "CFrame", CFrame.new(0, 0.27, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[5], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[5], "Color", Color3.new(1, 1, 1))
  soft(I[5], "Material", Enum.Material.SmoothPlastic)
  soft(I[5], "Transparency", 1)
  pcall(function() I[5].DoubleSided = true end)
  I[5].Anchored = true; I[5].CanCollide = false; I[5].CanQuery = false; I[5].CanTouch = false; I[5].CastShadow = false
  I[5].Parent = folder
  I[6] = Instance.new("SurfaceAppearance"); I[6].Name = "Look"
  I[6]:SetAttribute("SimPath", "Warn_inner.Look")
  soft(I[6], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[6], "Color", Color3.new(0.28, 0.52, 1))
  I[6].ColorMap = tex(assets, "sim:sigil_inner")
  emissiveMask(I[6], tex(assets, "sim:sigil_inner__em"))
  soft(I[6], "EmissiveStrength", 2.2)
  soft(I[6], "EmissiveTint", Color3.new(0.28, 0.52, 1))
  I[6].Parent = I[5]
  I[7] = meshPart(assets, "sim:plane"); I[7].Name = "Warn_core"
  I[7]:SetAttribute("SimPath", "Warn_core")
  soft(I[7], "CFrame", CFrame.new(0, 0.305, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[7], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[7], "Color", Color3.new(1, 1, 1))
  soft(I[7], "Material", Enum.Material.SmoothPlastic)
  soft(I[7], "Transparency", 1)
  pcall(function() I[7].DoubleSided = true end)
  I[7].Anchored = true; I[7].CanCollide = false; I[7].CanQuery = false; I[7].CanTouch = false; I[7].CastShadow = false
  I[7].Parent = folder
  I[8] = Instance.new("SurfaceAppearance"); I[8].Name = "Look"
  I[8]:SetAttribute("SimPath", "Warn_core.Look")
  soft(I[8], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[8], "Color", Color3.new(0.28, 0.52, 1))
  I[8].ColorMap = tex(assets, "sim:sigil_core")
  emissiveMask(I[8], tex(assets, "sim:sigil_core__em"))
  soft(I[8], "EmissiveStrength", 2.2)
  soft(I[8], "EmissiveTint", Color3.new(0.28, 0.52, 1))
  I[8].Parent = I[7]
  I[9] = Instance.new("Part"); I[9].Name = "Pull"
  I[9]:SetAttribute("SimPath", "Pull")
  soft(I[9], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[9], "Size", Vector3.new(11, 0.4, 11))
  soft(I[9], "Transparency", 1)
  I[9].Anchored = true; I[9].CanCollide = false; I[9].CanQuery = false; I[9].CanTouch = false; I[9].CastShadow = false
  I[9].Parent = folder
  I[10] = Instance.new("ParticleEmitter"); I[10].Name = "Motes"
  I[10]:SetAttribute("SimPath", "Pull.Motes")
  soft(I[10], "Brightness", 6)
  soft(I[10], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[10], "Enabled", true)
  soft(I[10], "Lifetime", NumberRange.new(0.525, 0.9))
  soft(I[10], "LightEmission", 1)
  soft(I[10], "LightInfluence", 0)
  soft(I[10], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[10], "Rate", 0)
  soft(I[10], "Rotation", NumberRange.new(90, 90))
  soft(I[10], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[10], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[10], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.3, 0.275, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[10], "Speed", NumberRange.new(5.1645, 10.329))
  I[10].Texture = tex(assets, "sim:spark_needle")
  I[10].Rate = 0
  I[10].Parent = I[9]
  I[11] = meshPart(assets, "sim:star5"); I[11].Name = "Star"
  I[11]:SetAttribute("SimPath", "Star")
  soft(I[11], "CFrame", CFrame.new(-11, 17, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[11], "Size", Vector3.new(6.5, 6.2, 2.4))
  soft(I[11], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[11], "Material", Enum.Material.SmoothPlastic)
  soft(I[11], "Transparency", 1)
  pcall(function() I[11].DoubleSided = true end)
  I[11].Anchored = true; I[11].CanCollide = false; I[11].CanQuery = false; I[11].CanTouch = false; I[11].CastShadow = false
  I[11].Parent = folder
  I[12] = Instance.new("Attachment"); I[12].Name = "A"
  I[12]:SetAttribute("SimPath", "Star.A")
  soft(I[12], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[12].Parent = I[11]
  I[13] = Instance.new("ParticleEmitter"); I[13].Name = "Halo"
  I[13]:SetAttribute("SimPath", "Star.A.Halo")
  soft(I[13], "Brightness", 1.4)
  soft(I[13], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[13], "Enabled", true)
  soft(I[13], "Lifetime", NumberRange.new(0.24, 0.24))
  soft(I[13], "LightEmission", 1)
  soft(I[13], "LightInfluence", 0)
  soft(I[13], "LockedToPart", true)
  soft(I[13], "Rate", 0)
  soft(I[13], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.5, 0), NumberSequenceKeypoint.new(1, 3.5, 0)}))
  soft(I[13], "Speed", NumberRange.new(0, 0))
  I[13].Texture = tex(assets, "sim:glow_soft")
  soft(I[13], "ZOffset", -3)
  I[13].Rate = 0
  I[13].Parent = I[12]
  I[14] = Instance.new("ParticleEmitter"); I[14].Name = "Flare"
  I[14]:SetAttribute("SimPath", "Star.A.Flare")
  soft(I[14], "Brightness", 2)
  soft(I[14], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[14], "Enabled", true)
  soft(I[14], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[14], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[14], "FlipbookStartRandom", true)
  soft(I[14], "Lifetime", NumberRange.new(0.1, 0.1))
  soft(I[14], "LightEmission", 1)
  soft(I[14], "LightInfluence", 0)
  soft(I[14], "LockedToPart", true)
  soft(I[14], "Rate", 0)
  soft(I[14], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.25, 0), NumberSequenceKeypoint.new(1, 4, 0)}))
  soft(I[14], "Speed", NumberRange.new(0, 0))
  I[14].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[14], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0), NumberSequenceKeypoint.new(1, 0.9, 0)}))
  soft(I[14], "ZOffset", 1)
  I[14].Rate = 0
  I[14].Parent = I[12]
  I[15] = Instance.new("ParticleEmitter"); I[15].Name = "Flame"
  I[15]:SetAttribute("SimPath", "Star.A.Flame")
  soft(I[15], "Brightness", 7)
  soft(I[15], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.12, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[15], "Enabled", true)
  soft(I[15], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[15], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[15], "FlipbookBlendFrames", false)
  soft(I[15], "Lifetime", NumberRange.new(0.525, 0.825))
  soft(I[15], "LightInfluence", 0)
  soft(I[15], "Rate", 0)
  soft(I[15], "Rotation", NumberRange.new(0, 360))
  soft(I[15], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.3, 0.8), NumberSequenceKeypoint.new(0.4, 1.5, 0.6), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[15], "Speed", NumberRange.new(1.4756, 5.1645))
  I[15].Texture = tex(assets, "sim:fire_cel_4x4")
  I[15].Rate = 0
  I[15].Parent = I[12]
  I[16] = Instance.new("ParticleEmitter"); I[16].Name = "Spill"
  I[16]:SetAttribute("SimPath", "Star.A.Spill")
  soft(I[16], "Brightness", 6)
  soft(I[16], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[16], "Enabled", true)
  soft(I[16], "Lifetime", NumberRange.new(0.3, 0.675))
  soft(I[16], "LightEmission", 1)
  soft(I[16], "LightInfluence", 0)
  soft(I[16], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[16], "Rate", 0)
  soft(I[16], "Rotation", NumberRange.new(90, 90))
  soft(I[16], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[16], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[16], "Speed", NumberRange.new(4.4267, 11.8046))
  I[16].Texture = tex(assets, "sim:spark_needle")
  I[16].Rate = 0
  I[16].Parent = I[12]
  I[17] = Instance.new("Attachment"); I[17].Name = "T0"
  I[17]:SetAttribute("SimPath", "Star.T0")
  soft(I[17], "CFrame", CFrame.new(0, 5.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[17].Parent = I[11]
  I[18] = Instance.new("Attachment"); I[18].Name = "T1"
  I[18]:SetAttribute("SimPath", "Star.T1")
  soft(I[18], "CFrame", CFrame.new(0, -5.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[18].Parent = I[11]
  I[19] = Instance.new("Trail"); I[19].Name = "Trail"
  I[19]:SetAttribute("SimPath", "Star.Trail")
  soft(I[19], "Brightness", 5)
  soft(I[19], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[19], "Enabled", true)
  soft(I[19], "FaceCamera", true)
  soft(I[19], "Lifetime", 0.797)
  soft(I[19], "LightEmission", 0.3)
  soft(I[19], "LightInfluence", 0)
  soft(I[19], "MinLength", 0.05)
  I[19].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[19], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[19], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[19].Parent = I[11]
  I[20] = meshPart(assets, "sim:star5"); I[20].Name = "StarGlow"
  I[20]:SetAttribute("SimPath", "StarGlow")
  soft(I[20], "CFrame", CFrame.new(-11, 17, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[20], "Size", Vector3.new(6.76, 6.448, 2.496))
  soft(I[20], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[20], "Material", Enum.Material.Neon)
  soft(I[20], "Transparency", 1)
  pcall(function() I[20].DoubleSided = true end)
  I[20].Anchored = true; I[20].CanCollide = false; I[20].CanQuery = false; I[20].CanTouch = false; I[20].CastShadow = false
  I[20].Parent = folder
  I[21] = Instance.new("Part"); I[21].Name = "Hit"
  I[21]:SetAttribute("SimPath", "Hit")
  soft(I[21], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[21], "Size", Vector3.new(2, 2, 2))
  soft(I[21], "Transparency", 1)
  soft(I[21], "Shape", Enum.PartType.Ball)
  I[21].Anchored = true; I[21].CanCollide = false; I[21].CanQuery = false; I[21].CanTouch = false; I[21].CastShadow = false
  I[21].Parent = folder
  I[22] = Instance.new("Attachment"); I[22].Name = "A"
  I[22]:SetAttribute("SimPath", "Hit.A")
  soft(I[22], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[22].Parent = I[21]
  I[23] = Instance.new("ParticleEmitter"); I[23].Name = "Flash"
  I[23]:SetAttribute("SimPath", "Hit.A.Flash")
  soft(I[23], "Brightness", 6)
  soft(I[23], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[23], "Enabled", true)
  soft(I[23], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[23], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[23], "FlipbookStartRandom", true)
  soft(I[23], "Lifetime", NumberRange.new(0.09, 0.09))
  soft(I[23], "LightEmission", 1)
  soft(I[23], "LightInfluence", 0)
  soft(I[23], "Rate", 0)
  soft(I[23], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 8, 0), NumberSequenceKeypoint.new(1, 11, 0)}))
  soft(I[23], "Speed", NumberRange.new(0, 0))
  I[23].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[23], "ZOffset", 4)
  I[23].Rate = 0
  I[23].Parent = I[22]
  I[24] = Instance.new("ParticleEmitter"); I[24].Name = "Burst"
  I[24]:SetAttribute("SimPath", "Hit.A.Burst")
  soft(I[24], "Brightness", 12)
  soft(I[24], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.5, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[24], "Enabled", true)
  soft(I[24], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[24], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[24], "FlipbookBlendFrames", false)
  soft(I[24], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[24], "LightInfluence", 0)
  soft(I[24], "Rate", 0)
  soft(I[24], "Rotation", NumberRange.new(0, 360))
  soft(I[24], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.5, 0), NumberSequenceKeypoint.new(1, 9, 0)}))
  soft(I[24], "Speed", NumberRange.new(0, 0))
  I[24].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[24], "ZOffset", 3)
  I[24].Rate = 0
  I[24].Parent = I[22]
  I[25] = Instance.new("ParticleEmitter"); I[25].Name = "Shadow"
  I[25]:SetAttribute("SimPath", "Hit.A.Shadow")
  soft(I[25], "Brightness", 3)
  soft(I[25], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.05, 0.03, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.03, 0.14))}))
  soft(I[25], "Enabled", true)
  soft(I[25], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[25], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[25], "FlipbookBlendFrames", false)
  soft(I[25], "Lifetime", NumberRange.new(0.75, 0.75))
  soft(I[25], "LightInfluence", 0)
  soft(I[25], "Rate", 0)
  soft(I[25], "Rotation", NumberRange.new(0, 360))
  soft(I[25], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 5.5, 0), NumberSequenceKeypoint.new(1, 11, 0)}))
  soft(I[25], "Speed", NumberRange.new(0, 0))
  I[25].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[25], "ZOffset", 1)
  I[25].Rate = 0
  I[25].Parent = I[22]
  I[26] = Instance.new("ParticleEmitter"); I[26].Name = "Flames"
  I[26]:SetAttribute("SimPath", "Hit.Flames")
  soft(I[26], "Brightness", 10)
  soft(I[26], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.35, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[26], "Drag", 2.951)
  soft(I[26], "Enabled", true)
  soft(I[26], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[26], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[26], "FlipbookBlendFrames", false)
  soft(I[26], "Lifetime", NumberRange.new(0.525, 0.975))
  soft(I[26], "LightInfluence", 0)
  soft(I[26], "Rate", 0)
  soft(I[26], "Rotation", NumberRange.new(0, 360))
  soft(I[26], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[26], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.1, 0), NumberSequenceKeypoint.new(0.3, 2.1, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  soft(I[26], "Speed", NumberRange.new(10.329, 19.1825))
  I[26].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[26], "ZOffset", 2)
  I[26].Rate = 0
  I[26].Parent = I[21]
  I[27] = Instance.new("ParticleEmitter"); I[27].Name = "Stars"
  I[27]:SetAttribute("SimPath", "Hit.Stars")
  soft(I[27], "Acceleration", Vector3.new(0, -8.363, 0))
  soft(I[27], "Brightness", 5)
  soft(I[27], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[27], "Drag", 2.213)
  soft(I[27], "Enabled", true)
  soft(I[27], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[27], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[27], "FlipbookStartRandom", true)
  soft(I[27], "Lifetime", NumberRange.new(0.9, 1.65))
  soft(I[27], "LightEmission", 1)
  soft(I[27], "LightInfluence", 0)
  soft(I[27], "Rate", 0)
  soft(I[27], "RotSpeed", NumberRange.new(-166.6667, 166.6667))
  soft(I[27], "Rotation", NumberRange.new(0, 360))
  soft(I[27], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[27], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.1, 0.3), NumberSequenceKeypoint.new(0.7, 0.6, 0.15), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[27], "Speed", NumberRange.new(14.7558, 29.5115))
  I[27].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[27], "ZOffset", 2)
  I[27].Rate = 0
  I[27].Parent = I[21]
  I[28] = Instance.new("ParticleEmitter"); I[28].Name = "Streaks"
  I[28]:SetAttribute("SimPath", "Hit.Streaks")
  soft(I[28], "Brightness", 6)
  soft(I[28], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[28], "Drag", 2.951)
  soft(I[28], "Enabled", true)
  soft(I[28], "Lifetime", NumberRange.new(0.375, 0.825))
  soft(I[28], "LightEmission", 1)
  soft(I[28], "LightInfluence", 0)
  soft(I[28], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[28], "Rate", 0)
  soft(I[28], "Rotation", NumberRange.new(90, 90))
  soft(I[28], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[28], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0.3), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[28], "Speed", NumberRange.new(33.2005, 59.023))
  soft(I[28], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.6, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[28].Texture = tex(assets, "sim:spark_needle")
  I[28].Rate = 0
  I[28].Parent = I[21]
  I[29] = Instance.new("Part"); I[29].Name = "Floor"
  I[29]:SetAttribute("SimPath", "Floor")
  soft(I[29], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[29], "Size", Vector3.new(1, 0.1, 1))
  soft(I[29], "Transparency", 1)
  I[29].Anchored = true; I[29].CanCollide = false; I[29].CanQuery = false; I[29].CanTouch = false; I[29].CastShadow = false
  I[29].Parent = folder
  I[30] = Instance.new("Attachment"); I[30].Name = "A"
  I[30]:SetAttribute("SimPath", "Floor.A")
  soft(I[30], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[30].Parent = I[29]
  I[31] = Instance.new("ParticleEmitter"); I[31].Name = "Ring"
  I[31]:SetAttribute("SimPath", "Floor.A.Ring")
  soft(I[31], "Brightness", 8)
  soft(I[31], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[31], "Enabled", true)
  soft(I[31], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[31], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[31], "FlipbookBlendFrames", false)
  soft(I[31], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[31], "LightEmission", 0.5)
  soft(I[31], "LightInfluence", 0)
  soft(I[31], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[31], "Rate", 0)
  soft(I[31], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4, 0), NumberSequenceKeypoint.new(1, 17, 0)}))
  soft(I[31], "Speed", NumberRange.new(0.0074, 0.0074))
  I[31].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[31], "ZOffset", 0.3)
  I[31].Rate = 0
  I[31].Parent = I[30]
  I[32] = Instance.new("ParticleEmitter"); I[32].Name = "Ring2"
  I[32]:SetAttribute("SimPath", "Floor.A.Ring2")
  soft(I[32], "Brightness", 8)
  soft(I[32], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[32], "Enabled", true)
  soft(I[32], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[32], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[32], "FlipbookBlendFrames", false)
  soft(I[32], "Lifetime", NumberRange.new(0.9, 0.9))
  soft(I[32], "LightEmission", 0.2)
  soft(I[32], "LightInfluence", 0)
  soft(I[32], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[32], "Rate", 0)
  soft(I[32], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(1, 12, 0)}))
  soft(I[32], "Speed", NumberRange.new(0.0074, 0.0074))
  I[32].Texture = tex(assets, "sim:ring_cel_4x4")
  soft(I[32], "ZOffset", 0.2)
  I[32].Rate = 0
  I[32].Parent = I[30]
  I[33] = Instance.new("Part"); I[33].Name = "Dust"
  I[33]:SetAttribute("SimPath", "Dust")
  soft(I[33], "CFrame", CFrame.new(0, 0.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[33], "Size", Vector3.new(5, 0.6, 5))
  soft(I[33], "Transparency", 1)
  I[33].Anchored = true; I[33].CanCollide = false; I[33].CanQuery = false; I[33].CanTouch = false; I[33].CastShadow = false
  I[33].Parent = folder
  I[34] = Instance.new("ParticleEmitter"); I[34].Name = "Puffs"
  I[34]:SetAttribute("SimPath", "Dust.Puffs")
  soft(I[34], "Brightness", 4)
  soft(I[34], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.62, 0.58, 0.85)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.27, 0.5))}))
  soft(I[34], "Drag", 1.623)
  soft(I[34], "Enabled", true)
  soft(I[34], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[34], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[34], "FlipbookBlendFrames", false)
  soft(I[34], "Lifetime", NumberRange.new(1.35, 2.25))
  soft(I[34], "LightInfluence", 0.2)
  soft(I[34], "Rate", 0)
  soft(I[34], "Rotation", NumberRange.new(0, 360))
  soft(I[34], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[34], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[34], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0.2), NumberSequenceKeypoint.new(1, 1.7, 0.35)}))
  soft(I[34], "Speed", NumberRange.new(14.7558, 25.0848))
  I[34].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[34], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.55, 0), NumberSequenceKeypoint.new(0.6, 0.75, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[34].Rate = 0
  I[34].Parent = I[33]
  I[35] = Instance.new("Part"); I[35].Name = "Fire"
  I[35]:SetAttribute("SimPath", "Fire")
  soft(I[35], "CFrame", CFrame.new(0, 1.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[35], "Size", Vector3.new(6, 0.4, 6))
  soft(I[35], "Transparency", 1)
  I[35].Anchored = true; I[35].CanCollide = false; I[35].CanQuery = false; I[35].CanTouch = false; I[35].CastShadow = false
  I[35].Parent = folder
  I[36] = Instance.new("ParticleEmitter"); I[36].Name = "Up"
  I[36]:SetAttribute("SimPath", "Fire.Up")
  soft(I[36], "Brightness", 8)
  soft(I[36], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.25, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[36], "Enabled", true)
  soft(I[36], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[36], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[36], "FlipbookBlendFrames", false)
  soft(I[36], "Lifetime", NumberRange.new(0.675, 1.2))
  soft(I[36], "LightInfluence", 0)
  soft(I[36], "Rate", 0)
  soft(I[36], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[36], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0), NumberSequenceKeypoint.new(0.3, 0.9, 0), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[36], "Speed", NumberRange.new(2.2134, 5.1645))
  I[36].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[36], "ZOffset", 1)
  I[36].Rate = 0
  I[36].Parent = I[35]
  I[37] = Instance.new("Part"); I[37].Name = "P0"
  I[37]:SetAttribute("SimPath", "P0")
  soft(I[37], "CFrame", CFrame.new(0, 0.3, 0, 0, -1, 0, 1, 0, 0, 0, 0, 1))
  soft(I[37], "Size", Vector3.new(1, 1, 1))
  soft(I[37], "Transparency", 1)
  I[37].Anchored = true; I[37].CanCollide = false; I[37].CanQuery = false; I[37].CanTouch = false; I[37].CastShadow = false
  I[37].Parent = folder
  I[38] = Instance.new("Attachment"); I[38].Name = "A"
  I[38]:SetAttribute("SimPath", "P0.A")
  soft(I[38], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[38].Parent = I[37]
  I[39] = Instance.new("Part"); I[39].Name = "P1"
  I[39]:SetAttribute("SimPath", "P1")
  soft(I[39], "CFrame", CFrame.new(0, 26, 0, 0, -1, 0, 1, 0, 0, 0, 0, 1))
  soft(I[39], "Size", Vector3.new(1, 1, 1))
  soft(I[39], "Transparency", 1)
  I[39].Anchored = true; I[39].CanCollide = false; I[39].CanQuery = false; I[39].CanTouch = false; I[39].CastShadow = false
  I[39].Parent = folder
  I[40] = Instance.new("Attachment"); I[40].Name = "A"
  I[40]:SetAttribute("SimPath", "P1.A")
  soft(I[40], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[40].Parent = I[39]
  I[41] = Instance.new("Beam"); I[41].Name = "Pillar"
  I[41]:SetAttribute("SimPath", "Pillar")
  soft(I[41], "Brightness", 6)
  soft(I[41], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[41], "Enabled", false)
  soft(I[41], "FaceCamera", true)
  soft(I[41], "LightEmission", 0.4)
  soft(I[41], "LightInfluence", 0)
  soft(I[41], "Segments", 24)
  I[41].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[41], "TextureLength", 9)
  soft(I[41], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[41], "TextureSpeed", 4)
  soft(I[41], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[41], "Width0", 4.2)
  soft(I[41], "Width1", 1.05)
  I[41].Parent = folder
  I[42] = Instance.new("Beam"); I[42].Name = "PillarCore"
  I[42]:SetAttribute("SimPath", "PillarCore")
  soft(I[42], "Brightness", 5)
  soft(I[42], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[42], "Enabled", false)
  soft(I[42], "FaceCamera", true)
  soft(I[42], "LightEmission", 1)
  soft(I[42], "LightInfluence", 0)
  soft(I[42], "Segments", 24)
  I[42].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[42], "TextureLength", 9)
  soft(I[42], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[42], "TextureSpeed", 4)
  soft(I[42], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[42], "Width0", 1.32)
  soft(I[42], "Width1", 0.33)
  I[42].Parent = folder
  I[43] = meshPart(assets, "sim:crater_rim"); I[43].Name = "Crater"
  I[43]:SetAttribute("SimPath", "Crater")
  soft(I[43], "CFrame", CFrame.new(0.0616, 0, 0.0394, -0.8387, 0, -0.5446, 0, 1, 0, 0.5446, 0, -0.8387))
  soft(I[43], "Size", Vector3.new(8.9666, 0.05, 9.3151))
  soft(I[43], "Color", Color3.new(1, 1, 1))
  soft(I[43], "Material", Enum.Material.SmoothPlastic)
  soft(I[43], "Transparency", 1)
  pcall(function() I[43].DoubleSided = true end)
  I[43].Anchored = true; I[43].CanCollide = false; I[43].CanQuery = false; I[43].CanTouch = false; I[43].CastShadow = false
  I[43].Parent = folder
  I[44] = Instance.new("SurfaceAppearance"); I[44].Name = "Look"
  I[44]:SetAttribute("SimPath", "Crater.Look")
  soft(I[44], "Color", Color3.new(0.48, 0.44, 0.72))
  I[44].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[44], tex(assets, "sim:stone_cel__em"))
  soft(I[44], "EmissiveStrength", 0.3)
  soft(I[44], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[44].Parent = I[43]
  I[45] = meshPart(assets, "sim:rock_2"); I[45].Name = "Chunk0"
  I[45]:SetAttribute("SimPath", "Chunk0")
  soft(I[45], "CFrame", CFrame.new(-0.419, 1.9906, -0.5131, -0.6646, 0, 0.7472, -0.167, -0.9747, -0.1486, 0.7283, -0.2235, 0.6477))
  soft(I[45], "Size", Vector3.new(1.6672, 2.1417, 2.356))
  soft(I[45], "Color", Color3.new(1, 1, 1))
  soft(I[45], "Material", Enum.Material.SmoothPlastic)
  soft(I[45], "Transparency", 1)
  pcall(function() I[45].DoubleSided = true end)
  I[45].Anchored = true; I[45].CanCollide = false; I[45].CanQuery = false; I[45].CanTouch = false; I[45].CastShadow = false
  I[45].Parent = folder
  I[46] = Instance.new("SurfaceAppearance"); I[46].Name = "Look"
  I[46]:SetAttribute("SimPath", "Chunk0.Look")
  soft(I[46], "Color", Color3.new(0.415, 0.4298, 0.6187))
  I[46].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[46], tex(assets, "sim:stone_cel__em"))
  soft(I[46], "EmissiveStrength", 0.25)
  soft(I[46], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[46].Parent = I[45]
  I[47] = Instance.new("ParticleEmitter"); I[47].Name = "Tail"
  I[47]:SetAttribute("SimPath", "Chunk0.Tail")
  soft(I[47], "Brightness", 10)
  soft(I[47], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.3, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[47], "Enabled", true)
  soft(I[47], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[47], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[47], "FlipbookBlendFrames", false)
  soft(I[47], "Lifetime", NumberRange.new(0.33, 0.51))
  soft(I[47], "LightEmission", 0.4)
  soft(I[47], "LightInfluence", 0)
  soft(I[47], "Rate", 0)
  soft(I[47], "Rotation", NumberRange.new(0, 360))
  soft(I[47], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[47], "Speed", NumberRange.new(0, 0))
  I[47].Texture = tex(assets, "sim:fire_cel_4x4")
  I[47].Rate = 0
  I[47].Parent = I[45]
  I[48] = meshPart(assets, "sim:rock_3"); I[48].Name = "Chunk1"
  I[48]:SetAttribute("SimPath", "Chunk1")
  soft(I[48], "CFrame", CFrame.new(0.0925, 1.838, 0.5715, 0.63, 0, -0.7766, -0.2241, 0.9575, -0.1818, 0.7436, 0.2885, 0.6032))
  soft(I[48], "Size", Vector3.new(4.2924, 1.4577, 3.9151))
  soft(I[48], "Color", Color3.new(1, 1, 1))
  soft(I[48], "Material", Enum.Material.SmoothPlastic)
  soft(I[48], "Transparency", 1)
  pcall(function() I[48].DoubleSided = true end)
  I[48].Anchored = true; I[48].CanCollide = false; I[48].CanQuery = false; I[48].CanTouch = false; I[48].CastShadow = false
  I[48].Parent = folder
  I[49] = Instance.new("SurfaceAppearance"); I[49].Name = "Look"
  I[49]:SetAttribute("SimPath", "Chunk1.Look")
  soft(I[49], "Color", Color3.new(0.4428, 0.3899, 0.6332))
  I[49].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[49], tex(assets, "sim:stone_cel__em"))
  soft(I[49], "EmissiveStrength", 0.25)
  soft(I[49], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[49].Parent = I[48]
  I[50] = meshPart(assets, "sim:rock_4"); I[50].Name = "Chunk2"
  I[50]:SetAttribute("SimPath", "Chunk2")
  soft(I[50], "CFrame", CFrame.new(-0.3528, 2.0082, -0.0869, -0.8589, 0, -0.5121, -0.471, -0.3922, 0.7901, -0.2008, 0.9199, 0.3369))
  soft(I[50], "Size", Vector3.new(1.4436, 1.2459, 1.1886))
  soft(I[50], "Color", Color3.new(1, 1, 1))
  soft(I[50], "Material", Enum.Material.SmoothPlastic)
  soft(I[50], "Transparency", 1)
  pcall(function() I[50].DoubleSided = true end)
  I[50].Anchored = true; I[50].CanCollide = false; I[50].CanQuery = false; I[50].CanTouch = false; I[50].CastShadow = false
  I[50].Parent = folder
  I[51] = Instance.new("SurfaceAppearance"); I[51].Name = "Look"
  I[51]:SetAttribute("SimPath", "Chunk2.Look")
  soft(I[51], "Color", Color3.new(0.4624, 0.407, 0.755))
  I[51].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[51], tex(assets, "sim:stone_cel__em"))
  soft(I[51], "EmissiveStrength", 0.25)
  soft(I[51], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[51].Parent = I[50]
  I[52] = Instance.new("ParticleEmitter"); I[52].Name = "Tail"
  I[52]:SetAttribute("SimPath", "Chunk2.Tail")
  soft(I[52], "Brightness", 10)
  soft(I[52], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.3, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[52], "Enabled", true)
  soft(I[52], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[52], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[52], "FlipbookBlendFrames", false)
  soft(I[52], "Lifetime", NumberRange.new(0.33, 0.51))
  soft(I[52], "LightEmission", 0.4)
  soft(I[52], "LightInfluence", 0)
  soft(I[52], "Rate", 0)
  soft(I[52], "Rotation", NumberRange.new(0, 360))
  soft(I[52], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[52], "Speed", NumberRange.new(0, 0))
  I[52].Texture = tex(assets, "sim:fire_cel_4x4")
  I[52].Rate = 0
  I[52].Parent = I[50]
  I[53] = meshPart(assets, "sim:rock_0"); I[53].Name = "Chunk3"
  I[53]:SetAttribute("SimPath", "Chunk3")
  soft(I[53], "CFrame", CFrame.new(-0.0983, 2.0543, -0.4176, 0.9698, 0, 0.2439, 0.0169, -0.9976, -0.0672, 0.2433, 0.0693, -0.9675))
  soft(I[53], "Size", Vector3.new(1.835, 1.4515, 1.7211))
  soft(I[53], "Color", Color3.new(1, 1, 1))
  soft(I[53], "Material", Enum.Material.SmoothPlastic)
  soft(I[53], "Transparency", 1)
  pcall(function() I[53].DoubleSided = true end)
  I[53].Anchored = true; I[53].CanCollide = false; I[53].CanQuery = false; I[53].CanTouch = false; I[53].CastShadow = false
  I[53].Parent = folder
  I[54] = Instance.new("SurfaceAppearance"); I[54].Name = "Look"
  I[54]:SetAttribute("SimPath", "Chunk3.Look")
  soft(I[54], "Color", Color3.new(0.4882, 0.4581, 0.7151))
  I[54].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[54], tex(assets, "sim:stone_cel__em"))
  soft(I[54], "EmissiveStrength", 0.25)
  soft(I[54], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[54].Parent = I[53]
  I[55] = meshPart(assets, "sim:rock_1"); I[55].Name = "Chunk4"
  I[55]:SetAttribute("SimPath", "Chunk4")
  soft(I[55], "CFrame", CFrame.new(0.197, 1.6364, 0.2418, 0.9991, 0, -0.0434, 0.0346, -0.6023, 0.7975, -0.0261, -0.7983, -0.6017))
  soft(I[55], "Size", Vector3.new(2.8447, 1.3786, 1.7425))
  soft(I[55], "Color", Color3.new(1, 1, 1))
  soft(I[55], "Material", Enum.Material.SmoothPlastic)
  soft(I[55], "Transparency", 1)
  pcall(function() I[55].DoubleSided = true end)
  I[55].Anchored = true; I[55].CanCollide = false; I[55].CanQuery = false; I[55].CanTouch = false; I[55].CastShadow = false
  I[55].Parent = folder
  I[56] = Instance.new("SurfaceAppearance"); I[56].Name = "Look"
  I[56]:SetAttribute("SimPath", "Chunk4.Look")
  soft(I[56], "Color", Color3.new(0.5066, 0.4053, 0.6814))
  I[56].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[56], tex(assets, "sim:stone_cel__em"))
  soft(I[56], "EmissiveStrength", 0.25)
  soft(I[56], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[56].Parent = I[55]
  I[57] = Instance.new("ParticleEmitter"); I[57].Name = "Tail"
  I[57]:SetAttribute("SimPath", "Chunk4.Tail")
  soft(I[57], "Brightness", 10)
  soft(I[57], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.3, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[57], "Enabled", true)
  soft(I[57], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[57], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[57], "FlipbookBlendFrames", false)
  soft(I[57], "Lifetime", NumberRange.new(0.33, 0.51))
  soft(I[57], "LightEmission", 0.4)
  soft(I[57], "LightInfluence", 0)
  soft(I[57], "Rate", 0)
  soft(I[57], "Rotation", NumberRange.new(0, 360))
  soft(I[57], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[57], "Speed", NumberRange.new(0, 0))
  I[57].Texture = tex(assets, "sim:fire_cel_4x4")
  I[57].Rate = 0
  I[57].Parent = I[55]
  I[58] = meshPart(assets, "sim:rock_2"); I[58].Name = "Chunk5"
  I[58]:SetAttribute("SimPath", "Chunk5")
  soft(I[58], "CFrame", CFrame.new(-0.1309, 2.1229, -0.5033, -0.9521, 0, -0.3057, -0.0959, -0.9495, 0.2988, -0.2902, 0.3139, 0.904))
  soft(I[58], "Size", Vector3.new(1.5634, 2.0083, 2.2093))
  soft(I[58], "Color", Color3.new(1, 1, 1))
  soft(I[58], "Material", Enum.Material.SmoothPlastic)
  soft(I[58], "Transparency", 1)
  pcall(function() I[58].DoubleSided = true end)
  I[58].Anchored = true; I[58].CanCollide = false; I[58].CanQuery = false; I[58].CanTouch = false; I[58].CastShadow = false
  I[58].Parent = folder
  I[59] = Instance.new("SurfaceAppearance"); I[59].Name = "Look"
  I[59]:SetAttribute("SimPath", "Chunk5.Look")
  soft(I[59], "Color", Color3.new(0.514, 0.4641, 0.7675))
  I[59].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[59], tex(assets, "sim:stone_cel__em"))
  soft(I[59], "EmissiveStrength", 0.25)
  soft(I[59], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[59].Parent = I[58]
  I[60] = meshPart(assets, "sim:rock_3"); I[60].Name = "Chunk6"
  I[60]:SetAttribute("SimPath", "Chunk6")
  soft(I[60], "CFrame", CFrame.new(-0.018, 1.9535, -0.2847, -0.8731, 0, 0.4875, 0.0125, 0.9997, 0.0225, -0.4874, 0.0257, -0.8728))
  soft(I[60], "Size", Vector3.new(2.6329, 0.8941, 2.4014))
  soft(I[60], "Color", Color3.new(1, 1, 1))
  soft(I[60], "Material", Enum.Material.SmoothPlastic)
  soft(I[60], "Transparency", 1)
  pcall(function() I[60].DoubleSided = true end)
  I[60].Anchored = true; I[60].CanCollide = false; I[60].CanQuery = false; I[60].CanTouch = false; I[60].CastShadow = false
  I[60].Parent = folder
  I[61] = Instance.new("SurfaceAppearance"); I[61].Name = "Look"
  I[61]:SetAttribute("SimPath", "Chunk6.Look")
  soft(I[61], "Color", Color3.new(0.4523, 0.4363, 0.7836))
  I[61].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[61], tex(assets, "sim:stone_cel__em"))
  soft(I[61], "EmissiveStrength", 0.25)
  soft(I[61], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[61].Parent = I[60]
  I[62] = Instance.new("ParticleEmitter"); I[62].Name = "Tail"
  I[62]:SetAttribute("SimPath", "Chunk6.Tail")
  soft(I[62], "Brightness", 10)
  soft(I[62], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.3, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[62], "Enabled", true)
  soft(I[62], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[62], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[62], "FlipbookBlendFrames", false)
  soft(I[62], "Lifetime", NumberRange.new(0.33, 0.51))
  soft(I[62], "LightEmission", 0.4)
  soft(I[62], "LightInfluence", 0)
  soft(I[62], "Rate", 0)
  soft(I[62], "Rotation", NumberRange.new(0, 360))
  soft(I[62], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[62], "Speed", NumberRange.new(0, 0))
  I[62].Texture = tex(assets, "sim:fire_cel_4x4")
  I[62].Rate = 0
  I[62].Parent = I[60]
  I[63] = meshPart(assets, "sim:rock_4"); I[63].Name = "Chunk7"
  I[63]:SetAttribute("SimPath", "Chunk7")
  soft(I[63], "CFrame", CFrame.new(-0.1291, 1.8394, -0.4758, 0.9245, 0, 0.3812, -0.2848, -0.6647, 0.6907, 0.2534, -0.7472, -0.6145))
  soft(I[63], "Size", Vector3.new(2.5543, 2.2043, 2.103))
  soft(I[63], "Color", Color3.new(1, 1, 1))
  soft(I[63], "Material", Enum.Material.SmoothPlastic)
  soft(I[63], "Transparency", 1)
  pcall(function() I[63].DoubleSided = true end)
  I[63].Anchored = true; I[63].CanCollide = false; I[63].CanQuery = false; I[63].CanTouch = false; I[63].CastShadow = false
  I[63].Parent = folder
  I[64] = Instance.new("SurfaceAppearance"); I[64].Name = "Look"
  I[64]:SetAttribute("SimPath", "Chunk7.Look")
  soft(I[64], "Color", Color3.new(0.4161, 0.397, 0.6412))
  I[64].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[64], tex(assets, "sim:stone_cel__em"))
  soft(I[64], "EmissiveStrength", 0.25)
  soft(I[64], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[64].Parent = I[63]
  I[65] = meshPart(assets, "sim:rock_0"); I[65].Name = "Chunk8"
  I[65]:SetAttribute("SimPath", "Chunk8")
  soft(I[65], "CFrame", CFrame.new(-0.4217, 1.7514, -0.1831, 0.7166, 0, 0.6975, 0.5256, -0.6574, -0.54, 0.4585, 0.7536, -0.4711))
  soft(I[65], "Size", Vector3.new(2.729, 2.1586, 2.5597))
  soft(I[65], "Color", Color3.new(1, 1, 1))
  soft(I[65], "Material", Enum.Material.SmoothPlastic)
  soft(I[65], "Transparency", 1)
  pcall(function() I[65].DoubleSided = true end)
  I[65].Anchored = true; I[65].CanCollide = false; I[65].CanQuery = false; I[65].CanTouch = false; I[65].CastShadow = false
  I[65].Parent = folder
  I[66] = Instance.new("SurfaceAppearance"); I[66].Name = "Look"
  I[66]:SetAttribute("SimPath", "Chunk8.Look")
  soft(I[66], "Color", Color3.new(0.5099, 0.4832, 0.6959))
  I[66].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[66], tex(assets, "sim:stone_cel__em"))
  soft(I[66], "EmissiveStrength", 0.25)
  soft(I[66], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[66].Parent = I[65]
  I[67] = Instance.new("ParticleEmitter"); I[67].Name = "Tail"
  I[67]:SetAttribute("SimPath", "Chunk8.Tail")
  soft(I[67], "Brightness", 10)
  soft(I[67], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.3, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[67], "Enabled", true)
  soft(I[67], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[67], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[67], "FlipbookBlendFrames", false)
  soft(I[67], "Lifetime", NumberRange.new(0.33, 0.51))
  soft(I[67], "LightEmission", 0.4)
  soft(I[67], "LightInfluence", 0)
  soft(I[67], "Rate", 0)
  soft(I[67], "Rotation", NumberRange.new(0, 360))
  soft(I[67], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[67], "Speed", NumberRange.new(0, 0))
  I[67].Texture = tex(assets, "sim:fire_cel_4x4")
  I[67].Rate = 0
  I[67].Parent = I[65]
  I[68] = meshPart(assets, "sim:rock_1"); I[68].Name = "Chunk9"
  I[68]:SetAttribute("SimPath", "Chunk9")
  soft(I[68], "CFrame", CFrame.new(0.0339, 1.688, 0.0518, -0.9844, 0, -0.1757, -0.0297, 0.9856, 0.1665, 0.1732, 0.1691, -0.9703))
  soft(I[68], "Size", Vector3.new(3.8319, 1.8571, 2.3472))
  soft(I[68], "Color", Color3.new(1, 1, 1))
  soft(I[68], "Material", Enum.Material.SmoothPlastic)
  soft(I[68], "Transparency", 1)
  pcall(function() I[68].DoubleSided = true end)
  I[68].Anchored = true; I[68].CanCollide = false; I[68].CanQuery = false; I[68].CanTouch = false; I[68].CastShadow = false
  I[68].Parent = folder
  I[69] = Instance.new("SurfaceAppearance"); I[69].Name = "Look"
  I[69]:SetAttribute("SimPath", "Chunk9.Look")
  soft(I[69], "Color", Color3.new(0.5254, 0.469, 0.7373))
  I[69].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[69], tex(assets, "sim:stone_cel__em"))
  soft(I[69], "EmissiveStrength", 0.25)
  soft(I[69], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[69].Parent = I[68]
  I[70] = meshPart(assets, "sim:rock_2"); I[70].Name = "Chunk10"
  I[70]:SetAttribute("SimPath", "Chunk10")
  soft(I[70], "CFrame", CFrame.new(0.5819, 2.1116, 0.3673, -0.0636, 0, -0.998, 0.9074, 0.4163, -0.0578, 0.4154, -0.9092, -0.0265))
  soft(I[70], "Size", Vector3.new(2.3316, 2.9951, 3.2948))
  soft(I[70], "Color", Color3.new(1, 1, 1))
  soft(I[70], "Material", Enum.Material.SmoothPlastic)
  soft(I[70], "Transparency", 1)
  pcall(function() I[70].DoubleSided = true end)
  I[70].Anchored = true; I[70].CanCollide = false; I[70].CanQuery = false; I[70].CanTouch = false; I[70].CastShadow = false
  I[70].Parent = folder
  I[71] = Instance.new("SurfaceAppearance"); I[71].Name = "Look"
  I[71]:SetAttribute("SimPath", "Chunk10.Look")
  soft(I[71], "Color", Color3.new(0.4352, 0.4309, 0.676))
  I[71].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[71], tex(assets, "sim:stone_cel__em"))
  soft(I[71], "EmissiveStrength", 0.25)
  soft(I[71], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[71].Parent = I[70]
  I[72] = Instance.new("ParticleEmitter"); I[72].Name = "Tail"
  I[72]:SetAttribute("SimPath", "Chunk10.Tail")
  soft(I[72], "Brightness", 10)
  soft(I[72], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.3, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[72], "Enabled", true)
  soft(I[72], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[72], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[72], "FlipbookBlendFrames", false)
  soft(I[72], "Lifetime", NumberRange.new(0.33, 0.51))
  soft(I[72], "LightEmission", 0.4)
  soft(I[72], "LightInfluence", 0)
  soft(I[72], "Rate", 0)
  soft(I[72], "Rotation", NumberRange.new(0, 360))
  soft(I[72], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[72], "Speed", NumberRange.new(0, 0))
  I[72].Texture = tex(assets, "sim:fire_cel_4x4")
  I[72].Rate = 0
  I[72].Parent = I[70]
  I[73] = meshPart(assets, "sim:rock_3"); I[73].Name = "Chunk11"
  I[73]:SetAttribute("SimPath", "Chunk11")
  soft(I[73], "CFrame", CFrame.new(0.546, 1.8188, -0.3354, 0.3286, 0, 0.9445, 0.9345, 0.145, -0.3252, -0.1369, 0.9894, 0.0476))
  soft(I[73], "Size", Vector3.new(4.3861, 1.4895, 4.0006))
  soft(I[73], "Color", Color3.new(1, 1, 1))
  soft(I[73], "Material", Enum.Material.SmoothPlastic)
  soft(I[73], "Transparency", 1)
  pcall(function() I[73].DoubleSided = true end)
  I[73].Anchored = true; I[73].CanCollide = false; I[73].CanQuery = false; I[73].CanTouch = false; I[73].CastShadow = false
  I[73].Parent = folder
  I[74] = Instance.new("SurfaceAppearance"); I[74].Name = "Look"
  I[74]:SetAttribute("SimPath", "Chunk11.Look")
  soft(I[74], "Color", Color3.new(0.4325, 0.4426, 0.7741))
  I[74].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[74], tex(assets, "sim:stone_cel__em"))
  soft(I[74], "EmissiveStrength", 0.25)
  soft(I[74], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[74].Parent = I[73]
  I[75] = meshPart(assets, "sim:rock_4"); I[75].Name = "Chunk12"
  I[75]:SetAttribute("SimPath", "Chunk12")
  soft(I[75], "CFrame", CFrame.new(-0.0264, 1.7071, 0.347, 0.3139, 0, -0.9494, -0.8247, -0.4956, -0.2727, -0.4705, 0.8686, -0.1556))
  soft(I[75], "Size", Vector3.new(2.4825, 2.1424, 2.0439))
  soft(I[75], "Color", Color3.new(1, 1, 1))
  soft(I[75], "Material", Enum.Material.SmoothPlastic)
  soft(I[75], "Transparency", 1)
  pcall(function() I[75].DoubleSided = true end)
  I[75].Anchored = true; I[75].CanCollide = false; I[75].CanQuery = false; I[75].CanTouch = false; I[75].CastShadow = false
  I[75].Parent = folder
  I[76] = Instance.new("SurfaceAppearance"); I[76].Name = "Look"
  I[76]:SetAttribute("SimPath", "Chunk12.Look")
  soft(I[76], "Color", Color3.new(0.5246, 0.4175, 0.6842))
  I[76].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[76], tex(assets, "sim:stone_cel__em"))
  soft(I[76], "EmissiveStrength", 0.25)
  soft(I[76], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[76].Parent = I[75]
  I[77] = Instance.new("ParticleEmitter"); I[77].Name = "Tail"
  I[77]:SetAttribute("SimPath", "Chunk12.Tail")
  soft(I[77], "Brightness", 10)
  soft(I[77], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.3, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[77], "Enabled", true)
  soft(I[77], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[77], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[77], "FlipbookBlendFrames", false)
  soft(I[77], "Lifetime", NumberRange.new(0.33, 0.51))
  soft(I[77], "LightEmission", 0.4)
  soft(I[77], "LightInfluence", 0)
  soft(I[77], "Rate", 0)
  soft(I[77], "Rotation", NumberRange.new(0, 360))
  soft(I[77], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[77], "Speed", NumberRange.new(0, 0))
  I[77].Texture = tex(assets, "sim:fire_cel_4x4")
  I[77].Rate = 0
  I[77].Parent = I[75]
  I[78] = meshPart(assets, "sim:rock_0"); I[78].Name = "Chunk13"
  I[78]:SetAttribute("SimPath", "Chunk13")
  soft(I[78], "CFrame", CFrame.new(0.5764, 1.9944, -0.1795, 0.68, 0, 0.7332, -0.2207, -0.9536, 0.2047, 0.6992, -0.301, -0.6485))
  soft(I[78], "Size", Vector3.new(3.1119, 2.4615, 2.9188))
  soft(I[78], "Color", Color3.new(1, 1, 1))
  soft(I[78], "Material", Enum.Material.SmoothPlastic)
  soft(I[78], "Transparency", 1)
  pcall(function() I[78].DoubleSided = true end)
  I[78].Anchored = true; I[78].CanCollide = false; I[78].CanQuery = false; I[78].CanTouch = false; I[78].CastShadow = false
  I[78].Parent = folder
  I[79] = Instance.new("SurfaceAppearance"); I[79].Name = "Look"
  I[79]:SetAttribute("SimPath", "Chunk13.Look")
  soft(I[79], "Color", Color3.new(0.4097, 0.4808, 0.7289))
  I[79].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[79], tex(assets, "sim:stone_cel__em"))
  soft(I[79], "EmissiveStrength", 0.25)
  soft(I[79], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[79].Parent = I[78]
  I[80] = meshPart(assets, "sim:rock_1"); I[80].Name = "Chunk14"
  I[80]:SetAttribute("SimPath", "Chunk14")
  soft(I[80], "CFrame", CFrame.new(0.1037, 1.7556, -0.0972, 0.8444, 0, -0.5357, -0.393, 0.6796, -0.6194, 0.3641, 0.7336, 0.5739))
  soft(I[80], "Size", Vector3.new(2.3611, 1.1443, 1.4463))
  soft(I[80], "Color", Color3.new(1, 1, 1))
  soft(I[80], "Material", Enum.Material.SmoothPlastic)
  soft(I[80], "Transparency", 1)
  pcall(function() I[80].DoubleSided = true end)
  I[80].Anchored = true; I[80].CanCollide = false; I[80].CanQuery = false; I[80].CanTouch = false; I[80].CastShadow = false
  I[80].Parent = folder
  I[81] = Instance.new("SurfaceAppearance"); I[81].Name = "Look"
  I[81]:SetAttribute("SimPath", "Chunk14.Look")
  soft(I[81], "Color", Color3.new(0.4505, 0.4244, 0.717))
  I[81].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[81], tex(assets, "sim:stone_cel__em"))
  soft(I[81], "EmissiveStrength", 0.25)
  soft(I[81], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[81].Parent = I[80]
  I[82] = Instance.new("ParticleEmitter"); I[82].Name = "Tail"
  I[82]:SetAttribute("SimPath", "Chunk14.Tail")
  soft(I[82], "Brightness", 10)
  soft(I[82], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.3, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[82], "Enabled", true)
  soft(I[82], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[82], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[82], "FlipbookBlendFrames", false)
  soft(I[82], "Lifetime", NumberRange.new(0.33, 0.51))
  soft(I[82], "LightEmission", 0.4)
  soft(I[82], "LightInfluence", 0)
  soft(I[82], "Rate", 0)
  soft(I[82], "Rotation", NumberRange.new(0, 360))
  soft(I[82], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[82], "Speed", NumberRange.new(0, 0))
  I[82].Texture = tex(assets, "sim:fire_cel_4x4")
  I[82].Rate = 0
  I[82].Parent = I[80]
  I[83] = meshPart(assets, "sim:rock_2"); I[83].Name = "Chunk15"
  I[83]:SetAttribute("SimPath", "Chunk15")
  soft(I[83], "CFrame", CFrame.new(-0.5953, 2.0795, -0.3932, -0.1552, 0, -0.9879, -0.1638, -0.9862, 0.0257, -0.9742, 0.1658, 0.1531))
  soft(I[83], "Size", Vector3.new(1.4755, 1.8954, 2.0851))
  soft(I[83], "Color", Color3.new(1, 1, 1))
  soft(I[83], "Material", Enum.Material.SmoothPlastic)
  soft(I[83], "Transparency", 1)
  pcall(function() I[83].DoubleSided = true end)
  I[83].Anchored = true; I[83].CanCollide = false; I[83].CanQuery = false; I[83].CanTouch = false; I[83].CastShadow = false
  I[83].Parent = folder
  I[84] = Instance.new("SurfaceAppearance"); I[84].Name = "Look"
  I[84]:SetAttribute("SimPath", "Chunk15.Look")
  soft(I[84], "Color", Color3.new(0.4748, 0.4099, 0.7053))
  I[84].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[84], tex(assets, "sim:stone_cel__em"))
  soft(I[84], "EmissiveStrength", 0.25)
  soft(I[84], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[84].Parent = I[83]
  I[85] = meshPart(assets, "sim:rock_3"); I[85].Name = "Chunk16"
  I[85]:SetAttribute("SimPath", "Chunk16")
  soft(I[85], "CFrame", CFrame.new(0.312, 2.1475, -0.0681, -0.9994, 0, -0.0349, 0.0227, -0.7603, -0.6492, -0.0265, -0.6496, 0.7598))
  soft(I[85], "Size", Vector3.new(3.3957, 1.1532, 3.0973))
  soft(I[85], "Color", Color3.new(1, 1, 1))
  soft(I[85], "Material", Enum.Material.SmoothPlastic)
  soft(I[85], "Transparency", 1)
  pcall(function() I[85].DoubleSided = true end)
  I[85].Anchored = true; I[85].CanCollide = false; I[85].CanQuery = false; I[85].CanTouch = false; I[85].CastShadow = false
  I[85].Parent = folder
  I[86] = Instance.new("SurfaceAppearance"); I[86].Name = "Look"
  I[86]:SetAttribute("SimPath", "Chunk16.Look")
  soft(I[86], "Color", Color3.new(0.4695, 0.4502, 0.6934))
  I[86].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[86], tex(assets, "sim:stone_cel__em"))
  soft(I[86], "EmissiveStrength", 0.25)
  soft(I[86], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[86].Parent = I[85]
  I[87] = Instance.new("ParticleEmitter"); I[87].Name = "Tail"
  I[87]:SetAttribute("SimPath", "Chunk16.Tail")
  soft(I[87], "Brightness", 10)
  soft(I[87], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.3, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[87], "Enabled", true)
  soft(I[87], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[87], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[87], "FlipbookBlendFrames", false)
  soft(I[87], "Lifetime", NumberRange.new(0.33, 0.51))
  soft(I[87], "LightEmission", 0.4)
  soft(I[87], "LightInfluence", 0)
  soft(I[87], "Rate", 0)
  soft(I[87], "Rotation", NumberRange.new(0, 360))
  soft(I[87], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[87], "Speed", NumberRange.new(0, 0))
  I[87].Texture = tex(assets, "sim:fire_cel_4x4")
  I[87].Rate = 0
  I[87].Parent = I[85]
  I[88] = meshPart(assets, "sim:rock_4"); I[88].Name = "Chunk17"
  I[88]:SetAttribute("SimPath", "Chunk17")
  soft(I[88], "CFrame", CFrame.new(0.408, 1.6823, -0.4541, 0.8979, 0, 0.4402, 0.1566, -0.9346, -0.3194, 0.4114, 0.3557, -0.8392))
  soft(I[88], "Size", Vector3.new(2.773, 2.3931, 2.2831))
  soft(I[88], "Color", Color3.new(1, 1, 1))
  soft(I[88], "Material", Enum.Material.SmoothPlastic)
  soft(I[88], "Transparency", 1)
  pcall(function() I[88].DoubleSided = true end)
  I[88].Anchored = true; I[88].CanCollide = false; I[88].CanQuery = false; I[88].CanTouch = false; I[88].CastShadow = false
  I[88].Parent = folder
  I[89] = Instance.new("SurfaceAppearance"); I[89].Name = "Look"
  I[89]:SetAttribute("SimPath", "Chunk17.Look")
  soft(I[89], "Color", Color3.new(0.4369, 0.382, 0.7325))
  I[89].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[89], tex(assets, "sim:stone_cel__em"))
  soft(I[89], "EmissiveStrength", 0.25)
  soft(I[89], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[89].Parent = I[88]
  I[90] = meshPart(assets, "sim:dome"); I[90].Name = "Dome"
  I[90]:SetAttribute("SimPath", "Dome")
  soft(I[90], "CFrame", CFrame.new(0, 0.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[90], "Size", Vector3.new(4, 2, 4))
  soft(I[90], "Color", Color3.new(1, 1, 1))
  soft(I[90], "Material", Enum.Material.SmoothPlastic)
  soft(I[90], "Transparency", 1)
  pcall(function() I[90].DoubleSided = true end)
  I[90].Anchored = true; I[90].CanCollide = false; I[90].CanQuery = false; I[90].CanTouch = false; I[90].CastShadow = false
  I[90].Parent = folder
  I[91] = Instance.new("SurfaceAppearance"); I[91].Name = "Look"
  I[91]:SetAttribute("SimPath", "Dome.Look")
  soft(I[91], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[91], "Color", Color3.new(0.28, 0.52, 1))
  I[91].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[91], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[91], "EmissiveStrength", 4)
  soft(I[91], "EmissiveTint", Color3.new(0.7, 0.8, 1))
  I[91].Parent = I[90]
  I[92] = meshPart(assets, "sim:dome"); I[92].Name = "Shell"
  I[92]:SetAttribute("SimPath", "Shell")
  soft(I[92], "CFrame", CFrame.new(0, 0.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[92], "Size", Vector3.new(4, 2, 4))
  soft(I[92], "Color", Color3.new(0.28, 0.52, 1))
  soft(I[92], "Material", Enum.Material.Neon)
  soft(I[92], "Transparency", 1)
  pcall(function() I[92].DoubleSided = true end)
  I[92].Anchored = true; I[92].CanCollide = false; I[92].CanQuery = false; I[92].CanTouch = false; I[92].CastShadow = false
  I[92].Parent = folder
  I[93] = meshPart(assets, "sim:star5"); I[93].Name = "Mini0"
  I[93]:SetAttribute("SimPath", "Mini0")
  soft(I[93], "CFrame", CFrame.new(-20, 17, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[93], "Size", Vector3.new(2.8, 2.7, 1))
  soft(I[93], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[93], "Material", Enum.Material.SmoothPlastic)
  soft(I[93], "Transparency", 1)
  pcall(function() I[93].DoubleSided = true end)
  I[93].Anchored = true; I[93].CanCollide = false; I[93].CanQuery = false; I[93].CanTouch = false; I[93].CastShadow = false
  I[93].Parent = folder
  I[94] = Instance.new("Attachment"); I[94].Name = "T0"
  I[94]:SetAttribute("SimPath", "Mini0.T0")
  soft(I[94], "CFrame", CFrame.new(0, 0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[94].Parent = I[93]
  I[95] = Instance.new("Attachment"); I[95].Name = "T1"
  I[95]:SetAttribute("SimPath", "Mini0.T1")
  soft(I[95], "CFrame", CFrame.new(0, -0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[95].Parent = I[93]
  I[96] = Instance.new("Trail"); I[96].Name = "Trail"
  I[96]:SetAttribute("SimPath", "Mini0.Trail")
  soft(I[96], "Brightness", 6)
  soft(I[96], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[96], "Enabled", true)
  soft(I[96], "FaceCamera", true)
  soft(I[96], "Lifetime", 0.292)
  soft(I[96], "LightEmission", 0.6)
  soft(I[96], "LightInfluence", 0)
  soft(I[96], "MinLength", 0.05)
  I[96].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[96], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[96], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[96].Parent = I[93]
  I[97] = meshPart(assets, "sim:star5"); I[97].Name = "Mini0Glow"
  I[97]:SetAttribute("SimPath", "Mini0Glow")
  soft(I[97], "CFrame", CFrame.new(-20, 17, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[97], "Size", Vector3.new(2.912, 2.808, 1.04))
  soft(I[97], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[97], "Material", Enum.Material.Neon)
  soft(I[97], "Transparency", 1)
  pcall(function() I[97].DoubleSided = true end)
  I[97].Anchored = true; I[97].CanCollide = false; I[97].CanQuery = false; I[97].CanTouch = false; I[97].CastShadow = false
  I[97].Parent = folder
  I[98] = Instance.new("Part"); I[98].Name = "MiniHit0"
  I[98]:SetAttribute("SimPath", "MiniHit0")
  soft(I[98], "CFrame", CFrame.new(-13, 0.9, 3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[98], "Size", Vector3.new(1, 1, 1))
  soft(I[98], "Transparency", 1)
  I[98].Anchored = true; I[98].CanCollide = false; I[98].CanQuery = false; I[98].CanTouch = false; I[98].CastShadow = false
  I[98].Parent = folder
  I[99] = Instance.new("Attachment"); I[99].Name = "A"
  I[99]:SetAttribute("SimPath", "MiniHit0.A")
  soft(I[99], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[99].Parent = I[98]
  I[100] = Instance.new("ParticleEmitter"); I[100].Name = "Burst"
  I[100]:SetAttribute("SimPath", "MiniHit0.A.Burst")
  soft(I[100], "Brightness", 12)
  soft(I[100], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[100], "Enabled", true)
  soft(I[100], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[100], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[100], "FlipbookBlendFrames", false)
  soft(I[100], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[100], "LightInfluence", 0)
  soft(I[100], "Rate", 0)
  soft(I[100], "Rotation", NumberRange.new(0, 360))
  soft(I[100], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 3, 0)}))
  soft(I[100], "Speed", NumberRange.new(0, 0))
  I[100].Texture = tex(assets, "sim:impact_burst_4x4")
  I[100].Rate = 0
  I[100].Parent = I[99]
  I[101] = Instance.new("ParticleEmitter"); I[101].Name = "Ring"
  I[101]:SetAttribute("SimPath", "MiniHit0.A.Ring")
  soft(I[101], "Brightness", 8)
  soft(I[101], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[101], "Enabled", true)
  soft(I[101], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[101], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[101], "FlipbookBlendFrames", false)
  soft(I[101], "Lifetime", NumberRange.new(0.525, 0.525))
  soft(I[101], "LightEmission", 0.5)
  soft(I[101], "LightInfluence", 0)
  soft(I[101], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[101], "Rate", 0)
  soft(I[101], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[101], "Speed", NumberRange.new(0.0074, 0.0074))
  I[101].Texture = tex(assets, "sim:ring_paint_4x4")
  I[101].Rate = 0
  I[101].Parent = I[99]
  I[102] = Instance.new("ParticleEmitter"); I[102].Name = "Bits"
  I[102]:SetAttribute("SimPath", "MiniHit0.A.Bits")
  soft(I[102], "Acceleration", Vector3.new(0, -20.908, 0))
  soft(I[102], "Brightness", 5)
  soft(I[102], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[102], "Enabled", true)
  soft(I[102], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[102], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[102], "FlipbookStartRandom", true)
  soft(I[102], "Lifetime", NumberRange.new(0.525, 0.9))
  soft(I[102], "LightEmission", 1)
  soft(I[102], "LightInfluence", 0)
  soft(I[102], "Rate", 0)
  soft(I[102], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.55, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[102], "Speed", NumberRange.new(7.3779, 14.7558))
  soft(I[102], "SpreadAngle", Vector2.new(60, 60))
  I[102].Texture = tex(assets, "sim:impact_star4_2x2")
  I[102].Rate = 0
  I[102].Parent = I[99]
  I[103] = meshPart(assets, "sim:star5"); I[103].Name = "Mini1"
  I[103]:SetAttribute("SimPath", "Mini1")
  soft(I[103], "CFrame", CFrame.new(4, 17, -11, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[103], "Size", Vector3.new(2.8, 2.7, 1))
  soft(I[103], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[103], "Material", Enum.Material.SmoothPlastic)
  soft(I[103], "Transparency", 1)
  pcall(function() I[103].DoubleSided = true end)
  I[103].Anchored = true; I[103].CanCollide = false; I[103].CanQuery = false; I[103].CanTouch = false; I[103].CastShadow = false
  I[103].Parent = folder
  I[104] = Instance.new("Attachment"); I[104].Name = "T0"
  I[104]:SetAttribute("SimPath", "Mini1.T0")
  soft(I[104], "CFrame", CFrame.new(0, 0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[104].Parent = I[103]
  I[105] = Instance.new("Attachment"); I[105].Name = "T1"
  I[105]:SetAttribute("SimPath", "Mini1.T1")
  soft(I[105], "CFrame", CFrame.new(0, -0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[105].Parent = I[103]
  I[106] = Instance.new("Trail"); I[106].Name = "Trail"
  I[106]:SetAttribute("SimPath", "Mini1.Trail")
  soft(I[106], "Brightness", 6)
  soft(I[106], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[106], "Enabled", true)
  soft(I[106], "FaceCamera", true)
  soft(I[106], "Lifetime", 0.292)
  soft(I[106], "LightEmission", 0.6)
  soft(I[106], "LightInfluence", 0)
  soft(I[106], "MinLength", 0.05)
  I[106].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[106], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[106], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[106].Parent = I[103]
  I[107] = meshPart(assets, "sim:star5"); I[107].Name = "Mini1Glow"
  I[107]:SetAttribute("SimPath", "Mini1Glow")
  soft(I[107], "CFrame", CFrame.new(4, 17, -11, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[107], "Size", Vector3.new(2.912, 2.808, 1.04))
  soft(I[107], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[107], "Material", Enum.Material.Neon)
  soft(I[107], "Transparency", 1)
  pcall(function() I[107].DoubleSided = true end)
  I[107].Anchored = true; I[107].CanCollide = false; I[107].CanQuery = false; I[107].CanTouch = false; I[107].CastShadow = false
  I[107].Parent = folder
  I[108] = Instance.new("Part"); I[108].Name = "MiniHit1"
  I[108]:SetAttribute("SimPath", "MiniHit1")
  soft(I[108], "CFrame", CFrame.new(11, 0.9, -7, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[108], "Size", Vector3.new(1, 1, 1))
  soft(I[108], "Transparency", 1)
  I[108].Anchored = true; I[108].CanCollide = false; I[108].CanQuery = false; I[108].CanTouch = false; I[108].CastShadow = false
  I[108].Parent = folder
  I[109] = Instance.new("Attachment"); I[109].Name = "A"
  I[109]:SetAttribute("SimPath", "MiniHit1.A")
  soft(I[109], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[109].Parent = I[108]
  I[110] = Instance.new("ParticleEmitter"); I[110].Name = "Burst"
  I[110]:SetAttribute("SimPath", "MiniHit1.A.Burst")
  soft(I[110], "Brightness", 12)
  soft(I[110], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[110], "Enabled", true)
  soft(I[110], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[110], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[110], "FlipbookBlendFrames", false)
  soft(I[110], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[110], "LightInfluence", 0)
  soft(I[110], "Rate", 0)
  soft(I[110], "Rotation", NumberRange.new(0, 360))
  soft(I[110], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 3, 0)}))
  soft(I[110], "Speed", NumberRange.new(0, 0))
  I[110].Texture = tex(assets, "sim:impact_burst_4x4")
  I[110].Rate = 0
  I[110].Parent = I[109]
  I[111] = Instance.new("ParticleEmitter"); I[111].Name = "Ring"
  I[111]:SetAttribute("SimPath", "MiniHit1.A.Ring")
  soft(I[111], "Brightness", 8)
  soft(I[111], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[111], "Enabled", true)
  soft(I[111], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[111], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[111], "FlipbookBlendFrames", false)
  soft(I[111], "Lifetime", NumberRange.new(0.525, 0.525))
  soft(I[111], "LightEmission", 0.5)
  soft(I[111], "LightInfluence", 0)
  soft(I[111], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[111], "Rate", 0)
  soft(I[111], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[111], "Speed", NumberRange.new(0.0074, 0.0074))
  I[111].Texture = tex(assets, "sim:ring_paint_4x4")
  I[111].Rate = 0
  I[111].Parent = I[109]
  I[112] = Instance.new("ParticleEmitter"); I[112].Name = "Bits"
  I[112]:SetAttribute("SimPath", "MiniHit1.A.Bits")
  soft(I[112], "Acceleration", Vector3.new(0, -20.908, 0))
  soft(I[112], "Brightness", 5)
  soft(I[112], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[112], "Enabled", true)
  soft(I[112], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[112], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[112], "FlipbookStartRandom", true)
  soft(I[112], "Lifetime", NumberRange.new(0.525, 0.9))
  soft(I[112], "LightEmission", 1)
  soft(I[112], "LightInfluence", 0)
  soft(I[112], "Rate", 0)
  soft(I[112], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.55, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[112], "Speed", NumberRange.new(7.3779, 14.7558))
  soft(I[112], "SpreadAngle", Vector2.new(60, 60))
  I[112].Texture = tex(assets, "sim:impact_star4_2x2")
  I[112].Rate = 0
  I[112].Parent = I[109]
  I[113] = meshPart(assets, "sim:star5"); I[113].Name = "Mini2"
  I[113]:SetAttribute("SimPath", "Mini2")
  soft(I[113], "CFrame", CFrame.new(1, 17, 5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[113], "Size", Vector3.new(2.8, 2.7, 1))
  soft(I[113], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[113], "Material", Enum.Material.SmoothPlastic)
  soft(I[113], "Transparency", 1)
  pcall(function() I[113].DoubleSided = true end)
  I[113].Anchored = true; I[113].CanCollide = false; I[113].CanQuery = false; I[113].CanTouch = false; I[113].CastShadow = false
  I[113].Parent = folder
  I[114] = Instance.new("Attachment"); I[114].Name = "T0"
  I[114]:SetAttribute("SimPath", "Mini2.T0")
  soft(I[114], "CFrame", CFrame.new(0, 0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[114].Parent = I[113]
  I[115] = Instance.new("Attachment"); I[115].Name = "T1"
  I[115]:SetAttribute("SimPath", "Mini2.T1")
  soft(I[115], "CFrame", CFrame.new(0, -0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[115].Parent = I[113]
  I[116] = Instance.new("Trail"); I[116].Name = "Trail"
  I[116]:SetAttribute("SimPath", "Mini2.Trail")
  soft(I[116], "Brightness", 6)
  soft(I[116], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[116], "Enabled", true)
  soft(I[116], "FaceCamera", true)
  soft(I[116], "Lifetime", 0.292)
  soft(I[116], "LightEmission", 0.6)
  soft(I[116], "LightInfluence", 0)
  soft(I[116], "MinLength", 0.05)
  I[116].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[116], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[116], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[116].Parent = I[113]
  I[117] = meshPart(assets, "sim:star5"); I[117].Name = "Mini2Glow"
  I[117]:SetAttribute("SimPath", "Mini2Glow")
  soft(I[117], "CFrame", CFrame.new(1, 17, 5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[117], "Size", Vector3.new(2.912, 2.808, 1.04))
  soft(I[117], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[117], "Material", Enum.Material.Neon)
  soft(I[117], "Transparency", 1)
  pcall(function() I[117].DoubleSided = true end)
  I[117].Anchored = true; I[117].CanCollide = false; I[117].CanQuery = false; I[117].CanTouch = false; I[117].CastShadow = false
  I[117].Parent = folder
  I[118] = Instance.new("Part"); I[118].Name = "MiniHit2"
  I[118]:SetAttribute("SimPath", "MiniHit2")
  soft(I[118], "CFrame", CFrame.new(8, 0.9, 9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[118], "Size", Vector3.new(1, 1, 1))
  soft(I[118], "Transparency", 1)
  I[118].Anchored = true; I[118].CanCollide = false; I[118].CanQuery = false; I[118].CanTouch = false; I[118].CastShadow = false
  I[118].Parent = folder
  I[119] = Instance.new("Attachment"); I[119].Name = "A"
  I[119]:SetAttribute("SimPath", "MiniHit2.A")
  soft(I[119], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[119].Parent = I[118]
  I[120] = Instance.new("ParticleEmitter"); I[120].Name = "Burst"
  I[120]:SetAttribute("SimPath", "MiniHit2.A.Burst")
  soft(I[120], "Brightness", 12)
  soft(I[120], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[120], "Enabled", true)
  soft(I[120], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[120], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[120], "FlipbookBlendFrames", false)
  soft(I[120], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[120], "LightInfluence", 0)
  soft(I[120], "Rate", 0)
  soft(I[120], "Rotation", NumberRange.new(0, 360))
  soft(I[120], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 3, 0)}))
  soft(I[120], "Speed", NumberRange.new(0, 0))
  I[120].Texture = tex(assets, "sim:impact_burst_4x4")
  I[120].Rate = 0
  I[120].Parent = I[119]
  I[121] = Instance.new("ParticleEmitter"); I[121].Name = "Ring"
  I[121]:SetAttribute("SimPath", "MiniHit2.A.Ring")
  soft(I[121], "Brightness", 8)
  soft(I[121], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[121], "Enabled", true)
  soft(I[121], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[121], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[121], "FlipbookBlendFrames", false)
  soft(I[121], "Lifetime", NumberRange.new(0.525, 0.525))
  soft(I[121], "LightEmission", 0.5)
  soft(I[121], "LightInfluence", 0)
  soft(I[121], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[121], "Rate", 0)
  soft(I[121], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[121], "Speed", NumberRange.new(0.0074, 0.0074))
  I[121].Texture = tex(assets, "sim:ring_paint_4x4")
  I[121].Rate = 0
  I[121].Parent = I[119]
  I[122] = Instance.new("ParticleEmitter"); I[122].Name = "Bits"
  I[122]:SetAttribute("SimPath", "MiniHit2.A.Bits")
  soft(I[122], "Acceleration", Vector3.new(0, -20.908, 0))
  soft(I[122], "Brightness", 5)
  soft(I[122], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[122], "Enabled", true)
  soft(I[122], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[122], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[122], "FlipbookStartRandom", true)
  soft(I[122], "Lifetime", NumberRange.new(0.525, 0.9))
  soft(I[122], "LightEmission", 1)
  soft(I[122], "LightInfluence", 0)
  soft(I[122], "Rate", 0)
  soft(I[122], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.55, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[122], "Speed", NumberRange.new(7.3779, 14.7558))
  soft(I[122], "SpreadAngle", Vector2.new(60, 60))
  I[122].Texture = tex(assets, "sim:impact_star4_2x2")
  I[122].Rate = 0
  I[122].Parent = I[119]
  I[123] = meshPart(assets, "sim:star5"); I[123].Name = "Mini3"
  I[123]:SetAttribute("SimPath", "Mini3")
  soft(I[123], "CFrame", CFrame.new(-16, 17, -14, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[123], "Size", Vector3.new(2.8, 2.7, 1))
  soft(I[123], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[123], "Material", Enum.Material.SmoothPlastic)
  soft(I[123], "Transparency", 1)
  pcall(function() I[123].DoubleSided = true end)
  I[123].Anchored = true; I[123].CanCollide = false; I[123].CanQuery = false; I[123].CanTouch = false; I[123].CastShadow = false
  I[123].Parent = folder
  I[124] = Instance.new("Attachment"); I[124].Name = "T0"
  I[124]:SetAttribute("SimPath", "Mini3.T0")
  soft(I[124], "CFrame", CFrame.new(0, 0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[124].Parent = I[123]
  I[125] = Instance.new("Attachment"); I[125].Name = "T1"
  I[125]:SetAttribute("SimPath", "Mini3.T1")
  soft(I[125], "CFrame", CFrame.new(0, -0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[125].Parent = I[123]
  I[126] = Instance.new("Trail"); I[126].Name = "Trail"
  I[126]:SetAttribute("SimPath", "Mini3.Trail")
  soft(I[126], "Brightness", 6)
  soft(I[126], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[126], "Enabled", true)
  soft(I[126], "FaceCamera", true)
  soft(I[126], "Lifetime", 0.292)
  soft(I[126], "LightEmission", 0.6)
  soft(I[126], "LightInfluence", 0)
  soft(I[126], "MinLength", 0.05)
  I[126].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[126], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[126], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[126].Parent = I[123]
  I[127] = meshPart(assets, "sim:star5"); I[127].Name = "Mini3Glow"
  I[127]:SetAttribute("SimPath", "Mini3Glow")
  soft(I[127], "CFrame", CFrame.new(-16, 17, -14, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[127], "Size", Vector3.new(2.912, 2.808, 1.04))
  soft(I[127], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[127], "Material", Enum.Material.Neon)
  soft(I[127], "Transparency", 1)
  pcall(function() I[127].DoubleSided = true end)
  I[127].Anchored = true; I[127].CanCollide = false; I[127].CanQuery = false; I[127].CanTouch = false; I[127].CastShadow = false
  I[127].Parent = folder
  I[128] = Instance.new("Part"); I[128].Name = "MiniHit3"
  I[128]:SetAttribute("SimPath", "MiniHit3")
  soft(I[128], "CFrame", CFrame.new(-9, 0.9, -10, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[128], "Size", Vector3.new(1, 1, 1))
  soft(I[128], "Transparency", 1)
  I[128].Anchored = true; I[128].CanCollide = false; I[128].CanQuery = false; I[128].CanTouch = false; I[128].CastShadow = false
  I[128].Parent = folder
  I[129] = Instance.new("Attachment"); I[129].Name = "A"
  I[129]:SetAttribute("SimPath", "MiniHit3.A")
  soft(I[129], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[129].Parent = I[128]
  I[130] = Instance.new("ParticleEmitter"); I[130].Name = "Burst"
  I[130]:SetAttribute("SimPath", "MiniHit3.A.Burst")
  soft(I[130], "Brightness", 12)
  soft(I[130], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[130], "Enabled", true)
  soft(I[130], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[130], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[130], "FlipbookBlendFrames", false)
  soft(I[130], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[130], "LightInfluence", 0)
  soft(I[130], "Rate", 0)
  soft(I[130], "Rotation", NumberRange.new(0, 360))
  soft(I[130], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 3, 0)}))
  soft(I[130], "Speed", NumberRange.new(0, 0))
  I[130].Texture = tex(assets, "sim:impact_burst_4x4")
  I[130].Rate = 0
  I[130].Parent = I[129]
  I[131] = Instance.new("ParticleEmitter"); I[131].Name = "Ring"
  I[131]:SetAttribute("SimPath", "MiniHit3.A.Ring")
  soft(I[131], "Brightness", 8)
  soft(I[131], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[131], "Enabled", true)
  soft(I[131], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[131], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[131], "FlipbookBlendFrames", false)
  soft(I[131], "Lifetime", NumberRange.new(0.525, 0.525))
  soft(I[131], "LightEmission", 0.5)
  soft(I[131], "LightInfluence", 0)
  soft(I[131], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[131], "Rate", 0)
  soft(I[131], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[131], "Speed", NumberRange.new(0.0074, 0.0074))
  I[131].Texture = tex(assets, "sim:ring_paint_4x4")
  I[131].Rate = 0
  I[131].Parent = I[129]
  I[132] = Instance.new("ParticleEmitter"); I[132].Name = "Bits"
  I[132]:SetAttribute("SimPath", "MiniHit3.A.Bits")
  soft(I[132], "Acceleration", Vector3.new(0, -20.908, 0))
  soft(I[132], "Brightness", 5)
  soft(I[132], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[132], "Enabled", true)
  soft(I[132], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[132], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[132], "FlipbookStartRandom", true)
  soft(I[132], "Lifetime", NumberRange.new(0.525, 0.9))
  soft(I[132], "LightEmission", 1)
  soft(I[132], "LightInfluence", 0)
  soft(I[132], "Rate", 0)
  soft(I[132], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.55, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[132], "Speed", NumberRange.new(7.3779, 14.7558))
  soft(I[132], "SpreadAngle", Vector2.new(60, 60))
  I[132].Texture = tex(assets, "sim:impact_star4_2x2")
  I[132].Rate = 0
  I[132].Parent = I[129]
  I[133] = meshPart(assets, "sim:star5"); I[133].Name = "Mini4"
  I[133]:SetAttribute("SimPath", "Mini4")
  soft(I[133], "CFrame", CFrame.new(8, 17, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[133], "Size", Vector3.new(2.8, 2.7, 1))
  soft(I[133], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[133], "Material", Enum.Material.SmoothPlastic)
  soft(I[133], "Transparency", 1)
  pcall(function() I[133].DoubleSided = true end)
  I[133].Anchored = true; I[133].CanCollide = false; I[133].CanQuery = false; I[133].CanTouch = false; I[133].CastShadow = false
  I[133].Parent = folder
  I[134] = Instance.new("Attachment"); I[134].Name = "T0"
  I[134]:SetAttribute("SimPath", "Mini4.T0")
  soft(I[134], "CFrame", CFrame.new(0, 0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[134].Parent = I[133]
  I[135] = Instance.new("Attachment"); I[135].Name = "T1"
  I[135]:SetAttribute("SimPath", "Mini4.T1")
  soft(I[135], "CFrame", CFrame.new(0, -0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[135].Parent = I[133]
  I[136] = Instance.new("Trail"); I[136].Name = "Trail"
  I[136]:SetAttribute("SimPath", "Mini4.Trail")
  soft(I[136], "Brightness", 6)
  soft(I[136], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[136], "Enabled", true)
  soft(I[136], "FaceCamera", true)
  soft(I[136], "Lifetime", 0.292)
  soft(I[136], "LightEmission", 0.6)
  soft(I[136], "LightInfluence", 0)
  soft(I[136], "MinLength", 0.05)
  I[136].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[136], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[136], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[136].Parent = I[133]
  I[137] = meshPart(assets, "sim:star5"); I[137].Name = "Mini4Glow"
  I[137]:SetAttribute("SimPath", "Mini4Glow")
  soft(I[137], "CFrame", CFrame.new(8, 17, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[137], "Size", Vector3.new(2.912, 2.808, 1.04))
  soft(I[137], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[137], "Material", Enum.Material.Neon)
  soft(I[137], "Transparency", 1)
  pcall(function() I[137].DoubleSided = true end)
  I[137].Anchored = true; I[137].CanCollide = false; I[137].CanQuery = false; I[137].CanTouch = false; I[137].CastShadow = false
  I[137].Parent = folder
  I[138] = Instance.new("Part"); I[138].Name = "MiniHit4"
  I[138]:SetAttribute("SimPath", "MiniHit4")
  soft(I[138], "CFrame", CFrame.new(15, 0.9, 3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[138], "Size", Vector3.new(1, 1, 1))
  soft(I[138], "Transparency", 1)
  I[138].Anchored = true; I[138].CanCollide = false; I[138].CanQuery = false; I[138].CanTouch = false; I[138].CastShadow = false
  I[138].Parent = folder
  I[139] = Instance.new("Attachment"); I[139].Name = "A"
  I[139]:SetAttribute("SimPath", "MiniHit4.A")
  soft(I[139], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[139].Parent = I[138]
  I[140] = Instance.new("ParticleEmitter"); I[140].Name = "Burst"
  I[140]:SetAttribute("SimPath", "MiniHit4.A.Burst")
  soft(I[140], "Brightness", 12)
  soft(I[140], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[140], "Enabled", true)
  soft(I[140], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[140], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[140], "FlipbookBlendFrames", false)
  soft(I[140], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[140], "LightInfluence", 0)
  soft(I[140], "Rate", 0)
  soft(I[140], "Rotation", NumberRange.new(0, 360))
  soft(I[140], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 3, 0)}))
  soft(I[140], "Speed", NumberRange.new(0, 0))
  I[140].Texture = tex(assets, "sim:impact_burst_4x4")
  I[140].Rate = 0
  I[140].Parent = I[139]
  I[141] = Instance.new("ParticleEmitter"); I[141].Name = "Ring"
  I[141]:SetAttribute("SimPath", "MiniHit4.A.Ring")
  soft(I[141], "Brightness", 8)
  soft(I[141], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[141], "Enabled", true)
  soft(I[141], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[141], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[141], "FlipbookBlendFrames", false)
  soft(I[141], "Lifetime", NumberRange.new(0.525, 0.525))
  soft(I[141], "LightEmission", 0.5)
  soft(I[141], "LightInfluence", 0)
  soft(I[141], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[141], "Rate", 0)
  soft(I[141], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[141], "Speed", NumberRange.new(0.0074, 0.0074))
  I[141].Texture = tex(assets, "sim:ring_paint_4x4")
  I[141].Rate = 0
  I[141].Parent = I[139]
  I[142] = Instance.new("ParticleEmitter"); I[142].Name = "Bits"
  I[142]:SetAttribute("SimPath", "MiniHit4.A.Bits")
  soft(I[142], "Acceleration", Vector3.new(0, -20.908, 0))
  soft(I[142], "Brightness", 5)
  soft(I[142], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[142], "Enabled", true)
  soft(I[142], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[142], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[142], "FlipbookStartRandom", true)
  soft(I[142], "Lifetime", NumberRange.new(0.525, 0.9))
  soft(I[142], "LightEmission", 1)
  soft(I[142], "LightInfluence", 0)
  soft(I[142], "Rate", 0)
  soft(I[142], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.55, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[142], "Speed", NumberRange.new(7.3779, 14.7558))
  soft(I[142], "SpreadAngle", Vector2.new(60, 60))
  I[142].Texture = tex(assets, "sim:impact_star4_2x2")
  I[142].Rate = 0
  I[142].Parent = I[139]
  I[143] = meshPart(assets, "sim:star5"); I[143].Name = "Mini5"
  I[143]:SetAttribute("SimPath", "Mini5")
  soft(I[143], "CFrame", CFrame.new(-13, 17, 7, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[143], "Size", Vector3.new(2.8, 2.7, 1))
  soft(I[143], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[143], "Material", Enum.Material.SmoothPlastic)
  soft(I[143], "Transparency", 1)
  pcall(function() I[143].DoubleSided = true end)
  I[143].Anchored = true; I[143].CanCollide = false; I[143].CanQuery = false; I[143].CanTouch = false; I[143].CastShadow = false
  I[143].Parent = folder
  I[144] = Instance.new("Attachment"); I[144].Name = "T0"
  I[144]:SetAttribute("SimPath", "Mini5.T0")
  soft(I[144], "CFrame", CFrame.new(0, 0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[144].Parent = I[143]
  I[145] = Instance.new("Attachment"); I[145].Name = "T1"
  I[145]:SetAttribute("SimPath", "Mini5.T1")
  soft(I[145], "CFrame", CFrame.new(0, -0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[145].Parent = I[143]
  I[146] = Instance.new("Trail"); I[146].Name = "Trail"
  I[146]:SetAttribute("SimPath", "Mini5.Trail")
  soft(I[146], "Brightness", 6)
  soft(I[146], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[146], "Enabled", true)
  soft(I[146], "FaceCamera", true)
  soft(I[146], "Lifetime", 0.292)
  soft(I[146], "LightEmission", 0.6)
  soft(I[146], "LightInfluence", 0)
  soft(I[146], "MinLength", 0.05)
  I[146].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[146], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[146], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[146].Parent = I[143]
  I[147] = meshPart(assets, "sim:star5"); I[147].Name = "Mini5Glow"
  I[147]:SetAttribute("SimPath", "Mini5Glow")
  soft(I[147], "CFrame", CFrame.new(-13, 17, 7, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[147], "Size", Vector3.new(2.912, 2.808, 1.04))
  soft(I[147], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[147], "Material", Enum.Material.Neon)
  soft(I[147], "Transparency", 1)
  pcall(function() I[147].DoubleSided = true end)
  I[147].Anchored = true; I[147].CanCollide = false; I[147].CanQuery = false; I[147].CanTouch = false; I[147].CastShadow = false
  I[147].Parent = folder
  I[148] = Instance.new("Part"); I[148].Name = "MiniHit5"
  I[148]:SetAttribute("SimPath", "MiniHit5")
  soft(I[148], "CFrame", CFrame.new(-6, 0.9, 11, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[148], "Size", Vector3.new(1, 1, 1))
  soft(I[148], "Transparency", 1)
  I[148].Anchored = true; I[148].CanCollide = false; I[148].CanQuery = false; I[148].CanTouch = false; I[148].CastShadow = false
  I[148].Parent = folder
  I[149] = Instance.new("Attachment"); I[149].Name = "A"
  I[149]:SetAttribute("SimPath", "MiniHit5.A")
  soft(I[149], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[149].Parent = I[148]
  I[150] = Instance.new("ParticleEmitter"); I[150].Name = "Burst"
  I[150]:SetAttribute("SimPath", "MiniHit5.A.Burst")
  soft(I[150], "Brightness", 12)
  soft(I[150], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[150], "Enabled", true)
  soft(I[150], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[150], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[150], "FlipbookBlendFrames", false)
  soft(I[150], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[150], "LightInfluence", 0)
  soft(I[150], "Rate", 0)
  soft(I[150], "Rotation", NumberRange.new(0, 360))
  soft(I[150], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 3, 0)}))
  soft(I[150], "Speed", NumberRange.new(0, 0))
  I[150].Texture = tex(assets, "sim:impact_burst_4x4")
  I[150].Rate = 0
  I[150].Parent = I[149]
  I[151] = Instance.new("ParticleEmitter"); I[151].Name = "Ring"
  I[151]:SetAttribute("SimPath", "MiniHit5.A.Ring")
  soft(I[151], "Brightness", 8)
  soft(I[151], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[151], "Enabled", true)
  soft(I[151], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[151], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[151], "FlipbookBlendFrames", false)
  soft(I[151], "Lifetime", NumberRange.new(0.525, 0.525))
  soft(I[151], "LightEmission", 0.5)
  soft(I[151], "LightInfluence", 0)
  soft(I[151], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[151], "Rate", 0)
  soft(I[151], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[151], "Speed", NumberRange.new(0.0074, 0.0074))
  I[151].Texture = tex(assets, "sim:ring_paint_4x4")
  I[151].Rate = 0
  I[151].Parent = I[149]
  I[152] = Instance.new("ParticleEmitter"); I[152].Name = "Bits"
  I[152]:SetAttribute("SimPath", "MiniHit5.A.Bits")
  soft(I[152], "Acceleration", Vector3.new(0, -20.908, 0))
  soft(I[152], "Brightness", 5)
  soft(I[152], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[152], "Enabled", true)
  soft(I[152], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[152], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[152], "FlipbookStartRandom", true)
  soft(I[152], "Lifetime", NumberRange.new(0.525, 0.9))
  soft(I[152], "LightEmission", 1)
  soft(I[152], "LightInfluence", 0)
  soft(I[152], "Rate", 0)
  soft(I[152], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.55, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[152], "Speed", NumberRange.new(7.3779, 14.7558))
  soft(I[152], "SpreadAngle", Vector2.new(60, 60))
  I[152].Texture = tex(assets, "sim:impact_star4_2x2")
  I[152].Rate = 0
  I[152].Parent = I[149]
  I[153] = Instance.new("Part"); I[153].Name = "Rim"
  I[153]:SetAttribute("SimPath", "Rim")
  soft(I[153], "CFrame", CFrame.new(0, 2.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[153], "Size", Vector3.new(13.5, 0.3, 13.5))
  soft(I[153], "Transparency", 1)
  I[153].Anchored = true; I[153].CanCollide = false; I[153].CanQuery = false; I[153].CanTouch = false; I[153].CastShadow = false
  I[153].Parent = folder
  I[154] = Instance.new("ParticleEmitter"); I[154].Name = "Fire"
  I[154]:SetAttribute("SimPath", "Rim.Fire")
  soft(I[154], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[154], "Brightness", 3)
  soft(I[154], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.1, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[154], "Enabled", true)
  soft(I[154], "Lifetime", NumberRange.new(0.375, 0.825))
  soft(I[154], "LightEmission", 0.4)
  soft(I[154], "LightInfluence", 0)
  soft(I[154], "Orientation", Enum.ParticleOrientation.FacingCameraWorldUp)
  soft(I[154], "Rate", 0)
  soft(I[154], "Rotation", NumberRange.new(-14, 14))
  soft(I[154], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[154], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[154], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.735, 0), NumberSequenceKeypoint.new(0.3, 2.1, 0.525), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[154], "Speed", NumberRange.new(0.1476, 0.7378))
  soft(I[154], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.7, 0)}))
  I[154].Texture = tex(assets, "sim:flame_tongue")
  soft(I[154], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.6, 0.25, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[154], "ZOffset", 1)
  I[154].Rate = 0
  I[154].Parent = I[153]
  I[155] = Instance.new("Part"); I[155].Name = "Rim2"
  I[155]:SetAttribute("SimPath", "Rim2")
  soft(I[155], "CFrame", CFrame.new(0, 1.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[155], "Size", Vector3.new(11, 0.3, 11))
  soft(I[155], "Transparency", 1)
  I[155].Anchored = true; I[155].CanCollide = false; I[155].CanQuery = false; I[155].CanTouch = false; I[155].CastShadow = false
  I[155].Parent = folder
  I[156] = Instance.new("ParticleEmitter"); I[156].Name = "Fire"
  I[156]:SetAttribute("SimPath", "Rim2.Fire")
  soft(I[156], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[156], "Brightness", 4)
  soft(I[156], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.35, 0.65, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.1, 0.3, 1))}))
  soft(I[156], "Enabled", true)
  soft(I[156], "Lifetime", NumberRange.new(0.3, 0.6))
  soft(I[156], "LightEmission", 0.4)
  soft(I[156], "LightInfluence", 0)
  soft(I[156], "Orientation", Enum.ParticleOrientation.FacingCameraWorldUp)
  soft(I[156], "Rate", 0)
  soft(I[156], "Rotation", NumberRange.new(-14, 14))
  soft(I[156], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[156], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[156], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.42, 0), NumberSequenceKeypoint.new(0.3, 1.2, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[156], "Speed", NumberRange.new(0.1476, 0.7378))
  soft(I[156], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.7, 0)}))
  I[156].Texture = tex(assets, "sim:flame_tongue")
  soft(I[156], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.6, 0.25, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[156], "ZOffset", 1.5)
  I[156].Rate = 0
  I[156].Parent = I[155]
  I[157] = meshPart(assets, "sim:plane"); I[157].Name = "Cracks"
  I[157]:SetAttribute("SimPath", "Cracks")
  soft(I[157], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[157], "Size", Vector3.new(32, 0.05, 32))
  soft(I[157], "Color", Color3.new(1, 1, 1))
  soft(I[157], "Material", Enum.Material.SmoothPlastic)
  soft(I[157], "Transparency", 1)
  pcall(function() I[157].DoubleSided = true end)
  I[157].Anchored = true; I[157].CanCollide = false; I[157].CanQuery = false; I[157].CanTouch = false; I[157].CastShadow = false
  I[157].Parent = folder
  I[158] = Instance.new("SurfaceAppearance"); I[158].Name = "Look"
  I[158]:SetAttribute("SimPath", "Cracks.Look")
  soft(I[158], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[158], "Color", Color3.new(0.28, 0.52, 1))
  I[158].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[158], tex(assets, "sim:crack_glow__em"))
  soft(I[158], "EmissiveStrength", 5)
  soft(I[158], "EmissiveTint", Color3.new(0.28, 0.52, 1))
  I[158].Parent = I[157]
  I[159] = meshPart(assets, "sim:plane"); I[159].Name = "Glow"
  I[159]:SetAttribute("SimPath", "Glow")
  soft(I[159], "CFrame", CFrame.new(0, 0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[159], "Size", Vector3.new(16, 0.05, 16))
  soft(I[159], "Color", Color3.new(1, 1, 1))
  soft(I[159], "Material", Enum.Material.SmoothPlastic)
  soft(I[159], "Transparency", 1)
  pcall(function() I[159].DoubleSided = true end)
  I[159].Anchored = true; I[159].CanCollide = false; I[159].CanQuery = false; I[159].CanTouch = false; I[159].CastShadow = false
  I[159].Parent = folder
  I[160] = Instance.new("SurfaceAppearance"); I[160].Name = "Look"
  I[160]:SetAttribute("SimPath", "Glow.Look")
  soft(I[160], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[160], "Color", Color3.new(0.56, 0.3, 1))
  I[160].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[160], tex(assets, "sim:glow_falloff__em"))
  soft(I[160], "EmissiveStrength", 1.6)
  soft(I[160], "EmissiveTint", Color3.new(0.56, 0.3, 1))
  I[160].Parent = I[159]
  I[161] = Instance.new("Part"); I[161].Name = "Embers"
  I[161]:SetAttribute("SimPath", "Embers")
  soft(I[161], "CFrame", CFrame.new(0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[161], "Size", Vector3.new(8, 0.5, 8))
  soft(I[161], "Transparency", 1)
  I[161].Anchored = true; I[161].CanCollide = false; I[161].CanQuery = false; I[161].CanTouch = false; I[161].CastShadow = false
  I[161].Parent = folder
  I[162] = Instance.new("ParticleEmitter"); I[162].Name = "Up"
  I[162]:SetAttribute("SimPath", "Embers.Up")
  soft(I[162], "Acceleration", Vector3.new(0, 1.568, 0))
  soft(I[162], "Brightness", 5)
  soft(I[162], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[162], "Enabled", true)
  soft(I[162], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[162], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[162], "FlipbookStartRandom", true)
  soft(I[162], "Lifetime", NumberRange.new(1.2, 2.1))
  soft(I[162], "LightEmission", 1)
  soft(I[162], "LightInfluence", 0)
  soft(I[162], "Rate", 0)
  soft(I[162], "RotSpeed", NumberRange.new(-133.3333, 133.3333))
  soft(I[162], "Rotation", NumberRange.new(0, 360))
  soft(I[162], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[162], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.4, 0.15), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[162], "Speed", NumberRange.new(1.4756, 5.1645))
  I[162].Texture = tex(assets, "sim:impact_star4_2x2")
  I[162].Rate = 0
  I[162].Parent = I[161]
  I[163] = Instance.new("Part"); I[163].Name = "Pool"
  I[163]:SetAttribute("SimPath", "Pool")
  soft(I[163], "CFrame", CFrame.new(0, 0.9, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[163], "Size", Vector3.new(1, 1, 1))
  soft(I[163], "Transparency", 1)
  I[163].Anchored = true; I[163].CanCollide = false; I[163].CanQuery = false; I[163].CanTouch = false; I[163].CastShadow = false
  I[163].Parent = folder
  I[164] = Instance.new("Attachment"); I[164].Name = "A"
  I[164]:SetAttribute("SimPath", "Pool.A")
  soft(I[164], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[164].Parent = I[163]
  I[165] = Instance.new("ParticleEmitter"); I[165].Name = "Glow"
  I[165]:SetAttribute("SimPath", "Pool.A.Glow")
  soft(I[165], "Brightness", 2)
  soft(I[165], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[165], "Enabled", true)
  soft(I[165], "Lifetime", NumberRange.new(3.6, 3.6))
  soft(I[165], "LightEmission", 1)
  soft(I[165], "LightInfluence", 0)
  soft(I[165], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[165], "Rate", 0)
  soft(I[165], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 5, 0), NumberSequenceKeypoint.new(0.08, 20, 0), NumberSequenceKeypoint.new(0.6, 15, 0), NumberSequenceKeypoint.new(1, 9, 0)}))
  soft(I[165], "Speed", NumberRange.new(0.0074, 0.0074))
  I[165].Texture = tex(assets, "sim:glow_soft")
  soft(I[165], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.65, 0.25, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[165].Rate = 0
  I[165].Parent = I[164]
  I[166] = Instance.new("Part"); I[166].Name = "Heart"
  I[166]:SetAttribute("SimPath", "Heart")
  soft(I[166], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[166], "Size", Vector3.new(1, 1, 1))
  soft(I[166], "Transparency", 1)
  I[166].Anchored = true; I[166].CanCollide = false; I[166].CanQuery = false; I[166].CanTouch = false; I[166].CastShadow = false
  I[166].Parent = folder
  I[167] = Instance.new("Attachment"); I[167].Name = "A"
  I[167]:SetAttribute("SimPath", "Heart.A")
  soft(I[167], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[167].Parent = I[166]
  I[168] = Instance.new("ParticleEmitter"); I[168].Name = "Core"
  I[168]:SetAttribute("SimPath", "Heart.A.Core")
  soft(I[168], "Brightness", 1.6)
  soft(I[168], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[168], "Enabled", true)
  soft(I[168], "Lifetime", NumberRange.new(0.375, 0.375))
  soft(I[168], "LightEmission", 1)
  soft(I[168], "LightInfluence", 0)
  soft(I[168], "Rate", 0)
  soft(I[168], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[168], "Speed", NumberRange.new(0, 0))
  I[168].Texture = tex(assets, "sim:glow_soft")
  soft(I[168], "ZOffset", 2)
  I[168].Rate = 0
  I[168].Parent = I[167]
  I[169] = Instance.new("Part"); I[169].Name = "Lamp"
  I[169]:SetAttribute("SimPath", "Lamp")
  soft(I[169], "CFrame", CFrame.new(0, 3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[169], "Size", Vector3.new(1, 1, 1))
  soft(I[169], "Transparency", 1)
  I[169].Anchored = true; I[169].CanCollide = false; I[169].CanQuery = false; I[169].CanTouch = false; I[169].CastShadow = false
  I[169].Parent = folder
  I[170] = Instance.new("PointLight"); I[170].Name = "L"
  I[170]:SetAttribute("SimPath", "Lamp.L")
  soft(I[170], "Brightness", 0)
  soft(I[170], "Color", Color3.new(0.28, 0.52, 1))
  soft(I[170], "Enabled", true)
  soft(I[170], "Range", 24)
  I[170].Parent = I[169]
  I[171] = Instance.new("Part"); I[171].Name = "Late0"
  I[171]:SetAttribute("SimPath", "Late0")
  soft(I[171], "CFrame", CFrame.new(0, 1.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[171], "Size", Vector3.new(9, 2.4, 9))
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
  soft(I[172], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.21, 0.08), NumberSequenceKeypoint.new(0.7, 0.15, 0.06), NumberSequenceKeypoint.new(1, 0, 0)}))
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
  soft(I[173], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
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
  soft(I[176], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(0.4, 8.5, 0), NumberSequenceKeypoint.new(1, 12, 0)}))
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
  soft(I[177], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6, 0), NumberSequenceKeypoint.new(1, 8.5, 0)}))
  soft(I[177], "Speed", NumberRange.new(0.01, 0.01))
  I[177].Texture = tex(assets, "sim:glow_falloff")
  soft(I[177], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[177].Rate = 0
  I[177].Parent = I[175]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Star.T0" then I[19].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Star.T1" then I[19].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "P0.A" then I[41].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "P1.A" then I[41].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "P0.A" then I[42].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "P1.A" then I[42].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Mini0.T0" then I[96].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Mini0.T1" then I[96].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Mini1.T0" then I[106].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Mini1.T1" then I[106].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Mini2.T0" then I[116].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Mini2.T1" then I[116].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Mini3.T0" then I[126].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Mini3.T1" then I[126].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Mini4.T0" then I[136].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Mini4.T1" then I[136].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Mini5.T0" then I[146].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Mini5.T1" then I[146].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(16, 12.5, 25), Vector3.new(-2, 3.5, 0)); cam.FieldOfView = 55 end
  task.delay(0.0000, function() local x = find(h, "Warn_outer"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.0000, function() local x = find(h, "Warn_outer"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.512, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(12, 0.05, 12)}):Play() end)
  task.delay(0.0000, function() local x = find(h, "Warn_outer"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.725); local ang = math.rad(44.638 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.725 then c:Disconnect() end end) end)
  task.delay(0.0800, function() local x = find(h, "Warn_band"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.0800, function() local x = find(h, "Warn_band"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.512, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(11.16, 0.05, 11.16)}):Play() end)
  task.delay(0.0800, function() local x = find(h, "Warn_band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.645); local ang = math.rad(-62.553 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.645 then c:Disconnect() end end) end)
  task.delay(0.0800, function() local x = find(h, "Pull.Motes"); if not x then return end; x.Rate = 41.41 end)
  task.delay(0.0800, function() local x = find(h, "Pull.Motes"); if not x then return end; x.Enabled = true task.delay(1.2675, function() local x = find(h, "Pull.Motes"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.1600, function() local x = find(h, "Warn_inner"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.1600, function() local x = find(h, "Warn_inner"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.512, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(10.32, 0.05, 10.32)}):Play() end)
  task.delay(0.1600, function() local x = find(h, "Warn_inner"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.565); local ang = math.rad(44.728 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.565 then c:Disconnect() end end) end)
  task.delay(0.2400, function() local x = find(h, "Warn_core"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.2400, function() local x = find(h, "Warn_core"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.512, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(9.48, 0.05, 9.48)}):Play() end)
  task.delay(0.2400, function() local x = find(h, "Warn_core"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.485); local ang = math.rad(-62.694 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.485 then c:Disconnect() end end) end)
  task.delay(0.2400, function() local x = find(h, "Star"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.2400, function() local x = find(h, "Star.A.Halo"); if not x then return end; x.Rate = 22.59 end)
  task.delay(0.2400, function() local x = find(h, "Star.A.Halo"); if not x then return end; x.Enabled = true task.delay(1.04, function() local x = find(h, "Star.A.Halo"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.2400, function() local x = find(h, "Star.A.Flare"); if not x then return end; x.Rate = 24 end)
  task.delay(0.2400, function() local x = find(h, "Star.A.Flare"); if not x then return end; x.Enabled = true task.delay(1.04, function() local x = find(h, "Star.A.Flare"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.2400, function() local x = find(h, "StarGlow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(0.7200, function() local x = find(h, "Star.A.Flame"); if not x then return end; x.Rate = 112.93 end)
  task.delay(0.7200, function() local x = find(h, "Star.A.Flame"); if not x then return end; x.Enabled = true task.delay(0.56, function() local x = find(h, "Star.A.Flame"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.7200, function() local x = find(h, "Star.A.Spill"); if not x then return end; x.Rate = 52.7 end)
  task.delay(0.7200, function() local x = find(h, "Star.A.Spill"); if not x then return end; x.Enabled = true task.delay(0.56, function() local x = find(h, "Star.A.Spill"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.7200, function() local x = find(h, "Star.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.7200, function() local x = find(h, "Star"); local P = {Vector3.new(-11, 17, -6), Vector3.new(0, 1, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.56, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 0, -1, 0, 1, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.7200, function() local x = find(h, "StarGlow"); local P = {Vector3.new(-11, 17, -6), Vector3.new(0, 1, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.56, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 0, -1, 0, 1, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9920, function() local x = find(h, "Mini0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9920, function() local x = find(h, "Mini0"); local P = {Vector3.new(-20, 17, -1), Vector3.new(-13, 0.6, 3)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.423, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 0, -1, 0, 1, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9920, function() local x = find(h, "Mini0Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(0.9920, function() local x = find(h, "Mini0Glow"); local P = {Vector3.new(-20, 17, -1), Vector3.new(-13, 0.6, 3)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.423, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 0, -1, 0, 1, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.1520, function() local x = find(h, "Mini1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1520, function() local x = find(h, "Mini1"); local P = {Vector3.new(4, 17, -11), Vector3.new(11, 0.6, -7)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.398, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 0, -1, 0, 1, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.1520, function() local x = find(h, "Mini1Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(1.1520, function() local x = find(h, "Mini1Glow"); local P = {Vector3.new(4, 17, -11), Vector3.new(11, 0.6, -7)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.398, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 0, -1, 0, 1, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.2800, function() local x = find(h, "Warn_outer"); TweenService:Create(x, TweenInfo.new(0.41, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.2800, function() local x = find(h, "Warn_outer"); TweenService:Create(x, TweenInfo.new(0.41, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(15, 0.05, 15)}):Play() end)
  task.delay(1.2800, function() local x = find(h, "Warn_band"); TweenService:Create(x, TweenInfo.new(0.41, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.2800, function() local x = find(h, "Warn_band"); TweenService:Create(x, TweenInfo.new(0.41, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(13.95, 0.05, 13.95)}):Play() end)
  task.delay(1.2800, function() local x = find(h, "Warn_inner"); TweenService:Create(x, TweenInfo.new(0.41, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.2800, function() local x = find(h, "Warn_inner"); TweenService:Create(x, TweenInfo.new(0.41, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(12.9, 0.05, 12.9)}):Play() end)
  task.delay(1.2800, function() local x = find(h, "Warn_core"); TweenService:Create(x, TweenInfo.new(0.41, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.2800, function() local x = find(h, "Warn_core"); TweenService:Create(x, TweenInfo.new(0.41, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(11.85, 0.05, 11.85)}):Play() end)
  task.delay(1.2800, function() local x = find(h, "Star.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.2800, function() local x = find(h, "Star"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.2800, function() local x = find(h, "StarGlow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.2800, function() local x = find(h, "Hit.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2800, function() local x = find(h, "Hit.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2800, function() local x = find(h, "Hit.A.Shadow"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2800, function() local x = find(h, "Hit.Flames"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2800, function() local x = find(h, "Hit.Stars"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2800, function() local x = find(h, "Hit.Streaks"); if x then if x:IsA("ParticleEmitter") then x:Emit(34) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2800, function() local x = find(h, "Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2800, function() local x = find(h, "Dust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2800, function() local x = find(h, "Pillar"); if not x then return end; x.Enabled = true end)
  task.delay(1.2800, function() local x = find(h, "Pillar"); x.Width0 = 0.4; TweenService:Create(x, TweenInfo.new(0.0945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 7}):Play() end)
  task.delay(1.2800, function() local x = find(h, "PillarCore"); if not x then return end; x.Enabled = true end)
  task.delay(1.2800, function() local x = find(h, "PillarCore"); x.Width0 = 0.4; TweenService:Create(x, TweenInfo.new(0.0945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 2.2}):Play() end)
  task.delay(1.2800, function() local x = find(h, "Crater"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2800, function() local x = find(h, "Crater"); x.Size = Vector3.new(8.9666, 0.05, 9.3151); TweenService:Create(x, TweenInfo.new(0.243, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(14.9443, 3.1092, 15.5252)}):Play() end)
  task.delay(1.2800, function() local x = find(h, "Crater"); TweenService:Create(x, TweenInfo.new(0.243, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.0616, 0.6494, 0.0394, -0.8387, 0, -0.5446, 0, 1, 0, 0.5446, 0, -0.8387) or CFrame.new(0.0616, 0.6494, 0.0394, -0.8387, 0, -0.5446, 0, 1, 0, 0.5446, 0, -0.8387)}):Play() end)
  task.delay(1.2800, function() local x = find(h, "Chunk0"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2800, function() toss(h, "Chunk0", Vector3.new(-6.99, 41.89, -15.78), Vector3.new(4.564, -5.253, -3.864)) end)
  task.delay(1.2800, function() local x = find(h, "Chunk1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2800, function() toss(h, "Chunk1", Vector3.new(-28.64, 46.28, -11.03), Vector3.new(1.940, -1.782, 0.667)) end)
  task.delay(1.2800, function() local x = find(h, "Chunk2"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2800, function() toss(h, "Chunk2", Vector3.new(19.36, 44.71, -6.42), Vector3.new(5.238, 3.204, -2.961)) end)
  task.delay(1.2800, function() local x = find(h, "Chunk3"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2800, function() toss(h, "Chunk3", Vector3.new(15.26, 46.64, 15.35), Vector3.new(1.116, -0.611, 4.747)) end)
  task.delay(1.2800, function() local x = find(h, "Chunk4"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2800, function() toss(h, "Chunk4", Vector3.new(14.31, 34.71, -8.03), Vector3.new(-5.346, -6.158, 3.745)) end)
  task.delay(1.2800, function() local x = find(h, "Chunk5"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2800, function() toss(h, "Chunk5", Vector3.new(-23.1, 54.76, -4.17), Vector3.new(6.391, -4.874, -4.521)) end)
  task.delay(1.2800, function() local x = find(h, "Chunk6"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2800, function() toss(h, "Chunk6", Vector3.new(23.53, 48.93, -9.23), Vector3.new(-6.227, 5.579, 3.909)) end)
  task.delay(1.2800, function() local x = find(h, "Chunk7"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2800, function() toss(h, "Chunk7", Vector3.new(-14.31, 34.24, -9.09), Vector3.new(-5.565, -1.904, -6.625)) end)
  task.delay(1.2800, function() local x = find(h, "Chunk8"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2800, function() toss(h, "Chunk8", Vector3.new(-1.78, 39.59, -17.46), Vector3.new(-3.285, 4.592, -4.727)) end)
  task.delay(1.2800, function() local x = find(h, "Chunk9"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2800, function() toss(h, "Chunk9", Vector3.new(-22.55, 51.61, -1.58), Vector3.new(0.455, 3.896, -2.378)) end)
  task.delay(1.2800, function() local x = find(h, "Chunk10"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2800, function() toss(h, "Chunk10", Vector3.new(-2.99, 37.26, 16.23), Vector3.new(2.688, 6.374, -0.737)) end)
  task.delay(1.2800, function() local x = find(h, "Chunk11"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2800, function() toss(h, "Chunk11", Vector3.new(20.76, 52.39, 13.25), Vector3.new(-5.798, 2.242, 5.722)) end)
  task.delay(1.2800, function() local x = find(h, "Chunk12"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2800, function() toss(h, "Chunk12", Vector3.new(9.53, 33.56, 27.44), Vector3.new(-4.871, 5.653, 4.280)) end)
  task.delay(1.2800, function() local x = find(h, "Chunk13"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2800, function() toss(h, "Chunk13", Vector3.new(5.45, 54.41, -32.35), Vector3.new(4.554, -4.035, -3.465)) end)
  task.delay(1.2800, function() local x = find(h, "Chunk14"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2800, function() toss(h, "Chunk14", Vector3.new(13.34, 44.05, 19.44), Vector3.new(0.444, 0.328, -6.720)) end)
  task.delay(1.2800, function() local x = find(h, "Chunk15"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2800, function() toss(h, "Chunk15", Vector3.new(10.28, 45.69, -28.31), Vector3.new(-3.512, -3.115, 3.801)) end)
  task.delay(1.2800, function() local x = find(h, "Chunk16"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2800, function() toss(h, "Chunk16", Vector3.new(5.11, 49.58, -24.07), Vector3.new(5.257, 6.174, -3.357)) end)
  task.delay(1.2800, function() local x = find(h, "Chunk17"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2800, function() toss(h, "Chunk17", Vector3.new(31.42, 50.05, 6.8), Vector3.new(2.238, -4.985, 5.345)) end)
  task.delay(1.2800, function() local x = find(h, "Chunk0.Tail"); if not x then return end; x.Rate = 25.6 end)
  task.delay(1.2800, function() local x = find(h, "Chunk0.Tail"); if not x then return end; x.Enabled = true task.delay(1.2325, function() local x = find(h, "Chunk0.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.2800, function() local x = find(h, "Chunk2.Tail"); if not x then return end; x.Rate = 25.6 end)
  task.delay(1.2800, function() local x = find(h, "Chunk2.Tail"); if not x then return end; x.Enabled = true task.delay(1.2325, function() local x = find(h, "Chunk2.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.2800, function() local x = find(h, "Chunk4.Tail"); if not x then return end; x.Rate = 25.6 end)
  task.delay(1.2800, function() local x = find(h, "Chunk4.Tail"); if not x then return end; x.Enabled = true task.delay(1.2325, function() local x = find(h, "Chunk4.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.2800, function() local x = find(h, "Chunk6.Tail"); if not x then return end; x.Rate = 25.6 end)
  task.delay(1.2800, function() local x = find(h, "Chunk6.Tail"); if not x then return end; x.Enabled = true task.delay(1.2325, function() local x = find(h, "Chunk6.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.2800, function() local x = find(h, "Chunk8.Tail"); if not x then return end; x.Rate = 25.6 end)
  task.delay(1.2800, function() local x = find(h, "Chunk8.Tail"); if not x then return end; x.Enabled = true task.delay(1.2325, function() local x = find(h, "Chunk8.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.2800, function() local x = find(h, "Chunk10.Tail"); if not x then return end; x.Rate = 25.6 end)
  task.delay(1.2800, function() local x = find(h, "Chunk10.Tail"); if not x then return end; x.Enabled = true task.delay(1.2325, function() local x = find(h, "Chunk10.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.2800, function() local x = find(h, "Chunk12.Tail"); if not x then return end; x.Rate = 25.6 end)
  task.delay(1.2800, function() local x = find(h, "Chunk12.Tail"); if not x then return end; x.Enabled = true task.delay(1.2325, function() local x = find(h, "Chunk12.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.2800, function() local x = find(h, "Chunk14.Tail"); if not x then return end; x.Rate = 25.6 end)
  task.delay(1.2800, function() local x = find(h, "Chunk14.Tail"); if not x then return end; x.Enabled = true task.delay(1.2325, function() local x = find(h, "Chunk14.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.2800, function() local x = find(h, "Chunk16.Tail"); if not x then return end; x.Rate = 25.6 end)
  task.delay(1.2800, function() local x = find(h, "Chunk16.Tail"); if not x then return end; x.Enabled = true task.delay(1.2325, function() local x = find(h, "Chunk16.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.2800, function() local x = find(h, "Dome"); if not x then return end; x.Transparency = 0.1 end)
  task.delay(1.2800, function() local x = find(h, "Dome"); TweenService:Create(x, TweenInfo.new(0.7075, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(26, 11, 26)}):Play() end)
  task.delay(1.2800, function() local x = find(h, "Shell"); if not x then return end; x.Transparency = 0.45 end)
  task.delay(1.2800, function() local x = find(h, "Shell"); TweenService:Create(x, TweenInfo.new(0.62, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(23, 10, 23)}):Play() end)
  task.delay(1.2800, function() local x = find(h, "Shell"); TweenService:Create(x, TweenInfo.new(0.62, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.2800, function() local x = find(h, "Cracks"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(1.2800, function() local x = find(h, "Glow"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(1.2800, function() local x = find(h, "Pool.A.Glow"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2800, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 1.6 end)
  task.delay(1.2800, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.3 end)
  task.delay(1.2800, function() if h.screen == false then return end; camfx("shake", {amp = 0.55, freq = 24, time = 0.56}) end)
  task.delay(1.3250, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(1.3300, function() local x = find(h, "Late0Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3475, function() local x = find(h, "Rim.Fire"); if not x then return end; x.Rate = 71.53 end)
  task.delay(1.3475, function() local x = find(h, "Rim.Fire"); if not x then return end; x.Enabled = true task.delay(2.6525, function() local x = find(h, "Rim.Fire"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.3880, function() local x = find(h, "Floor.A.Ring2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3880, function() local x = find(h, "Rim2.Fire"); if not x then return end; x.Rate = 45.17 end)
  task.delay(1.3880, function() local x = find(h, "Rim2.Fire"); if not x then return end; x.Enabled = true task.delay(2.402, function() local x = find(h, "Rim2.Fire"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.4000, function() local x = find(h, "Late0.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4150, function() local x = find(h, "Fire.Up"); if not x then return end; x.Rate = 15.06 end)
  task.delay(1.4150, function() local x = find(h, "Fire.Up"); if not x then return end; x.Enabled = true task.delay(2.41, function() local x = find(h, "Fire.Up"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.4150, function() local x = find(h, "Pillar"); TweenService:Create(x, TweenInfo.new(0.5725, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.4150, function() local x = find(h, "Pillar"); TweenService:Create(x, TweenInfo.new(0.5725, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.4150, function() local x = find(h, "PillarCore"); TweenService:Create(x, TweenInfo.new(0.5725, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.4150, function() local x = find(h, "PillarCore"); TweenService:Create(x, TweenInfo.new(0.5725, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.4150, function() local x = find(h, "Mini0"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.4150, function() local x = find(h, "Mini0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.4150, function() local x = find(h, "MiniHit0.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4150, function() local x = find(h, "MiniHit0.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4150, function() local x = find(h, "MiniHit0.A.Bits"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4150, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(3.81, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Brightness = 0}):Play() end)
  task.delay(1.4400, function() local x = find(h, "Late0Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4420, function() local x = find(h, "Dome"); TweenService:Create(x, TweenInfo.new(0.5805, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.5500, function() local x = find(h, "Mini1"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.5500, function() local x = find(h, "Mini1Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.5500, function() local x = find(h, "MiniHit1.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.5500, function() local x = find(h, "MiniHit1.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.5500, function() local x = find(h, "MiniHit1.A.Bits"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.5500, function() local x = find(h, "Heart.A.Core"); if not x then return end; x.Rate = 6.02 end)
  task.delay(1.5500, function() local x = find(h, "Heart.A.Core"); if not x then return end; x.Enabled = true task.delay(2.1, function() local x = find(h, "Heart.A.Core"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.6300, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(1.6300, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.6375, function() local x = find(h, "Embers.Up"); if not x then return end; x.Rate = 30.12 end)
  task.delay(1.6375, function() local x = find(h, "Embers.Up"); if not x then return end; x.Enabled = true task.delay(2.975, function() local x = find(h, "Embers.Up"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.6900, function() local x = find(h, "Mini2"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.6900, function() local x = find(h, "Mini2"); local P = {Vector3.new(1, 17, 5), Vector3.new(8, 0.6, 9)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.49, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 0, -1, 0, 1, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.6900, function() local x = find(h, "Mini2Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(1.6900, function() local x = find(h, "Mini2Glow"); local P = {Vector3.new(1, 17, 5), Vector3.new(8, 0.6, 9)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.49, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 0, -1, 0, 1, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9350, function() local x = find(h, "Mini3"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9350, function() local x = find(h, "Mini3"); local P = {Vector3.new(-16, 17, -14), Vector3.new(-9, 0.6, -10)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.49, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 0, -1, 0, 1, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9350, function() local x = find(h, "Mini3Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(1.9350, function() local x = find(h, "Mini3Glow"); local P = {Vector3.new(-16, 17, -14), Vector3.new(-9, 0.6, -10)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.49, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 0, -1, 0, 1, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0050, function() local x = find(h, "Pillar"); if not x then return end; x.Enabled = false end)
  task.delay(2.0050, function() local x = find(h, "PillarCore"); if not x then return end; x.Enabled = false end)
  task.delay(2.1800, function() local x = find(h, "Mini2"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.1800, function() local x = find(h, "Mini2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.1800, function() local x = find(h, "MiniHit2.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1800, function() local x = find(h, "MiniHit2.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1800, function() local x = find(h, "MiniHit2.A.Bits"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2150, function() local x = find(h, "Mini4"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2150, function() local x = find(h, "Mini4"); local P = {Vector3.new(8, 17, -1), Vector3.new(15, 0.6, 3)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.49, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 0, -1, 0, 1, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2150, function() local x = find(h, "Mini4Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(2.2150, function() local x = find(h, "Mini4Glow"); local P = {Vector3.new(8, 17, -1), Vector3.new(15, 0.6, 3)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.49, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 0, -1, 0, 1, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4250, function() local x = find(h, "Mini3"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4250, function() local x = find(h, "Mini3Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4250, function() local x = find(h, "MiniHit3.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4250, function() local x = find(h, "MiniHit3.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4250, function() local x = find(h, "MiniHit3.A.Bits"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4600, function() local x = find(h, "Mini5"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4600, function() local x = find(h, "Mini5"); local P = {Vector3.new(-13, 17, 7), Vector3.new(-6, 0.6, 11)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.49, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 0, -1, 0, 1, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4600, function() local x = find(h, "Mini5Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(2.4600, function() local x = find(h, "Mini5Glow"); local P = {Vector3.new(-13, 17, 7), Vector3.new(-6, 0.6, 11)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.49, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 0, -1, 0, 1, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.7050, function() local x = find(h, "Mini4"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.7050, function() local x = find(h, "Mini4Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.7050, function() local x = find(h, "MiniHit4.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7050, function() local x = find(h, "MiniHit4.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7050, function() local x = find(h, "MiniHit4.A.Bits"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9500, function() local x = find(h, "Mini5"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.9500, function() local x = find(h, "Mini5Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.9500, function() local x = find(h, "MiniHit5.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9500, function() local x = find(h, "MiniHit5.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9500, function() local x = find(h, "MiniHit5.A.Bits"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.9125, function() local x = find(h, "Crater"); TweenService:Create(x, TweenInfo.new(2.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.0616, -3.0816, 0.0394, -0.8387, 0, -0.5446, 0, 1, 0, 0.5446, 0, -0.8387) or CFrame.new(0.0616, -3.0816, 0.0394, -0.8387, 0, -0.5446, 0, 1, 0, 0.5446, 0, -0.8387)}):Play() end)
  task.delay(3.9286, function() local x = find(h, "Chunk8"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1365, 0.1079, 0.128)}):Play() end)
  task.delay(3.9564, function() local x = find(h, "Chunk1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.2146, 0.0729, 0.1958)}):Play() end)
  task.delay(4.0030, function() local x = find(h, "Chunk4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1422, 0.0689, 0.0871)}):Play() end)
  task.delay(4.0149, function() local x = find(h, "Chunk12"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1241, 0.1071, 0.1022)}):Play() end)
  task.delay(4.0686, function() local x = find(h, "Chunk9"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1916, 0.0929, 0.1174)}):Play() end)
  task.delay(4.0749, function() local x = find(h, "Chunk5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0782, 0.1004, 0.1105)}):Play() end)
  task.delay(4.1176, function() local x = find(h, "Chunk13"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1556, 0.1231, 0.1459)}):Play() end)
  task.delay(4.2205, function() local x = find(h, "Chunk14"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1181, 0.0572, 0.0723)}):Play() end)
  task.delay(4.2679, function() local x = find(h, "Chunk15"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0738, 0.0948, 0.1043)}):Play() end)
  task.delay(4.3041, function() local x = find(h, "Chunk16"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1698, 0.0577, 0.1549)}):Play() end)
  task.delay(4.3500, function() local x = find(h, "Cracks"); TweenService:Create(x, TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.3500, function() local x = find(h, "Glow"); TweenService:Create(x, TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.3518, function() local x = find(h, "Chunk0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0834, 0.1071, 0.1178)}):Play() end)
  task.delay(4.4601, function() local x = find(h, "Chunk11"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.2193, 0.0745, 0.2)}):Play() end)
  task.delay(4.5245, function() local x = find(h, "Chunk7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1277, 0.1102, 0.1052)}):Play() end)
  task.delay(4.5247, function() local x = find(h, "Chunk6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1316, 0.0447, 0.1201)}):Play() end)
  task.delay(4.5684, function() local x = find(h, "Chunk10"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1166, 0.1498, 0.1647)}):Play() end)
  task.delay(4.5738, function() local x = find(h, "Chunk3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0918, 0.0726, 0.0861)}):Play() end)
  task.delay(4.5898, function() local x = find(h, "Chunk17"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1387, 0.1197, 0.1142)}):Play() end)
  task.delay(4.5987, function() local x = find(h, "Chunk2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0722, 0.0623, 0.0594)}):Play() end)
  task.delay(5.8375, function() local x = find(h, "Chunk0"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8375, function() local x = find(h, "Chunk1"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8375, function() local x = find(h, "Chunk2"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8375, function() local x = find(h, "Chunk3"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8375, function() local x = find(h, "Chunk4"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8375, function() local x = find(h, "Chunk5"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8375, function() local x = find(h, "Chunk6"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8375, function() local x = find(h, "Chunk7"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8375, function() local x = find(h, "Chunk8"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8375, function() local x = find(h, "Chunk9"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8375, function() local x = find(h, "Chunk10"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8375, function() local x = find(h, "Chunk11"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8375, function() local x = find(h, "Chunk12"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8375, function() local x = find(h, "Chunk13"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8375, function() local x = find(h, "Chunk14"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8375, function() local x = find(h, "Chunk15"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8375, function() local x = find(h, "Chunk16"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8375, function() local x = find(h, "Chunk17"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0125, function() local x = find(h, "Crater"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.10 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M