-- EvolveEggToBaby: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "EvolveEggToBaby", DURATION = 5.595}
M.NEEDS = {textures = {"sim:beam_energy__vt", "sim:beam_paint__vt", "sim:bolt_2x2", "sim:crack_glow", "sim:crack_glow__em", "sim:fire_cel_4x4", "sim:glow_falloff", "sim:glow_falloff__em", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:of_clang_2x2", "sim:of_clock_gear", "sim:of_clock_gear__em", "sim:of_clock_ring", "sim:of_clock_ring__em", "sim:of_egg_color", "sim:ring_paint_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle", "sim:stone_cel", "sim:stone_cel__em"}, meshes = {"sim:dome", "sim:of_band", "sim:of_bolt", "sim:of_egg_top", "sim:of_gear_a", "sim:of_gear_b", "sim:of_hoop", "sim:plane", "sim:rock_0", "sim:rock_1", "sim:rock_2", "sim:rock_3", "sim:rock_4"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[EvolveEggToBaby] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[EvolveEggToBaby] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[EvolveEggToBaby] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[EvolveEggToBaby] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[EvolveEggToBaby] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  I[1] = meshPart(assets, "sim:plane"); I[1].Name = "Dial0"
  I[1]:SetAttribute("SimPath", "Dial0")
  soft(I[1], "CFrame", CFrame.new(0, 0.34, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[1], "Color", Color3.new(1, 1, 1))
  soft(I[1], "Material", Enum.Material.SmoothPlastic)
  soft(I[1], "Transparency", 1)
  pcall(function() I[1].DoubleSided = true end)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("SurfaceAppearance"); I[2].Name = "Look"
  I[2]:SetAttribute("SimPath", "Dial0.Look")
  soft(I[2], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[2], "Color", Color3.new(1, 0.62, 0.12))
  I[2].ColorMap = tex(assets, "sim:of_clock_ring")
  emissiveMask(I[2], tex(assets, "sim:of_clock_ring__em"))
  soft(I[2], "EmissiveStrength", 2.6)
  soft(I[2], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[2].Parent = I[1]
  I[3] = meshPart(assets, "sim:plane"); I[3].Name = "Dial1"
  I[3]:SetAttribute("SimPath", "Dial1")
  soft(I[3], "CFrame", CFrame.new(0, 0.37, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[3], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[3], "Color", Color3.new(1, 1, 1))
  soft(I[3], "Material", Enum.Material.SmoothPlastic)
  soft(I[3], "Transparency", 1)
  pcall(function() I[3].DoubleSided = true end)
  I[3].Anchored = true; I[3].CanCollide = false; I[3].CanQuery = false; I[3].CanTouch = false; I[3].CastShadow = false
  I[3].Parent = folder
  I[4] = Instance.new("SurfaceAppearance"); I[4].Name = "Look"
  I[4]:SetAttribute("SimPath", "Dial1.Look")
  soft(I[4], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[4], "Color", Color3.new(0.12, 0.8, 0.72))
  I[4].ColorMap = tex(assets, "sim:of_clock_gear")
  emissiveMask(I[4], tex(assets, "sim:of_clock_gear__em"))
  soft(I[4], "EmissiveStrength", 2.6)
  soft(I[4], "EmissiveTint", Color3.new(0.12, 0.8, 0.72))
  I[4].Parent = I[3]
  I[5] = meshPart(assets, "sim:plane"); I[5].Name = "Dial2"
  I[5]:SetAttribute("SimPath", "Dial2")
  soft(I[5], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[5], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[5], "Color", Color3.new(1, 1, 1))
  soft(I[5], "Material", Enum.Material.SmoothPlastic)
  soft(I[5], "Transparency", 1)
  pcall(function() I[5].DoubleSided = true end)
  I[5].Anchored = true; I[5].CanCollide = false; I[5].CanQuery = false; I[5].CanTouch = false; I[5].CastShadow = false
  I[5].Parent = folder
  I[6] = Instance.new("SurfaceAppearance"); I[6].Name = "Look"
  I[6]:SetAttribute("SimPath", "Dial2.Look")
  soft(I[6], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[6], "Color", Color3.new(1, 0.62, 0.12))
  I[6].ColorMap = tex(assets, "sim:of_clock_gear")
  emissiveMask(I[6], tex(assets, "sim:of_clock_gear__em"))
  soft(I[6], "EmissiveStrength", 2.6)
  soft(I[6], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[6].Parent = I[5]
  I[7] = meshPart(assets, "sim:plane"); I[7].Name = "Roof0"
  I[7]:SetAttribute("SimPath", "Roof0")
  soft(I[7], "CFrame", CFrame.new(0, 6.2, 0, 1, 0, 0, 0, -1, 0, 0, 0, -1))
  soft(I[7], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[7], "Color", Color3.new(1, 1, 1))
  soft(I[7], "Material", Enum.Material.SmoothPlastic)
  soft(I[7], "Transparency", 1)
  pcall(function() I[7].DoubleSided = true end)
  I[7].Anchored = true; I[7].CanCollide = false; I[7].CanQuery = false; I[7].CanTouch = false; I[7].CastShadow = false
  I[7].Parent = folder
  I[8] = Instance.new("SurfaceAppearance"); I[8].Name = "Look"
  I[8]:SetAttribute("SimPath", "Roof0.Look")
  soft(I[8], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[8], "Color", Color3.new(1, 0.62, 0.12))
  I[8].ColorMap = tex(assets, "sim:of_clock_ring")
  emissiveMask(I[8], tex(assets, "sim:of_clock_ring__em"))
  soft(I[8], "EmissiveStrength", 2.6)
  soft(I[8], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[8].Parent = I[7]
  I[9] = meshPart(assets, "sim:plane"); I[9].Name = "Roof1"
  I[9]:SetAttribute("SimPath", "Roof1")
  soft(I[9], "CFrame", CFrame.new(0, 6.23, 0, 1, 0, 0, 0, -1, 0, 0, 0, -1))
  soft(I[9], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[9], "Color", Color3.new(1, 1, 1))
  soft(I[9], "Material", Enum.Material.SmoothPlastic)
  soft(I[9], "Transparency", 1)
  pcall(function() I[9].DoubleSided = true end)
  I[9].Anchored = true; I[9].CanCollide = false; I[9].CanQuery = false; I[9].CanTouch = false; I[9].CastShadow = false
  I[9].Parent = folder
  I[10] = Instance.new("SurfaceAppearance"); I[10].Name = "Look"
  I[10]:SetAttribute("SimPath", "Roof1.Look")
  soft(I[10], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[10], "Color", Color3.new(0.12, 0.8, 0.72))
  I[10].ColorMap = tex(assets, "sim:of_clock_gear")
  emissiveMask(I[10], tex(assets, "sim:of_clock_gear__em"))
  soft(I[10], "EmissiveStrength", 2.6)
  soft(I[10], "EmissiveTint", Color3.new(0.12, 0.8, 0.72))
  I[10].Parent = I[9]
  I[11] = meshPart(assets, "sim:plane"); I[11].Name = "Roof2"
  I[11]:SetAttribute("SimPath", "Roof2")
  soft(I[11], "CFrame", CFrame.new(0, 6.26, 0, 1, 0, 0, 0, -1, 0, 0, 0, -1))
  soft(I[11], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[11], "Color", Color3.new(1, 1, 1))
  soft(I[11], "Material", Enum.Material.SmoothPlastic)
  soft(I[11], "Transparency", 1)
  pcall(function() I[11].DoubleSided = true end)
  I[11].Anchored = true; I[11].CanCollide = false; I[11].CanQuery = false; I[11].CanTouch = false; I[11].CastShadow = false
  I[11].Parent = folder
  I[12] = Instance.new("SurfaceAppearance"); I[12].Name = "Look"
  I[12]:SetAttribute("SimPath", "Roof2.Look")
  soft(I[12], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[12], "Color", Color3.new(1, 0.62, 0.12))
  I[12].ColorMap = tex(assets, "sim:of_clock_gear")
  emissiveMask(I[12], tex(assets, "sim:of_clock_gear__em"))
  soft(I[12], "EmissiveStrength", 2.6)
  soft(I[12], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[12].Parent = I[11]
  I[13] = meshPart(assets, "sim:of_hoop"); I[13].Name = "Power0"
  I[13]:SetAttribute("SimPath", "Power0")
  soft(I[13], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[13], "Size", Vector3.new(7.344, 0.1, 7.344))
  soft(I[13], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[13], "Material", Enum.Material.Neon)
  soft(I[13], "Transparency", 1)
  pcall(function() I[13].DoubleSided = true end)
  I[13].Anchored = true; I[13].CanCollide = false; I[13].CanQuery = false; I[13].CanTouch = false; I[13].CastShadow = false
  I[13].Parent = folder
  I[14] = Instance.new("Part"); I[14].Name = "Power0On"
  I[14]:SetAttribute("SimPath", "Power0On")
  soft(I[14], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[14], "Size", Vector3.new(4.32, 0.1, 4.32))
  soft(I[14], "Transparency", 1)
  I[14].Anchored = true; I[14].CanCollide = false; I[14].CanQuery = false; I[14].CanTouch = false; I[14].CastShadow = false
  I[14].Parent = folder
  I[15] = Instance.new("ParticleEmitter"); I[15].Name = "Spit"
  I[15]:SetAttribute("SimPath", "Power0On.Spit")
  soft(I[15], "Brightness", 4)
  soft(I[15], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[15], "Drag", 2.951)
  soft(I[15], "Enabled", true)
  soft(I[15], "Lifetime", NumberRange.new(0.21, 0.45))
  soft(I[15], "LightEmission", 1)
  soft(I[15], "LightInfluence", 0)
  soft(I[15], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[15], "Rate", 0)
  soft(I[15], "Rotation", NumberRange.new(90, 90))
  soft(I[15], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[15], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[15], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[15], "Speed", NumberRange.new(7.3779, 17.7069))
  soft(I[15], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[15].Texture = tex(assets, "sim:spark_needle")
  I[15].Rate = 0
  I[15].Parent = I[14]
  I[16] = Instance.new("Part"); I[16].Name = "Click0"
  I[16]:SetAttribute("SimPath", "Click0")
  soft(I[16], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[16], "Size", Vector3.new(0.84, 0.1, 0.84))
  soft(I[16], "Transparency", 1)
  I[16].Anchored = true; I[16].CanCollide = false; I[16].CanQuery = false; I[16].CanTouch = false; I[16].CastShadow = false
  I[16].Parent = folder
  I[17] = Instance.new("Attachment"); I[17].Name = "A"
  I[17]:SetAttribute("SimPath", "Click0.A")
  soft(I[17], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[17].Parent = I[16]
  I[18] = Instance.new("ParticleEmitter"); I[18].Name = "Ring0"
  I[18]:SetAttribute("SimPath", "Click0.A.Ring0")
  soft(I[18], "Brightness", 5)
  soft(I[18], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[18], "Enabled", true)
  soft(I[18], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[18], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[18], "FlipbookBlendFrames", false)
  soft(I[18], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[18], "LightEmission", 0.2)
  soft(I[18], "LightInfluence", 0)
  soft(I[18], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[18], "Rate", 0)
  soft(I[18], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7, 0), NumberSequenceKeypoint.new(1, 3.5, 0)}))
  soft(I[18], "Speed", NumberRange.new(0.0074, 0.0074))
  I[18].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[18], "ZOffset", 0.3)
  I[18].Rate = 0
  I[18].Parent = I[17]
  I[19] = Instance.new("ParticleEmitter"); I[19].Name = "Race"
  I[19]:SetAttribute("SimPath", "Click0.Race")
  soft(I[19], "Brightness", 4)
  soft(I[19], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[19], "Drag", 3.689)
  soft(I[19], "Enabled", true)
  soft(I[19], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[19], "LightEmission", 0.6)
  soft(I[19], "LightInfluence", 0)
  soft(I[19], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[19], "Rate", 0)
  soft(I[19], "Rotation", NumberRange.new(90, 90))
  soft(I[19], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[19], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[19], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.448, 0.168), NumberSequenceKeypoint.new(0.5, 0.336, 0.112), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[19], "Speed", NumberRange.new(6.1974, 13.6343))
  soft(I[19], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[19].Texture = tex(assets, "sim:spark_needle")
  I[19].Rate = 0
  I[19].Parent = I[16]
  I[20] = Instance.new("Part"); I[20].Name = "Click0Dust"
  I[20]:SetAttribute("SimPath", "Click0Dust")
  soft(I[20], "CFrame", CFrame.new(0, 1.78, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[20], "Size", Vector3.new(1.12, 0.5, 1.12))
  soft(I[20], "Transparency", 1)
  I[20].Anchored = true; I[20].CanCollide = false; I[20].CanQuery = false; I[20].CanTouch = false; I[20].CastShadow = false
  I[20].Parent = folder
  I[21] = Instance.new("ParticleEmitter"); I[21].Name = "Puffs"
  I[21]:SetAttribute("SimPath", "Click0Dust.Puffs")
  soft(I[21], "Brightness", 4)
  soft(I[21], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[21], "Drag", 2.213)
  soft(I[21], "Enabled", true)
  soft(I[21], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[21], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[21], "FlipbookBlendFrames", false)
  soft(I[21], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[21], "LightInfluence", 0.2)
  soft(I[21], "Rate", 0)
  soft(I[21], "Rotation", NumberRange.new(0, 360))
  soft(I[21], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[21], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[21], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.196, 0.056), NumberSequenceKeypoint.new(1, 0.532, 0.112)}))
  soft(I[21], "Speed", NumberRange.new(2.8921, 5.7843))
  I[21].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[21], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[21].Rate = 0
  I[21].Parent = I[20]
  I[22] = Instance.new("Part"); I[22].Name = "ClickL0"
  I[22]:SetAttribute("SimPath", "ClickL0")
  soft(I[22], "CFrame", CFrame.new(0, 0.5, -2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[22], "Size", Vector3.new(1, 1, 1))
  soft(I[22], "Transparency", 1)
  I[22].Anchored = true; I[22].CanCollide = false; I[22].CanQuery = false; I[22].CanTouch = false; I[22].CastShadow = false
  I[22].Parent = folder
  I[23] = Instance.new("PointLight"); I[23].Name = "L"
  I[23]:SetAttribute("SimPath", "ClickL0.L")
  soft(I[23], "Brightness", 0)
  soft(I[23], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[23], "Enabled", true)
  soft(I[23], "Range", 14)
  I[23].Parent = I[22]
  I[24] = meshPart(assets, "sim:of_hoop"); I[24].Name = "Power1"
  I[24]:SetAttribute("SimPath", "Power1")
  soft(I[24], "CFrame", CFrame.new(0, 1.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[24], "Size", Vector3.new(8.092, 0.1, 8.092))
  soft(I[24], "Color", Color3.new(0.12, 0.8, 0.72))
  soft(I[24], "Material", Enum.Material.Neon)
  soft(I[24], "Transparency", 1)
  pcall(function() I[24].DoubleSided = true end)
  I[24].Anchored = true; I[24].CanCollide = false; I[24].CanQuery = false; I[24].CanTouch = false; I[24].CastShadow = false
  I[24].Parent = folder
  I[25] = Instance.new("Part"); I[25].Name = "Power1On"
  I[25]:SetAttribute("SimPath", "Power1On")
  soft(I[25], "CFrame", CFrame.new(0, 1.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[25], "Size", Vector3.new(4.76, 0.1, 4.76))
  soft(I[25], "Transparency", 1)
  I[25].Anchored = true; I[25].CanCollide = false; I[25].CanQuery = false; I[25].CanTouch = false; I[25].CastShadow = false
  I[25].Parent = folder
  I[26] = Instance.new("ParticleEmitter"); I[26].Name = "Spit"
  I[26]:SetAttribute("SimPath", "Power1On.Spit")
  soft(I[26], "Brightness", 4)
  soft(I[26], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.8, 0.72))}))
  soft(I[26], "Drag", 2.951)
  soft(I[26], "Enabled", true)
  soft(I[26], "Lifetime", NumberRange.new(0.21, 0.45))
  soft(I[26], "LightEmission", 1)
  soft(I[26], "LightInfluence", 0)
  soft(I[26], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[26], "Rate", 0)
  soft(I[26], "Rotation", NumberRange.new(90, 90))
  soft(I[26], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[26], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[26], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[26], "Speed", NumberRange.new(7.3779, 17.7069))
  soft(I[26], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[26].Texture = tex(assets, "sim:spark_needle")
  I[26].Rate = 0
  I[26].Parent = I[25]
  I[27] = Instance.new("Part"); I[27].Name = "Click1"
  I[27]:SetAttribute("SimPath", "Click1")
  soft(I[27], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[27], "Size", Vector3.new(1.08, 0.1, 1.08))
  soft(I[27], "Transparency", 1)
  I[27].Anchored = true; I[27].CanCollide = false; I[27].CanQuery = false; I[27].CanTouch = false; I[27].CastShadow = false
  I[27].Parent = folder
  I[28] = Instance.new("Attachment"); I[28].Name = "A"
  I[28]:SetAttribute("SimPath", "Click1.A")
  soft(I[28], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[28].Parent = I[27]
  I[29] = Instance.new("ParticleEmitter"); I[29].Name = "Ring0"
  I[29]:SetAttribute("SimPath", "Click1.A.Ring0")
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
  soft(I[29], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[29], "Speed", NumberRange.new(0.0074, 0.0074))
  I[29].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[29], "ZOffset", 0.3)
  I[29].Rate = 0
  I[29].Parent = I[28]
  I[30] = Instance.new("ParticleEmitter"); I[30].Name = "Race"
  I[30]:SetAttribute("SimPath", "Click1.Race")
  soft(I[30], "Brightness", 4)
  soft(I[30], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[30], "Drag", 3.689)
  soft(I[30], "Enabled", true)
  soft(I[30], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[30], "LightEmission", 0.6)
  soft(I[30], "LightInfluence", 0)
  soft(I[30], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[30], "Rate", 0)
  soft(I[30], "Rotation", NumberRange.new(90, 90))
  soft(I[30], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[30], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[30], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.576, 0.216), NumberSequenceKeypoint.new(0.5, 0.432, 0.144), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[30], "Speed", NumberRange.new(7.9681, 17.5298))
  soft(I[30], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[30].Texture = tex(assets, "sim:spark_needle")
  I[30].Rate = 0
  I[30].Parent = I[27]
  I[31] = Instance.new("Part"); I[31].Name = "Click1Dust"
  I[31]:SetAttribute("SimPath", "Click1Dust")
  soft(I[31], "CFrame", CFrame.new(0, 1.86, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[31], "Size", Vector3.new(1.44, 0.5, 1.44))
  soft(I[31], "Transparency", 1)
  I[31].Anchored = true; I[31].CanCollide = false; I[31].CanQuery = false; I[31].CanTouch = false; I[31].CastShadow = false
  I[31].Parent = folder
  I[32] = Instance.new("ParticleEmitter"); I[32].Name = "Puffs"
  I[32]:SetAttribute("SimPath", "Click1Dust.Puffs")
  soft(I[32], "Brightness", 4)
  soft(I[32], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[32], "Drag", 2.213)
  soft(I[32], "Enabled", true)
  soft(I[32], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[32], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[32], "FlipbookBlendFrames", false)
  soft(I[32], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[32], "LightInfluence", 0.2)
  soft(I[32], "Rate", 0)
  soft(I[32], "Rotation", NumberRange.new(0, 360))
  soft(I[32], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[32], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[32], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.252, 0.072), NumberSequenceKeypoint.new(1, 0.684, 0.144)}))
  soft(I[32], "Speed", NumberRange.new(3.7185, 7.4369))
  I[32].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[32], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[32].Rate = 0
  I[32].Parent = I[31]
  I[33] = Instance.new("Part"); I[33].Name = "ClickL1"
  I[33]:SetAttribute("SimPath", "ClickL1")
  soft(I[33], "CFrame", CFrame.new(0, 1.25, -2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[33], "Size", Vector3.new(1, 1, 1))
  soft(I[33], "Transparency", 1)
  I[33].Anchored = true; I[33].CanCollide = false; I[33].CanQuery = false; I[33].CanTouch = false; I[33].CastShadow = false
  I[33].Parent = folder
  I[34] = Instance.new("PointLight"); I[34].Name = "L"
  I[34]:SetAttribute("SimPath", "ClickL1.L")
  soft(I[34], "Brightness", 0)
  soft(I[34], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[34], "Enabled", true)
  soft(I[34], "Range", 14)
  I[34].Parent = I[33]
  I[35] = meshPart(assets, "sim:of_hoop"); I[35].Name = "Power2"
  I[35]:SetAttribute("SimPath", "Power2")
  soft(I[35], "CFrame", CFrame.new(0, 2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[35], "Size", Vector3.new(8.84, 0.1, 8.84))
  soft(I[35], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[35], "Material", Enum.Material.Neon)
  soft(I[35], "Transparency", 1)
  pcall(function() I[35].DoubleSided = true end)
  I[35].Anchored = true; I[35].CanCollide = false; I[35].CanQuery = false; I[35].CanTouch = false; I[35].CastShadow = false
  I[35].Parent = folder
  I[36] = Instance.new("Part"); I[36].Name = "Power2On"
  I[36]:SetAttribute("SimPath", "Power2On")
  soft(I[36], "CFrame", CFrame.new(0, 2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[36], "Size", Vector3.new(5.2, 0.1, 5.2))
  soft(I[36], "Transparency", 1)
  I[36].Anchored = true; I[36].CanCollide = false; I[36].CanQuery = false; I[36].CanTouch = false; I[36].CastShadow = false
  I[36].Parent = folder
  I[37] = Instance.new("ParticleEmitter"); I[37].Name = "Spit"
  I[37]:SetAttribute("SimPath", "Power2On.Spit")
  soft(I[37], "Brightness", 4)
  soft(I[37], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[37], "Drag", 2.951)
  soft(I[37], "Enabled", true)
  soft(I[37], "Lifetime", NumberRange.new(0.21, 0.45))
  soft(I[37], "LightEmission", 1)
  soft(I[37], "LightInfluence", 0)
  soft(I[37], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[37], "Rate", 0)
  soft(I[37], "Rotation", NumberRange.new(90, 90))
  soft(I[37], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[37], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[37], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[37], "Speed", NumberRange.new(7.3779, 17.7069))
  soft(I[37], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[37].Texture = tex(assets, "sim:spark_needle")
  I[37].Rate = 0
  I[37].Parent = I[36]
  I[38] = Instance.new("Part"); I[38].Name = "Click2"
  I[38]:SetAttribute("SimPath", "Click2")
  soft(I[38], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[38], "Size", Vector3.new(1.32, 0.1, 1.32))
  soft(I[38], "Transparency", 1)
  I[38].Anchored = true; I[38].CanCollide = false; I[38].CanQuery = false; I[38].CanTouch = false; I[38].CastShadow = false
  I[38].Parent = folder
  I[39] = Instance.new("Attachment"); I[39].Name = "A"
  I[39]:SetAttribute("SimPath", "Click2.A")
  soft(I[39], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[39].Parent = I[38]
  I[40] = Instance.new("ParticleEmitter"); I[40].Name = "Ring0"
  I[40]:SetAttribute("SimPath", "Click2.A.Ring0")
  soft(I[40], "Brightness", 5)
  soft(I[40], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[40], "Enabled", true)
  soft(I[40], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[40], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[40], "FlipbookBlendFrames", false)
  soft(I[40], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[40], "LightEmission", 0.2)
  soft(I[40], "LightInfluence", 0)
  soft(I[40], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[40], "Rate", 0)
  soft(I[40], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.1, 0), NumberSequenceKeypoint.new(1, 5.5, 0)}))
  soft(I[40], "Speed", NumberRange.new(0.0074, 0.0074))
  I[40].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[40], "ZOffset", 0.3)
  I[40].Rate = 0
  I[40].Parent = I[39]
  I[41] = Instance.new("ParticleEmitter"); I[41].Name = "Race"
  I[41]:SetAttribute("SimPath", "Click2.Race")
  soft(I[41], "Brightness", 4)
  soft(I[41], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[41], "Drag", 3.689)
  soft(I[41], "Enabled", true)
  soft(I[41], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[41], "LightEmission", 0.6)
  soft(I[41], "LightInfluence", 0)
  soft(I[41], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[41], "Rate", 0)
  soft(I[41], "Rotation", NumberRange.new(90, 90))
  soft(I[41], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[41], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[41], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.704, 0.264), NumberSequenceKeypoint.new(0.5, 0.528, 0.176), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[41], "Speed", NumberRange.new(9.7388, 21.4254))
  soft(I[41], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[41].Texture = tex(assets, "sim:spark_needle")
  I[41].Rate = 0
  I[41].Parent = I[38]
  I[42] = Instance.new("Part"); I[42].Name = "Click2Dust"
  I[42]:SetAttribute("SimPath", "Click2Dust")
  soft(I[42], "CFrame", CFrame.new(0, 1.94, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[42], "Size", Vector3.new(1.76, 0.5, 1.76))
  soft(I[42], "Transparency", 1)
  I[42].Anchored = true; I[42].CanCollide = false; I[42].CanQuery = false; I[42].CanTouch = false; I[42].CastShadow = false
  I[42].Parent = folder
  I[43] = Instance.new("ParticleEmitter"); I[43].Name = "Puffs"
  I[43]:SetAttribute("SimPath", "Click2Dust.Puffs")
  soft(I[43], "Brightness", 4)
  soft(I[43], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[43], "Drag", 2.213)
  soft(I[43], "Enabled", true)
  soft(I[43], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[43], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[43], "FlipbookBlendFrames", false)
  soft(I[43], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[43], "LightInfluence", 0.2)
  soft(I[43], "Rate", 0)
  soft(I[43], "Rotation", NumberRange.new(0, 360))
  soft(I[43], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[43], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[43], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.308, 0.088), NumberSequenceKeypoint.new(1, 0.836, 0.176)}))
  soft(I[43], "Speed", NumberRange.new(4.5448, 9.0895))
  I[43].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[43], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[43].Rate = 0
  I[43].Parent = I[42]
  I[44] = Instance.new("Part"); I[44].Name = "ClickL2"
  I[44]:SetAttribute("SimPath", "ClickL2")
  soft(I[44], "CFrame", CFrame.new(0, 2, -2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[44], "Size", Vector3.new(1, 1, 1))
  soft(I[44], "Transparency", 1)
  I[44].Anchored = true; I[44].CanCollide = false; I[44].CanQuery = false; I[44].CanTouch = false; I[44].CastShadow = false
  I[44].Parent = folder
  I[45] = Instance.new("PointLight"); I[45].Name = "L"
  I[45]:SetAttribute("SimPath", "ClickL2.L")
  soft(I[45], "Brightness", 0)
  soft(I[45], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[45], "Enabled", true)
  soft(I[45], "Range", 14)
  I[45].Parent = I[44]
  I[46] = meshPart(assets, "sim:of_hoop"); I[46].Name = "Power3"
  I[46]:SetAttribute("SimPath", "Power3")
  soft(I[46], "CFrame", CFrame.new(0, 2.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[46], "Size", Vector3.new(8.092, 0.1, 8.092))
  soft(I[46], "Color", Color3.new(0.12, 0.8, 0.72))
  soft(I[46], "Material", Enum.Material.Neon)
  soft(I[46], "Transparency", 1)
  pcall(function() I[46].DoubleSided = true end)
  I[46].Anchored = true; I[46].CanCollide = false; I[46].CanQuery = false; I[46].CanTouch = false; I[46].CastShadow = false
  I[46].Parent = folder
  I[47] = Instance.new("Part"); I[47].Name = "Power3On"
  I[47]:SetAttribute("SimPath", "Power3On")
  soft(I[47], "CFrame", CFrame.new(0, 2.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[47], "Size", Vector3.new(4.76, 0.1, 4.76))
  soft(I[47], "Transparency", 1)
  I[47].Anchored = true; I[47].CanCollide = false; I[47].CanQuery = false; I[47].CanTouch = false; I[47].CastShadow = false
  I[47].Parent = folder
  I[48] = Instance.new("ParticleEmitter"); I[48].Name = "Spit"
  I[48]:SetAttribute("SimPath", "Power3On.Spit")
  soft(I[48], "Brightness", 4)
  soft(I[48], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.8, 0.72))}))
  soft(I[48], "Drag", 2.951)
  soft(I[48], "Enabled", true)
  soft(I[48], "Lifetime", NumberRange.new(0.21, 0.45))
  soft(I[48], "LightEmission", 1)
  soft(I[48], "LightInfluence", 0)
  soft(I[48], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[48], "Rate", 0)
  soft(I[48], "Rotation", NumberRange.new(90, 90))
  soft(I[48], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[48], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[48], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[48], "Speed", NumberRange.new(7.3779, 17.7069))
  soft(I[48], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[48].Texture = tex(assets, "sim:spark_needle")
  I[48].Rate = 0
  I[48].Parent = I[47]
  I[49] = Instance.new("Part"); I[49].Name = "Click3"
  I[49]:SetAttribute("SimPath", "Click3")
  soft(I[49], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[49], "Size", Vector3.new(1.56, 0.1, 1.56))
  soft(I[49], "Transparency", 1)
  I[49].Anchored = true; I[49].CanCollide = false; I[49].CanQuery = false; I[49].CanTouch = false; I[49].CastShadow = false
  I[49].Parent = folder
  I[50] = Instance.new("Attachment"); I[50].Name = "A"
  I[50]:SetAttribute("SimPath", "Click3.A")
  soft(I[50], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[50].Parent = I[49]
  I[51] = Instance.new("ParticleEmitter"); I[51].Name = "Ring0"
  I[51]:SetAttribute("SimPath", "Click3.A.Ring0")
  soft(I[51], "Brightness", 5)
  soft(I[51], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[51], "Enabled", true)
  soft(I[51], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[51], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[51], "FlipbookBlendFrames", false)
  soft(I[51], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[51], "LightEmission", 0.2)
  soft(I[51], "LightInfluence", 0)
  soft(I[51], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[51], "Rate", 0)
  soft(I[51], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.3, 0), NumberSequenceKeypoint.new(1, 6.5, 0)}))
  soft(I[51], "Speed", NumberRange.new(0.0074, 0.0074))
  I[51].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[51], "ZOffset", 0.3)
  I[51].Rate = 0
  I[51].Parent = I[50]
  I[52] = Instance.new("ParticleEmitter"); I[52].Name = "Race"
  I[52]:SetAttribute("SimPath", "Click3.Race")
  soft(I[52], "Brightness", 4)
  soft(I[52], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[52], "Drag", 3.689)
  soft(I[52], "Enabled", true)
  soft(I[52], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[52], "LightEmission", 0.6)
  soft(I[52], "LightInfluence", 0)
  soft(I[52], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[52], "Rate", 0)
  soft(I[52], "Rotation", NumberRange.new(90, 90))
  soft(I[52], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[52], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[52], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.832, 0.312), NumberSequenceKeypoint.new(0.5, 0.624, 0.208), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[52], "Speed", NumberRange.new(11.5095, 25.3209))
  soft(I[52], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[52].Texture = tex(assets, "sim:spark_needle")
  I[52].Rate = 0
  I[52].Parent = I[49]
  I[53] = Instance.new("Part"); I[53].Name = "Click3Dust"
  I[53]:SetAttribute("SimPath", "Click3Dust")
  soft(I[53], "CFrame", CFrame.new(0, 2.02, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[53], "Size", Vector3.new(2.08, 0.5, 2.08))
  soft(I[53], "Transparency", 1)
  I[53].Anchored = true; I[53].CanCollide = false; I[53].CanQuery = false; I[53].CanTouch = false; I[53].CastShadow = false
  I[53].Parent = folder
  I[54] = Instance.new("ParticleEmitter"); I[54].Name = "Puffs"
  I[54]:SetAttribute("SimPath", "Click3Dust.Puffs")
  soft(I[54], "Brightness", 4)
  soft(I[54], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[54], "Drag", 2.213)
  soft(I[54], "Enabled", true)
  soft(I[54], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[54], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[54], "FlipbookBlendFrames", false)
  soft(I[54], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[54], "LightInfluence", 0.2)
  soft(I[54], "Rate", 0)
  soft(I[54], "Rotation", NumberRange.new(0, 360))
  soft(I[54], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[54], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[54], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.364, 0.104), NumberSequenceKeypoint.new(1, 0.988, 0.208)}))
  soft(I[54], "Speed", NumberRange.new(5.3711, 10.7422))
  I[54].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[54], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[54].Rate = 0
  I[54].Parent = I[53]
  I[55] = Instance.new("Part"); I[55].Name = "ClickL3"
  I[55]:SetAttribute("SimPath", "ClickL3")
  soft(I[55], "CFrame", CFrame.new(0, 2.75, -2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[55], "Size", Vector3.new(1, 1, 1))
  soft(I[55], "Transparency", 1)
  I[55].Anchored = true; I[55].CanCollide = false; I[55].CanQuery = false; I[55].CanTouch = false; I[55].CastShadow = false
  I[55].Parent = folder
  I[56] = Instance.new("PointLight"); I[56].Name = "L"
  I[56]:SetAttribute("SimPath", "ClickL3.L")
  soft(I[56], "Brightness", 0)
  soft(I[56], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[56], "Enabled", true)
  soft(I[56], "Range", 14)
  I[56].Parent = I[55]
  I[57] = meshPart(assets, "sim:of_hoop"); I[57].Name = "Power4"
  I[57]:SetAttribute("SimPath", "Power4")
  soft(I[57], "CFrame", CFrame.new(0, 3.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[57], "Size", Vector3.new(7.344, 0.1, 7.344))
  soft(I[57], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[57], "Material", Enum.Material.Neon)
  soft(I[57], "Transparency", 1)
  pcall(function() I[57].DoubleSided = true end)
  I[57].Anchored = true; I[57].CanCollide = false; I[57].CanQuery = false; I[57].CanTouch = false; I[57].CastShadow = false
  I[57].Parent = folder
  I[58] = Instance.new("Part"); I[58].Name = "Power4On"
  I[58]:SetAttribute("SimPath", "Power4On")
  soft(I[58], "CFrame", CFrame.new(0, 3.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[58], "Size", Vector3.new(4.32, 0.1, 4.32))
  soft(I[58], "Transparency", 1)
  I[58].Anchored = true; I[58].CanCollide = false; I[58].CanQuery = false; I[58].CanTouch = false; I[58].CastShadow = false
  I[58].Parent = folder
  I[59] = Instance.new("ParticleEmitter"); I[59].Name = "Spit"
  I[59]:SetAttribute("SimPath", "Power4On.Spit")
  soft(I[59], "Brightness", 4)
  soft(I[59], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[59], "Drag", 2.951)
  soft(I[59], "Enabled", true)
  soft(I[59], "Lifetime", NumberRange.new(0.21, 0.45))
  soft(I[59], "LightEmission", 1)
  soft(I[59], "LightInfluence", 0)
  soft(I[59], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[59], "Rate", 0)
  soft(I[59], "Rotation", NumberRange.new(90, 90))
  soft(I[59], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[59], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[59], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[59], "Speed", NumberRange.new(7.3779, 17.7069))
  soft(I[59], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[59].Texture = tex(assets, "sim:spark_needle")
  I[59].Rate = 0
  I[59].Parent = I[58]
  I[60] = Instance.new("Part"); I[60].Name = "Click4"
  I[60]:SetAttribute("SimPath", "Click4")
  soft(I[60], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[60], "Size", Vector3.new(1.8, 0.1, 1.8))
  soft(I[60], "Transparency", 1)
  I[60].Anchored = true; I[60].CanCollide = false; I[60].CanQuery = false; I[60].CanTouch = false; I[60].CastShadow = false
  I[60].Parent = folder
  I[61] = Instance.new("Attachment"); I[61].Name = "A"
  I[61]:SetAttribute("SimPath", "Click4.A")
  soft(I[61], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[61].Parent = I[60]
  I[62] = Instance.new("ParticleEmitter"); I[62].Name = "Ring0"
  I[62]:SetAttribute("SimPath", "Click4.A.Ring0")
  soft(I[62], "Brightness", 5)
  soft(I[62], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[62], "Enabled", true)
  soft(I[62], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[62], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[62], "FlipbookBlendFrames", false)
  soft(I[62], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[62], "LightEmission", 0.2)
  soft(I[62], "LightInfluence", 0)
  soft(I[62], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[62], "Rate", 0)
  soft(I[62], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 7.5, 0)}))
  soft(I[62], "Speed", NumberRange.new(0.0074, 0.0074))
  I[62].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[62], "ZOffset", 0.3)
  I[62].Rate = 0
  I[62].Parent = I[61]
  I[63] = Instance.new("ParticleEmitter"); I[63].Name = "Race"
  I[63]:SetAttribute("SimPath", "Click4.Race")
  soft(I[63], "Brightness", 4)
  soft(I[63], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[63], "Drag", 3.689)
  soft(I[63], "Enabled", true)
  soft(I[63], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[63], "LightEmission", 0.6)
  soft(I[63], "LightInfluence", 0)
  soft(I[63], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[63], "Rate", 0)
  soft(I[63], "Rotation", NumberRange.new(90, 90))
  soft(I[63], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[63], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[63], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.96, 0.36), NumberSequenceKeypoint.new(0.5, 0.72, 0.24), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[63], "Speed", NumberRange.new(13.2802, 29.2164))
  soft(I[63], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[63].Texture = tex(assets, "sim:spark_needle")
  I[63].Rate = 0
  I[63].Parent = I[60]
  I[64] = Instance.new("Part"); I[64].Name = "Click4Dust"
  I[64]:SetAttribute("SimPath", "Click4Dust")
  soft(I[64], "CFrame", CFrame.new(0, 2.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[64], "Size", Vector3.new(2.4, 0.5, 2.4))
  soft(I[64], "Transparency", 1)
  I[64].Anchored = true; I[64].CanCollide = false; I[64].CanQuery = false; I[64].CanTouch = false; I[64].CastShadow = false
  I[64].Parent = folder
  I[65] = Instance.new("ParticleEmitter"); I[65].Name = "Puffs"
  I[65]:SetAttribute("SimPath", "Click4Dust.Puffs")
  soft(I[65], "Brightness", 4)
  soft(I[65], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[65], "Drag", 2.213)
  soft(I[65], "Enabled", true)
  soft(I[65], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[65], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[65], "FlipbookBlendFrames", false)
  soft(I[65], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[65], "LightInfluence", 0.2)
  soft(I[65], "Rate", 0)
  soft(I[65], "Rotation", NumberRange.new(0, 360))
  soft(I[65], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[65], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[65], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.42, 0.12), NumberSequenceKeypoint.new(1, 1.14, 0.24)}))
  soft(I[65], "Speed", NumberRange.new(6.1974, 12.3948))
  I[65].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[65], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[65].Rate = 0
  I[65].Parent = I[64]
  I[66] = Instance.new("Part"); I[66].Name = "ClickL4"
  I[66]:SetAttribute("SimPath", "ClickL4")
  soft(I[66], "CFrame", CFrame.new(0, 3.5, -2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[66], "Size", Vector3.new(1, 1, 1))
  soft(I[66], "Transparency", 1)
  I[66].Anchored = true; I[66].CanCollide = false; I[66].CanQuery = false; I[66].CanTouch = false; I[66].CastShadow = false
  I[66].Parent = folder
  I[67] = Instance.new("PointLight"); I[67].Name = "L"
  I[67]:SetAttribute("SimPath", "ClickL4.L")
  soft(I[67], "Brightness", 0)
  soft(I[67], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[67], "Enabled", true)
  soft(I[67], "Range", 14)
  I[67].Parent = I[66]
  I[68] = Instance.new("Part"); I[68].Name = "Pull"
  I[68]:SetAttribute("SimPath", "Pull")
  soft(I[68], "CFrame", CFrame.new(0, 1.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[68], "Size", Vector3.new(10, 10, 10))
  soft(I[68], "Transparency", 1)
  soft(I[68], "Shape", Enum.PartType.Ball)
  I[68].Anchored = true; I[68].CanCollide = false; I[68].CanQuery = false; I[68].CanTouch = false; I[68].CastShadow = false
  I[68].Parent = folder
  I[69] = Instance.new("ParticleEmitter"); I[69].Name = "Pull"
  I[69]:SetAttribute("SimPath", "Pull.Pull")
  soft(I[69], "Brightness", 4)
  soft(I[69], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[69], "Enabled", true)
  soft(I[69], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[69], "LightEmission", 1)
  soft(I[69], "LightInfluence", 0)
  soft(I[69], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[69], "Rate", 0)
  soft(I[69], "Rotation", NumberRange.new(90, 90))
  soft(I[69], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[69], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[69], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[69], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[69], "Speed", NumberRange.new(8.8535, 11.8046))
  soft(I[69], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[69].Texture = tex(assets, "sim:spark_needle")
  I[69].Rate = 0
  I[69].Parent = I[68]
  I[70] = Instance.new("Part"); I[70].Name = "Wind0"
  I[70]:SetAttribute("SimPath", "Wind0")
  soft(I[70], "CFrame", CFrame.new(4.4, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[70], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[70], "Transparency", 1)
  I[70].Anchored = true; I[70].CanCollide = false; I[70].CanQuery = false; I[70].CanTouch = false; I[70].CastShadow = false
  I[70].Parent = folder
  I[71] = Instance.new("Attachment"); I[71].Name = "T0"
  I[71]:SetAttribute("SimPath", "Wind0.T0")
  soft(I[71], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[71].Parent = I[70]
  I[72] = Instance.new("Attachment"); I[72].Name = "T1"
  I[72]:SetAttribute("SimPath", "Wind0.T1")
  soft(I[72], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[72].Parent = I[70]
  I[73] = Instance.new("Trail"); I[73].Name = "Trail"
  I[73]:SetAttribute("SimPath", "Wind0.Trail")
  soft(I[73], "Brightness", 4)
  soft(I[73], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[73], "Enabled", true)
  soft(I[73], "FaceCamera", true)
  soft(I[73], "Lifetime", 0.465)
  soft(I[73], "LightEmission", 0.3)
  soft(I[73], "LightInfluence", 0)
  soft(I[73], "MinLength", 0.05)
  I[73].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[73], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[73], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[73].Parent = I[70]
  I[74] = Instance.new("Part"); I[74].Name = "Wind1"
  I[74]:SetAttribute("SimPath", "Wind1")
  soft(I[74], "CFrame", CFrame.new(1.36, 0.4, 4.185, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[74], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[74], "Transparency", 1)
  I[74].Anchored = true; I[74].CanCollide = false; I[74].CanQuery = false; I[74].CanTouch = false; I[74].CastShadow = false
  I[74].Parent = folder
  I[75] = Instance.new("Attachment"); I[75].Name = "T0"
  I[75]:SetAttribute("SimPath", "Wind1.T0")
  soft(I[75], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[75].Parent = I[74]
  I[76] = Instance.new("Attachment"); I[76].Name = "T1"
  I[76]:SetAttribute("SimPath", "Wind1.T1")
  soft(I[76], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[76].Parent = I[74]
  I[77] = Instance.new("Trail"); I[77].Name = "Trail"
  I[77]:SetAttribute("SimPath", "Wind1.Trail")
  soft(I[77], "Brightness", 4)
  soft(I[77], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[77], "Enabled", true)
  soft(I[77], "FaceCamera", true)
  soft(I[77], "Lifetime", 0.465)
  soft(I[77], "LightEmission", 0.3)
  soft(I[77], "LightInfluence", 0)
  soft(I[77], "MinLength", 0.05)
  I[77].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[77], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[77], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[77].Parent = I[74]
  I[78] = Instance.new("Part"); I[78].Name = "Wind2"
  I[78]:SetAttribute("SimPath", "Wind2")
  soft(I[78], "CFrame", CFrame.new(-3.56, 0.4, 2.586, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[78], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[78], "Transparency", 1)
  I[78].Anchored = true; I[78].CanCollide = false; I[78].CanQuery = false; I[78].CanTouch = false; I[78].CastShadow = false
  I[78].Parent = folder
  I[79] = Instance.new("Attachment"); I[79].Name = "T0"
  I[79]:SetAttribute("SimPath", "Wind2.T0")
  soft(I[79], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[79].Parent = I[78]
  I[80] = Instance.new("Attachment"); I[80].Name = "T1"
  I[80]:SetAttribute("SimPath", "Wind2.T1")
  soft(I[80], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[80].Parent = I[78]
  I[81] = Instance.new("Trail"); I[81].Name = "Trail"
  I[81]:SetAttribute("SimPath", "Wind2.Trail")
  soft(I[81], "Brightness", 4)
  soft(I[81], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[81], "Enabled", true)
  soft(I[81], "FaceCamera", true)
  soft(I[81], "Lifetime", 0.465)
  soft(I[81], "LightEmission", 0.3)
  soft(I[81], "LightInfluence", 0)
  soft(I[81], "MinLength", 0.05)
  I[81].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[81], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[81], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[81].Parent = I[78]
  I[82] = Instance.new("Part"); I[82].Name = "Wind3"
  I[82]:SetAttribute("SimPath", "Wind3")
  soft(I[82], "CFrame", CFrame.new(-3.56, 0.4, -2.586, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[82], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[82], "Transparency", 1)
  I[82].Anchored = true; I[82].CanCollide = false; I[82].CanQuery = false; I[82].CanTouch = false; I[82].CastShadow = false
  I[82].Parent = folder
  I[83] = Instance.new("Attachment"); I[83].Name = "T0"
  I[83]:SetAttribute("SimPath", "Wind3.T0")
  soft(I[83], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[83].Parent = I[82]
  I[84] = Instance.new("Attachment"); I[84].Name = "T1"
  I[84]:SetAttribute("SimPath", "Wind3.T1")
  soft(I[84], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[84].Parent = I[82]
  I[85] = Instance.new("Trail"); I[85].Name = "Trail"
  I[85]:SetAttribute("SimPath", "Wind3.Trail")
  soft(I[85], "Brightness", 4)
  soft(I[85], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[85], "Enabled", true)
  soft(I[85], "FaceCamera", true)
  soft(I[85], "Lifetime", 0.465)
  soft(I[85], "LightEmission", 0.3)
  soft(I[85], "LightInfluence", 0)
  soft(I[85], "MinLength", 0.05)
  I[85].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[85], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[85], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[85].Parent = I[82]
  I[86] = Instance.new("Part"); I[86].Name = "Wind4"
  I[86]:SetAttribute("SimPath", "Wind4")
  soft(I[86], "CFrame", CFrame.new(1.36, 0.4, -4.185, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[86], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[86], "Transparency", 1)
  I[86].Anchored = true; I[86].CanCollide = false; I[86].CanQuery = false; I[86].CanTouch = false; I[86].CastShadow = false
  I[86].Parent = folder
  I[87] = Instance.new("Attachment"); I[87].Name = "T0"
  I[87]:SetAttribute("SimPath", "Wind4.T0")
  soft(I[87], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[87].Parent = I[86]
  I[88] = Instance.new("Attachment"); I[88].Name = "T1"
  I[88]:SetAttribute("SimPath", "Wind4.T1")
  soft(I[88], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[88].Parent = I[86]
  I[89] = Instance.new("Trail"); I[89].Name = "Trail"
  I[89]:SetAttribute("SimPath", "Wind4.Trail")
  soft(I[89], "Brightness", 4)
  soft(I[89], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[89], "Enabled", true)
  soft(I[89], "FaceCamera", true)
  soft(I[89], "Lifetime", 0.465)
  soft(I[89], "LightEmission", 0.3)
  soft(I[89], "LightInfluence", 0)
  soft(I[89], "MinLength", 0.05)
  I[89].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[89], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[89], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[89].Parent = I[86]
  I[90] = meshPart(assets, "sim:of_band"); I[90].Name = "Band"
  I[90]:SetAttribute("SimPath", "Band")
  soft(I[90], "CFrame", CFrame.new(0, 1.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[90], "Size", Vector3.new(2.6976, 0.36, 2.6997))
  soft(I[90], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[90], "Material", Enum.Material.SmoothPlastic)
  soft(I[90], "Transparency", 1)
  pcall(function() I[90].DoubleSided = true end)
  I[90].Anchored = true; I[90].CanCollide = false; I[90].CanQuery = false; I[90].CanTouch = false; I[90].CastShadow = false
  I[90].Parent = folder
  I[91] = meshPart(assets, "sim:of_band"); I[91].Name = "BandGlow"
  I[91]:SetAttribute("SimPath", "BandGlow")
  soft(I[91], "CFrame", CFrame.new(0, 1.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[91], "Size", Vector3.new(2.7785, 0.3708, 2.7807))
  soft(I[91], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[91], "Material", Enum.Material.Neon)
  soft(I[91], "Transparency", 1)
  pcall(function() I[91].DoubleSided = true end)
  I[91].Anchored = true; I[91].CanCollide = false; I[91].CanQuery = false; I[91].CanTouch = false; I[91].CastShadow = false
  I[91].Parent = folder
  I[92] = Instance.new("Part"); I[92].Name = "Seam"
  I[92]:SetAttribute("SimPath", "Seam")
  soft(I[92], "CFrame", CFrame.new(0, 1.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[92], "Size", Vector3.new(2.2, 0.1, 2.2))
  soft(I[92], "Transparency", 1)
  I[92].Anchored = true; I[92].CanCollide = false; I[92].CanQuery = false; I[92].CanTouch = false; I[92].CastShadow = false
  I[92].Parent = folder
  I[93] = Instance.new("ParticleEmitter"); I[93].Name = "Leak"
  I[93]:SetAttribute("SimPath", "Seam.Leak")
  soft(I[93], "Brightness", 4)
  soft(I[93], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[93], "Drag", 2.213)
  soft(I[93], "Enabled", true)
  soft(I[93], "Lifetime", NumberRange.new(0.18, 0.36))
  soft(I[93], "LightEmission", 1)
  soft(I[93], "LightInfluence", 0)
  soft(I[93], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[93], "Rate", 0)
  soft(I[93], "Rotation", NumberRange.new(90, 90))
  soft(I[93], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[93], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[93], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[93], "Speed", NumberRange.new(8.8535, 19.1825))
  soft(I[93], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[93].Texture = tex(assets, "sim:spark_needle")
  I[93].Rate = 0
  I[93].Parent = I[92]
  I[94] = Instance.new("Part"); I[94].Name = "Pop"
  I[94]:SetAttribute("SimPath", "Pop")
  soft(I[94], "CFrame", CFrame.new(0, 1.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[94], "Size", Vector3.new(1.188, 1.188, 1.188))
  soft(I[94], "Transparency", 1)
  soft(I[94], "Shape", Enum.PartType.Ball)
  I[94].Anchored = true; I[94].CanCollide = false; I[94].CanQuery = false; I[94].CanTouch = false; I[94].CastShadow = false
  I[94].Parent = folder
  I[95] = Instance.new("Attachment"); I[95].Name = "A"
  I[95]:SetAttribute("SimPath", "Pop.A")
  soft(I[95], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[95].Parent = I[94]
  I[96] = Instance.new("ParticleEmitter"); I[96].Name = "Flash"
  I[96]:SetAttribute("SimPath", "Pop.A.Flash")
  soft(I[96], "Brightness", 4)
  soft(I[96], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[96], "Enabled", true)
  soft(I[96], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[96], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[96], "FlipbookStartRandom", true)
  soft(I[96], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[96], "LightEmission", 1)
  soft(I[96], "LightInfluence", 0)
  soft(I[96], "Rate", 0)
  soft(I[96], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8563, 0), NumberSequenceKeypoint.new(1, 3.3413, 0)}))
  soft(I[96], "Speed", NumberRange.new(0, 0))
  I[96].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[96], "ZOffset", 6)
  I[96].Rate = 0
  I[96].Parent = I[95]
  I[97] = Instance.new("ParticleEmitter"); I[97].Name = "Burst"
  I[97]:SetAttribute("SimPath", "Pop.A.Burst")
  soft(I[97], "Brightness", 8)
  soft(I[97], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[97], "Enabled", true)
  soft(I[97], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[97], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[97], "FlipbookBlendFrames", false)
  soft(I[97], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[97], "LightInfluence", 0)
  soft(I[97], "Rate", 0)
  soft(I[97], "Rotation", NumberRange.new(0, 360))
  soft(I[97], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.2275, 0), NumberSequenceKeypoint.new(1, 5.5688, 0)}))
  soft(I[97], "Speed", NumberRange.new(0, 0))
  I[97].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[97], "ZOffset", 3)
  I[97].Rate = 0
  I[97].Parent = I[95]
  I[98] = Instance.new("ParticleEmitter"); I[98].Name = "Dark"
  I[98]:SetAttribute("SimPath", "Pop.A.Dark")
  soft(I[98], "Brightness", 3)
  soft(I[98], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[98], "Enabled", true)
  soft(I[98], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[98], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[98], "FlipbookBlendFrames", false)
  soft(I[98], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[98], "LightInfluence", 0)
  soft(I[98], "Rate", 0)
  soft(I[98], "Rotation", NumberRange.new(0, 360))
  soft(I[98], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.97, 0), NumberSequenceKeypoint.new(1, 6.3113, 0)}))
  soft(I[98], "Speed", NumberRange.new(0, 0))
  I[98].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[98], "ZOffset", 0.5)
  I[98].Rate = 0
  I[98].Parent = I[95]
  I[99] = Instance.new("ParticleEmitter"); I[99].Name = "Bolt"
  I[99]:SetAttribute("SimPath", "Pop.A.Bolt")
  soft(I[99], "Brightness", 6)
  soft(I[99], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[99], "Enabled", true)
  soft(I[99], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[99], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[99], "FlipbookStartRandom", true)
  soft(I[99], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[99], "LightEmission", 1)
  soft(I[99], "LightInfluence", 0)
  soft(I[99], "Rate", 0)
  soft(I[99], "Rotation", NumberRange.new(0, 360))
  soft(I[99], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5988, 0.7425), NumberSequenceKeypoint.new(1, 4.455, 1.1138)}))
  soft(I[99], "Speed", NumberRange.new(0, 0))
  I[99].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[99], "ZOffset", 4)
  I[99].Rate = 0
  I[99].Parent = I[95]
  I[100] = Instance.new("ParticleEmitter"); I[100].Name = "Clang"
  I[100]:SetAttribute("SimPath", "Pop.A.Clang")
  soft(I[100], "Brightness", 6)
  soft(I[100], "Enabled", true)
  soft(I[100], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[100], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[100], "FlipbookStartRandom", true)
  soft(I[100], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[100], "LightInfluence", 0)
  soft(I[100], "Rate", 0)
  soft(I[100], "Rotation", NumberRange.new(-25, 25))
  soft(I[100], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.1138, 0), NumberSequenceKeypoint.new(0.25, 4.0838, 0), NumberSequenceKeypoint.new(0.8, 3.5269, 0), NumberSequenceKeypoint.new(1, 0.3713, 0)}))
  soft(I[100], "Speed", NumberRange.new(0, 0))
  I[100].Texture = tex(assets, "sim:of_clang_2x2")
  soft(I[100], "ZOffset", 5)
  I[100].Rate = 0
  I[100].Parent = I[95]
  I[101] = Instance.new("ParticleEmitter"); I[101].Name = "Needles"
  I[101]:SetAttribute("SimPath", "Pop.Needles")
  soft(I[101], "Brightness", 4.5)
  soft(I[101], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[101], "Drag", 3.689)
  soft(I[101], "Enabled", true)
  soft(I[101], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[101], "LightEmission", 0.5)
  soft(I[101], "LightInfluence", 0)
  soft(I[101], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[101], "Rate", 0)
  soft(I[101], "Rotation", NumberRange.new(90, 90))
  soft(I[101], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[101], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.9281, 0.3341), NumberSequenceKeypoint.new(0.6, 0.6311, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[101], "Speed", NumberRange.new(23.0079, 44.9202))
  soft(I[101], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[101].Texture = tex(assets, "sim:spark_needle")
  soft(I[101], "ZOffset", 2)
  I[101].Rate = 0
  I[101].Parent = I[94]
  I[102] = Instance.new("ParticleEmitter"); I[102].Name = "Fire"
  I[102]:SetAttribute("SimPath", "Pop.Fire")
  soft(I[102], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[102], "Brightness", 7)
  soft(I[102], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[102], "Drag", 2.951)
  soft(I[102], "Enabled", true)
  soft(I[102], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[102], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[102], "FlipbookBlendFrames", false)
  soft(I[102], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[102], "LightInfluence", 0)
  soft(I[102], "Rate", 0)
  soft(I[102], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[102], "Rotation", NumberRange.new(0, 360))
  soft(I[102], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[102], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.594, 0), NumberSequenceKeypoint.new(0.3, 1.8563, 0.5198), NumberSequenceKeypoint.new(1, 0.4455, 0)}))
  soft(I[102], "Speed", NumberRange.new(4.9303, 13.1474))
  I[102].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[102], "ZOffset", 1.5)
  I[102].Rate = 0
  I[102].Parent = I[94]
  I[103] = Instance.new("ParticleEmitter"); I[103].Name = "Smoke"
  I[103]:SetAttribute("SimPath", "Pop.Smoke")
  soft(I[103], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[103], "Brightness", 3)
  soft(I[103], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[103], "Drag", 2.213)
  soft(I[103], "Enabled", true)
  soft(I[103], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[103], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[103], "FlipbookBlendFrames", false)
  soft(I[103], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[103], "LightInfluence", 0.1)
  soft(I[103], "Rate", 0)
  soft(I[103], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[103], "Rotation", NumberRange.new(0, 360))
  soft(I[103], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[103], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7425, 0), NumberSequenceKeypoint.new(1, 2.4131, 0.5569)}))
  soft(I[103], "Speed", NumberRange.new(3.2868, 8.2171))
  I[103].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[103], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[103], "ZOffset", -1)
  I[103].Rate = 0
  I[103].Parent = I[94]
  I[104] = Instance.new("Part"); I[104].Name = "PopSky"
  I[104]:SetAttribute("SimPath", "PopSky")
  soft(I[104], "CFrame", CFrame.new(0, 1.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[104], "Size", Vector3.new(1, 1, 1))
  soft(I[104], "Transparency", 1)
  I[104].Anchored = true; I[104].CanCollide = false; I[104].CanQuery = false; I[104].CanTouch = false; I[104].CastShadow = false
  I[104].Parent = folder
  I[105] = Instance.new("Attachment"); I[105].Name = "A"
  I[105]:SetAttribute("SimPath", "PopSky.A")
  soft(I[105], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[105].Parent = I[104]
  I[106] = Instance.new("ParticleEmitter"); I[106].Name = "Up"
  I[106]:SetAttribute("SimPath", "PopSky.A.Up")
  soft(I[106], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[106], "Brightness", 4)
  soft(I[106], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[106], "Drag", 1.623)
  soft(I[106], "Enabled", true)
  soft(I[106], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[106], "LightEmission", 1)
  soft(I[106], "LightInfluence", 0)
  soft(I[106], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[106], "Rate", 0)
  soft(I[106], "Rotation", NumberRange.new(90, 90))
  soft(I[106], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.891, 0.4), NumberSequenceKeypoint.new(0.4, 0.5569, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[106], "Speed", NumberRange.new(18.6255, 40.5378))
  soft(I[106], "SpreadAngle", Vector2.new(40, 40))
  soft(I[106], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[106].Texture = tex(assets, "sim:spark_needle")
  soft(I[106], "ZOffset", 1)
  I[106].Rate = 0
  I[106].Parent = I[105]
  I[107] = Instance.new("ParticleEmitter"); I[107].Name = "Drops"
  I[107]:SetAttribute("SimPath", "PopSky.A.Drops")
  soft(I[107], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[107], "Brightness", 9)
  soft(I[107], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[107], "Drag", 0.738)
  soft(I[107], "Enabled", true)
  soft(I[107], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[107], "LightEmission", 1)
  soft(I[107], "LightInfluence", 0)
  soft(I[107], "Rate", 0)
  soft(I[107], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[107], "Speed", NumberRange.new(8.7649, 25.1991))
  soft(I[107], "SpreadAngle", Vector2.new(65, 65))
  I[107].Texture = tex(assets, "sim:glow_soft")
  I[107].Rate = 0
  I[107].Parent = I[105]
  I[108] = Instance.new("Part"); I[108].Name = "Floor"
  I[108]:SetAttribute("SimPath", "Floor")
  soft(I[108], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[108], "Size", Vector3.new(2.916, 0.1, 2.916))
  soft(I[108], "Transparency", 1)
  I[108].Anchored = true; I[108].CanCollide = false; I[108].CanQuery = false; I[108].CanTouch = false; I[108].CastShadow = false
  I[108].Parent = folder
  I[109] = Instance.new("Attachment"); I[109].Name = "A"
  I[109]:SetAttribute("SimPath", "Floor.A")
  soft(I[109], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[109].Parent = I[108]
  I[110] = Instance.new("ParticleEmitter"); I[110].Name = "Ring0"
  I[110]:SetAttribute("SimPath", "Floor.A.Ring0")
  soft(I[110], "Brightness", 5)
  soft(I[110], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[110], "Enabled", true)
  soft(I[110], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[110], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[110], "FlipbookBlendFrames", false)
  soft(I[110], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[110], "LightEmission", 0.2)
  soft(I[110], "LightInfluence", 0)
  soft(I[110], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[110], "Rate", 0)
  soft(I[110], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.43, 0), NumberSequenceKeypoint.new(1, 12.15, 0)}))
  soft(I[110], "Speed", NumberRange.new(0.0074, 0.0074))
  I[110].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[110], "ZOffset", 0.3)
  I[110].Rate = 0
  I[110].Parent = I[109]
  I[111] = Instance.new("ParticleEmitter"); I[111].Name = "Ring1"
  I[111]:SetAttribute("SimPath", "Floor.A.Ring1")
  soft(I[111], "Brightness", 5)
  soft(I[111], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[111], "Enabled", true)
  soft(I[111], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[111], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[111], "FlipbookBlendFrames", false)
  soft(I[111], "Lifetime", NumberRange.new(0.78, 0.78))
  soft(I[111], "LightEmission", 0.2)
  soft(I[111], "LightInfluence", 0)
  soft(I[111], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[111], "Rate", 0)
  soft(I[111], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.43, 0), NumberSequenceKeypoint.new(1, 9.477, 0)}))
  soft(I[111], "Speed", NumberRange.new(0.0074, 0.0074))
  I[111].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[111], "ZOffset", 0.25)
  I[111].Rate = 0
  I[111].Parent = I[109]
  I[112] = Instance.new("ParticleEmitter"); I[112].Name = "Race"
  I[112]:SetAttribute("SimPath", "Floor.Race")
  soft(I[112], "Brightness", 4)
  soft(I[112], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[112], "Drag", 3.689)
  soft(I[112], "Enabled", true)
  soft(I[112], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[112], "LightEmission", 0.6)
  soft(I[112], "LightInfluence", 0)
  soft(I[112], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[112], "Rate", 0)
  soft(I[112], "Rotation", NumberRange.new(90, 90))
  soft(I[112], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[112], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[112], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5552, 0.5832), NumberSequenceKeypoint.new(0.5, 1.1664, 0.3888), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[112], "Speed", NumberRange.new(21.5139, 47.3306))
  soft(I[112], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[112].Texture = tex(assets, "sim:spark_needle")
  I[112].Rate = 0
  I[112].Parent = I[108]
  I[113] = Instance.new("Part"); I[113].Name = "FloorDust"
  I[113]:SetAttribute("SimPath", "FloorDust")
  soft(I[113], "CFrame", CFrame.new(0, 2.472, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[113], "Size", Vector3.new(3.888, 0.5, 3.888))
  soft(I[113], "Transparency", 1)
  I[113].Anchored = true; I[113].CanCollide = false; I[113].CanQuery = false; I[113].CanTouch = false; I[113].CastShadow = false
  I[113].Parent = folder
  I[114] = Instance.new("ParticleEmitter"); I[114].Name = "Puffs"
  I[114]:SetAttribute("SimPath", "FloorDust.Puffs")
  soft(I[114], "Brightness", 4)
  soft(I[114], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[114], "Drag", 2.213)
  soft(I[114], "Enabled", true)
  soft(I[114], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[114], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[114], "FlipbookBlendFrames", false)
  soft(I[114], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[114], "LightInfluence", 0.2)
  soft(I[114], "Rate", 0)
  soft(I[114], "Rotation", NumberRange.new(0, 360))
  soft(I[114], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[114], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[114], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6804, 0.1944), NumberSequenceKeypoint.new(1, 1.8468, 0.3888)}))
  soft(I[114], "Speed", NumberRange.new(10.0398, 20.0796))
  I[114].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[114], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[114].Rate = 0
  I[114].Parent = I[113]
  I[115] = meshPart(assets, "sim:dome"); I[115].Name = "FloorDome"
  I[115]:SetAttribute("SimPath", "FloorDome")
  soft(I[115], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[115], "Size", Vector3.new(2, 1, 2))
  soft(I[115], "Color", Color3.new(1, 1, 1))
  soft(I[115], "Material", Enum.Material.SmoothPlastic)
  soft(I[115], "Transparency", 1)
  pcall(function() I[115].DoubleSided = true end)
  I[115].Anchored = true; I[115].CanCollide = false; I[115].CanQuery = false; I[115].CanTouch = false; I[115].CastShadow = false
  I[115].Parent = folder
  I[116] = Instance.new("SurfaceAppearance"); I[116].Name = "Look"
  I[116]:SetAttribute("SimPath", "FloorDome.Look")
  soft(I[116], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[116], "Color", Color3.new(1, 0.62, 0.12))
  I[116].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[116], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[116], "EmissiveStrength", 2.5)
  soft(I[116], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[116].Parent = I[115]
  I[117] = meshPart(assets, "sim:dome"); I[117].Name = "FloorShell"
  I[117]:SetAttribute("SimPath", "FloorShell")
  soft(I[117], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[117], "Size", Vector3.new(2, 1, 2))
  soft(I[117], "Color", Color3.new(0.75, 0.2, 0.01))
  soft(I[117], "Material", Enum.Material.Neon)
  soft(I[117], "Transparency", 1)
  pcall(function() I[117].DoubleSided = true end)
  I[117].Anchored = true; I[117].CanCollide = false; I[117].CanQuery = false; I[117].CanTouch = false; I[117].CastShadow = false
  I[117].Parent = folder
  I[118] = Instance.new("Part"); I[118].Name = "Pillar0"
  I[118]:SetAttribute("SimPath", "Pillar0")
  soft(I[118], "CFrame", CFrame.new(0, 0.6, 0, 0, -1, 0, 1, 0, 0, 0, 0, 1))
  soft(I[118], "Size", Vector3.new(1, 1, 1))
  soft(I[118], "Transparency", 1)
  I[118].Anchored = true; I[118].CanCollide = false; I[118].CanQuery = false; I[118].CanTouch = false; I[118].CastShadow = false
  I[118].Parent = folder
  I[119] = Instance.new("Attachment"); I[119].Name = "A"
  I[119]:SetAttribute("SimPath", "Pillar0.A")
  soft(I[119], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[119].Parent = I[118]
  I[120] = Instance.new("Part"); I[120].Name = "Pillar1"
  I[120]:SetAttribute("SimPath", "Pillar1")
  soft(I[120], "CFrame", CFrame.new(0, 16.6, 0, 0, -1, 0, 1, 0, 0, 0, 0, 1))
  soft(I[120], "Size", Vector3.new(1, 1, 1))
  soft(I[120], "Transparency", 1)
  I[120].Anchored = true; I[120].CanCollide = false; I[120].CanQuery = false; I[120].CanTouch = false; I[120].CastShadow = false
  I[120].Parent = folder
  I[121] = Instance.new("Attachment"); I[121].Name = "A"
  I[121]:SetAttribute("SimPath", "Pillar1.A")
  soft(I[121], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[121].Parent = I[120]
  I[122] = Instance.new("Beam"); I[122].Name = "PillarOut"
  I[122]:SetAttribute("SimPath", "PillarOut")
  soft(I[122], "Brightness", 4)
  soft(I[122], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[122], "Enabled", false)
  soft(I[122], "FaceCamera", true)
  soft(I[122], "LightEmission", 0.2)
  soft(I[122], "LightInfluence", 0)
  soft(I[122], "Segments", 24)
  I[122].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[122], "TextureLength", 9)
  soft(I[122], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[122], "TextureSpeed", 5)
  soft(I[122], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[122], "Width0", 1.62)
  soft(I[122], "Width1", 0.1)
  I[122].Parent = folder
  I[123] = Instance.new("Beam"); I[123].Name = "PillarMid"
  I[123]:SetAttribute("SimPath", "PillarMid")
  soft(I[123], "Brightness", 4)
  soft(I[123], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[123], "Enabled", false)
  soft(I[123], "FaceCamera", true)
  soft(I[123], "LightEmission", 0.3)
  soft(I[123], "LightInfluence", 0)
  soft(I[123], "Segments", 24)
  I[123].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[123], "TextureLength", 9)
  soft(I[123], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[123], "TextureSpeed", 5)
  soft(I[123], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[123], "Width0", 0.9072)
  soft(I[123], "Width1", 0.1)
  I[123].Parent = folder
  I[124] = Instance.new("Beam"); I[124].Name = "PillarCore"
  I[124]:SetAttribute("SimPath", "PillarCore")
  soft(I[124], "Brightness", 4)
  soft(I[124], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[124], "Enabled", false)
  soft(I[124], "FaceCamera", true)
  soft(I[124], "LightEmission", 1)
  soft(I[124], "LightInfluence", 0)
  soft(I[124], "Segments", 24)
  I[124].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[124], "TextureLength", 9)
  soft(I[124], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[124], "TextureSpeed", 5)
  soft(I[124], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[124], "Width0", 0.324)
  soft(I[124], "Width1", 0.1)
  I[124].Parent = folder
  I[125] = Instance.new("Part"); I[125].Name = "Twist0"
  I[125]:SetAttribute("SimPath", "Twist0")
  soft(I[125], "CFrame", CFrame.new(2.8, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[125], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[125], "Transparency", 1)
  I[125].Anchored = true; I[125].CanCollide = false; I[125].CanQuery = false; I[125].CanTouch = false; I[125].CastShadow = false
  I[125].Parent = folder
  I[126] = Instance.new("Attachment"); I[126].Name = "T0"
  I[126]:SetAttribute("SimPath", "Twist0.T0")
  soft(I[126], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[126].Parent = I[125]
  I[127] = Instance.new("Attachment"); I[127].Name = "T1"
  I[127]:SetAttribute("SimPath", "Twist0.T1")
  soft(I[127], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[127].Parent = I[125]
  I[128] = Instance.new("Trail"); I[128].Name = "Trail"
  I[128]:SetAttribute("SimPath", "Twist0.Trail")
  soft(I[128], "Brightness", 4)
  soft(I[128], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[128], "Enabled", true)
  soft(I[128], "FaceCamera", true)
  soft(I[128], "Lifetime", 0.465)
  soft(I[128], "LightEmission", 0.3)
  soft(I[128], "LightInfluence", 0)
  soft(I[128], "MinLength", 0.05)
  I[128].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[128], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[128], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[128].Parent = I[125]
  I[129] = Instance.new("Part"); I[129].Name = "Twist1"
  I[129]:SetAttribute("SimPath", "Twist1")
  soft(I[129], "CFrame", CFrame.new(0, 0.4, 2.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[129], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[129], "Transparency", 1)
  I[129].Anchored = true; I[129].CanCollide = false; I[129].CanQuery = false; I[129].CanTouch = false; I[129].CastShadow = false
  I[129].Parent = folder
  I[130] = Instance.new("Attachment"); I[130].Name = "T0"
  I[130]:SetAttribute("SimPath", "Twist1.T0")
  soft(I[130], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[130].Parent = I[129]
  I[131] = Instance.new("Attachment"); I[131].Name = "T1"
  I[131]:SetAttribute("SimPath", "Twist1.T1")
  soft(I[131], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[131].Parent = I[129]
  I[132] = Instance.new("Trail"); I[132].Name = "Trail"
  I[132]:SetAttribute("SimPath", "Twist1.Trail")
  soft(I[132], "Brightness", 4)
  soft(I[132], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[132], "Enabled", true)
  soft(I[132], "FaceCamera", true)
  soft(I[132], "Lifetime", 0.465)
  soft(I[132], "LightEmission", 0.3)
  soft(I[132], "LightInfluence", 0)
  soft(I[132], "MinLength", 0.05)
  I[132].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[132], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[132], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[132].Parent = I[129]
  I[133] = Instance.new("Part"); I[133].Name = "Twist2"
  I[133]:SetAttribute("SimPath", "Twist2")
  soft(I[133], "CFrame", CFrame.new(-2.8, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[133], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[133], "Transparency", 1)
  I[133].Anchored = true; I[133].CanCollide = false; I[133].CanQuery = false; I[133].CanTouch = false; I[133].CastShadow = false
  I[133].Parent = folder
  I[134] = Instance.new("Attachment"); I[134].Name = "T0"
  I[134]:SetAttribute("SimPath", "Twist2.T0")
  soft(I[134], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[134].Parent = I[133]
  I[135] = Instance.new("Attachment"); I[135].Name = "T1"
  I[135]:SetAttribute("SimPath", "Twist2.T1")
  soft(I[135], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[135].Parent = I[133]
  I[136] = Instance.new("Trail"); I[136].Name = "Trail"
  I[136]:SetAttribute("SimPath", "Twist2.Trail")
  soft(I[136], "Brightness", 4)
  soft(I[136], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[136], "Enabled", true)
  soft(I[136], "FaceCamera", true)
  soft(I[136], "Lifetime", 0.465)
  soft(I[136], "LightEmission", 0.3)
  soft(I[136], "LightInfluence", 0)
  soft(I[136], "MinLength", 0.05)
  I[136].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[136], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[136], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[136].Parent = I[133]
  I[137] = Instance.new("Part"); I[137].Name = "Twist3"
  I[137]:SetAttribute("SimPath", "Twist3")
  soft(I[137], "CFrame", CFrame.new(0, 0.4, -2.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[137], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[137], "Transparency", 1)
  I[137].Anchored = true; I[137].CanCollide = false; I[137].CanQuery = false; I[137].CanTouch = false; I[137].CastShadow = false
  I[137].Parent = folder
  I[138] = Instance.new("Attachment"); I[138].Name = "T0"
  I[138]:SetAttribute("SimPath", "Twist3.T0")
  soft(I[138], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[138].Parent = I[137]
  I[139] = Instance.new("Attachment"); I[139].Name = "T1"
  I[139]:SetAttribute("SimPath", "Twist3.T1")
  soft(I[139], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[139].Parent = I[137]
  I[140] = Instance.new("Trail"); I[140].Name = "Trail"
  I[140]:SetAttribute("SimPath", "Twist3.Trail")
  soft(I[140], "Brightness", 4)
  soft(I[140], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[140], "Enabled", true)
  soft(I[140], "FaceCamera", true)
  soft(I[140], "Lifetime", 0.465)
  soft(I[140], "LightEmission", 0.3)
  soft(I[140], "LightInfluence", 0)
  soft(I[140], "MinLength", 0.05)
  I[140].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[140], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[140], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[140].Parent = I[137]
  I[141] = meshPart(assets, "sim:of_gear_a"); I[141].Name = "Gear0"
  I[141]:SetAttribute("SimPath", "Gear0")
  soft(I[141], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[141], "Size", Vector3.new(0.9136, 0.151, 0.9042))
  soft(I[141], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[141], "Material", Enum.Material.SmoothPlastic)
  soft(I[141], "Transparency", 1)
  pcall(function() I[141].DoubleSided = true end)
  I[141].Anchored = true; I[141].CanCollide = false; I[141].CanQuery = false; I[141].CanTouch = false; I[141].CastShadow = false
  I[141].Parent = folder
  I[142] = Instance.new("ParticleEmitter"); I[142].Name = "Tail"
  I[142]:SetAttribute("SimPath", "Gear0.Tail")
  soft(I[142], "Brightness", 3)
  soft(I[142], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[142], "Enabled", true)
  soft(I[142], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[142], "LightEmission", 1)
  soft(I[142], "LightInfluence", 0)
  soft(I[142], "Rate", 0)
  soft(I[142], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1831, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[142], "Speed", NumberRange.new(0, 0))
  I[142].Texture = tex(assets, "sim:glow_soft")
  I[142].Rate = 0
  I[142].Parent = I[141]
  I[143] = meshPart(assets, "sim:of_gear_a"); I[143].Name = "Gear0Glow"
  I[143]:SetAttribute("SimPath", "Gear0Glow")
  soft(I[143], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[143], "Size", Vector3.new(0.9593, 0.1586, 0.9494))
  soft(I[143], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[143], "Material", Enum.Material.Neon)
  soft(I[143], "Transparency", 1)
  pcall(function() I[143].DoubleSided = true end)
  I[143].Anchored = true; I[143].CanCollide = false; I[143].CanQuery = false; I[143].CanTouch = false; I[143].CastShadow = false
  I[143].Parent = folder
  I[144] = meshPart(assets, "sim:of_gear_b"); I[144].Name = "Gear1"
  I[144]:SetAttribute("SimPath", "Gear1")
  soft(I[144], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[144], "Size", Vector3.new(1.0546, 0.1585, 1.0546))
  soft(I[144], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[144], "Material", Enum.Material.SmoothPlastic)
  soft(I[144], "Transparency", 1)
  pcall(function() I[144].DoubleSided = true end)
  I[144].Anchored = true; I[144].CanCollide = false; I[144].CanQuery = false; I[144].CanTouch = false; I[144].CastShadow = false
  I[144].Parent = folder
  I[145] = Instance.new("ParticleEmitter"); I[145].Name = "Tail"
  I[145]:SetAttribute("SimPath", "Gear1.Tail")
  soft(I[145], "Brightness", 3)
  soft(I[145], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[145], "Enabled", true)
  soft(I[145], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[145], "LightEmission", 1)
  soft(I[145], "LightInfluence", 0)
  soft(I[145], "Rate", 0)
  soft(I[145], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2113, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[145], "Speed", NumberRange.new(0, 0))
  I[145].Texture = tex(assets, "sim:glow_soft")
  I[145].Rate = 0
  I[145].Parent = I[144]
  I[146] = meshPart(assets, "sim:of_gear_b"); I[146].Name = "Gear1Glow"
  I[146]:SetAttribute("SimPath", "Gear1Glow")
  soft(I[146], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[146], "Size", Vector3.new(1.1073, 0.1664, 1.1073))
  soft(I[146], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[146], "Material", Enum.Material.Neon)
  soft(I[146], "Transparency", 1)
  pcall(function() I[146].DoubleSided = true end)
  I[146].Anchored = true; I[146].CanCollide = false; I[146].CanQuery = false; I[146].CanTouch = false; I[146].CastShadow = false
  I[146].Parent = folder
  I[147] = meshPart(assets, "sim:of_gear_a"); I[147].Name = "Gear2"
  I[147]:SetAttribute("SimPath", "Gear2")
  soft(I[147], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[147], "Size", Vector3.new(0.8329, 0.1377, 0.8243))
  soft(I[147], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[147], "Material", Enum.Material.SmoothPlastic)
  soft(I[147], "Transparency", 1)
  pcall(function() I[147].DoubleSided = true end)
  I[147].Anchored = true; I[147].CanCollide = false; I[147].CanQuery = false; I[147].CanTouch = false; I[147].CastShadow = false
  I[147].Parent = folder
  I[148] = Instance.new("ParticleEmitter"); I[148].Name = "Tail"
  I[148]:SetAttribute("SimPath", "Gear2.Tail")
  soft(I[148], "Brightness", 3)
  soft(I[148], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[148], "Enabled", true)
  soft(I[148], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[148], "LightEmission", 1)
  soft(I[148], "LightInfluence", 0)
  soft(I[148], "Rate", 0)
  soft(I[148], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1669, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[148], "Speed", NumberRange.new(0, 0))
  I[148].Texture = tex(assets, "sim:glow_soft")
  I[148].Rate = 0
  I[148].Parent = I[147]
  I[149] = meshPart(assets, "sim:of_gear_a"); I[149].Name = "Gear2Glow"
  I[149]:SetAttribute("SimPath", "Gear2Glow")
  soft(I[149], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[149], "Size", Vector3.new(0.8745, 0.1446, 0.8655))
  soft(I[149], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[149], "Material", Enum.Material.Neon)
  soft(I[149], "Transparency", 1)
  pcall(function() I[149].DoubleSided = true end)
  I[149].Anchored = true; I[149].CanCollide = false; I[149].CanQuery = false; I[149].CanTouch = false; I[149].CastShadow = false
  I[149].Parent = folder
  I[150] = meshPart(assets, "sim:of_gear_b"); I[150].Name = "Gear3"
  I[150]:SetAttribute("SimPath", "Gear3")
  soft(I[150], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[150], "Size", Vector3.new(0.6399, 0.0962, 0.6399))
  soft(I[150], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[150], "Material", Enum.Material.SmoothPlastic)
  soft(I[150], "Transparency", 1)
  pcall(function() I[150].DoubleSided = true end)
  I[150].Anchored = true; I[150].CanCollide = false; I[150].CanQuery = false; I[150].CanTouch = false; I[150].CastShadow = false
  I[150].Parent = folder
  I[151] = Instance.new("ParticleEmitter"); I[151].Name = "Tail"
  I[151]:SetAttribute("SimPath", "Gear3.Tail")
  soft(I[151], "Brightness", 3)
  soft(I[151], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[151], "Enabled", true)
  soft(I[151], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[151], "LightEmission", 1)
  soft(I[151], "LightInfluence", 0)
  soft(I[151], "Rate", 0)
  soft(I[151], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1282, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[151], "Speed", NumberRange.new(0, 0))
  I[151].Texture = tex(assets, "sim:glow_soft")
  I[151].Rate = 0
  I[151].Parent = I[150]
  I[152] = meshPart(assets, "sim:of_gear_b"); I[152].Name = "Gear3Glow"
  I[152]:SetAttribute("SimPath", "Gear3Glow")
  soft(I[152], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[152], "Size", Vector3.new(0.6719, 0.101, 0.6719))
  soft(I[152], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[152], "Material", Enum.Material.Neon)
  soft(I[152], "Transparency", 1)
  pcall(function() I[152].DoubleSided = true end)
  I[152].Anchored = true; I[152].CanCollide = false; I[152].CanQuery = false; I[152].CanTouch = false; I[152].CastShadow = false
  I[152].Parent = folder
  I[153] = meshPart(assets, "sim:of_gear_a"); I[153].Name = "Gear4"
  I[153]:SetAttribute("SimPath", "Gear4")
  soft(I[153], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[153], "Size", Vector3.new(0.9965, 0.1647, 0.9862))
  soft(I[153], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[153], "Material", Enum.Material.SmoothPlastic)
  soft(I[153], "Transparency", 1)
  pcall(function() I[153].DoubleSided = true end)
  I[153].Anchored = true; I[153].CanCollide = false; I[153].CanQuery = false; I[153].CanTouch = false; I[153].CastShadow = false
  I[153].Parent = folder
  I[154] = Instance.new("ParticleEmitter"); I[154].Name = "Tail"
  I[154]:SetAttribute("SimPath", "Gear4.Tail")
  soft(I[154], "Brightness", 3)
  soft(I[154], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[154], "Enabled", true)
  soft(I[154], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[154], "LightEmission", 1)
  soft(I[154], "LightInfluence", 0)
  soft(I[154], "Rate", 0)
  soft(I[154], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1997, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[154], "Speed", NumberRange.new(0, 0))
  I[154].Texture = tex(assets, "sim:glow_soft")
  I[154].Rate = 0
  I[154].Parent = I[153]
  I[155] = meshPart(assets, "sim:of_gear_a"); I[155].Name = "Gear4Glow"
  I[155]:SetAttribute("SimPath", "Gear4Glow")
  soft(I[155], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[155], "Size", Vector3.new(1.0463, 0.173, 1.0355))
  soft(I[155], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[155], "Material", Enum.Material.Neon)
  soft(I[155], "Transparency", 1)
  pcall(function() I[155].DoubleSided = true end)
  I[155].Anchored = true; I[155].CanCollide = false; I[155].CanQuery = false; I[155].CanTouch = false; I[155].CastShadow = false
  I[155].Parent = folder
  I[156] = meshPart(assets, "sim:of_gear_b"); I[156].Name = "Gear5"
  I[156]:SetAttribute("SimPath", "Gear5")
  soft(I[156], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[156], "Size", Vector3.new(0.9058, 0.1361, 0.9058))
  soft(I[156], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[156], "Material", Enum.Material.SmoothPlastic)
  soft(I[156], "Transparency", 1)
  pcall(function() I[156].DoubleSided = true end)
  I[156].Anchored = true; I[156].CanCollide = false; I[156].CanQuery = false; I[156].CanTouch = false; I[156].CastShadow = false
  I[156].Parent = folder
  I[157] = Instance.new("ParticleEmitter"); I[157].Name = "Tail"
  I[157]:SetAttribute("SimPath", "Gear5.Tail")
  soft(I[157], "Brightness", 3)
  soft(I[157], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[157], "Enabled", true)
  soft(I[157], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[157], "LightEmission", 1)
  soft(I[157], "LightInfluence", 0)
  soft(I[157], "Rate", 0)
  soft(I[157], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1815, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[157], "Speed", NumberRange.new(0, 0))
  I[157].Texture = tex(assets, "sim:glow_soft")
  I[157].Rate = 0
  I[157].Parent = I[156]
  I[158] = meshPart(assets, "sim:of_gear_b"); I[158].Name = "Gear5Glow"
  I[158]:SetAttribute("SimPath", "Gear5Glow")
  soft(I[158], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[158], "Size", Vector3.new(0.9511, 0.1429, 0.9511))
  soft(I[158], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[158], "Material", Enum.Material.Neon)
  soft(I[158], "Transparency", 1)
  pcall(function() I[158].DoubleSided = true end)
  I[158].Anchored = true; I[158].CanCollide = false; I[158].CanQuery = false; I[158].CanTouch = false; I[158].CastShadow = false
  I[158].Parent = folder
  I[159] = meshPart(assets, "sim:of_gear_a"); I[159].Name = "Gear6"
  I[159]:SetAttribute("SimPath", "Gear6")
  soft(I[159], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[159], "Size", Vector3.new(0.8344, 0.1379, 0.8258))
  soft(I[159], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[159], "Material", Enum.Material.SmoothPlastic)
  soft(I[159], "Transparency", 1)
  pcall(function() I[159].DoubleSided = true end)
  I[159].Anchored = true; I[159].CanCollide = false; I[159].CanQuery = false; I[159].CanTouch = false; I[159].CastShadow = false
  I[159].Parent = folder
  I[160] = Instance.new("ParticleEmitter"); I[160].Name = "Tail"
  I[160]:SetAttribute("SimPath", "Gear6.Tail")
  soft(I[160], "Brightness", 3)
  soft(I[160], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[160], "Enabled", true)
  soft(I[160], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[160], "LightEmission", 1)
  soft(I[160], "LightInfluence", 0)
  soft(I[160], "Rate", 0)
  soft(I[160], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1672, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[160], "Speed", NumberRange.new(0, 0))
  I[160].Texture = tex(assets, "sim:glow_soft")
  I[160].Rate = 0
  I[160].Parent = I[159]
  I[161] = meshPart(assets, "sim:of_gear_a"); I[161].Name = "Gear6Glow"
  I[161]:SetAttribute("SimPath", "Gear6Glow")
  soft(I[161], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[161], "Size", Vector3.new(0.8761, 0.1448, 0.8671))
  soft(I[161], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[161], "Material", Enum.Material.Neon)
  soft(I[161], "Transparency", 1)
  pcall(function() I[161].DoubleSided = true end)
  I[161].Anchored = true; I[161].CanCollide = false; I[161].CanQuery = false; I[161].CanTouch = false; I[161].CastShadow = false
  I[161].Parent = folder
  I[162] = meshPart(assets, "sim:of_gear_b"); I[162].Name = "Gear7"
  I[162]:SetAttribute("SimPath", "Gear7")
  soft(I[162], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[162], "Size", Vector3.new(1.1051, 0.1661, 1.1051))
  soft(I[162], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[162], "Material", Enum.Material.SmoothPlastic)
  soft(I[162], "Transparency", 1)
  pcall(function() I[162].DoubleSided = true end)
  I[162].Anchored = true; I[162].CanCollide = false; I[162].CanQuery = false; I[162].CanTouch = false; I[162].CastShadow = false
  I[162].Parent = folder
  I[163] = Instance.new("ParticleEmitter"); I[163].Name = "Tail"
  I[163]:SetAttribute("SimPath", "Gear7.Tail")
  soft(I[163], "Brightness", 3)
  soft(I[163], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[163], "Enabled", true)
  soft(I[163], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[163], "LightEmission", 1)
  soft(I[163], "LightInfluence", 0)
  soft(I[163], "Rate", 0)
  soft(I[163], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2215, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[163], "Speed", NumberRange.new(0, 0))
  I[163].Texture = tex(assets, "sim:glow_soft")
  I[163].Rate = 0
  I[163].Parent = I[162]
  I[164] = meshPart(assets, "sim:of_gear_b"); I[164].Name = "Gear7Glow"
  I[164]:SetAttribute("SimPath", "Gear7Glow")
  soft(I[164], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[164], "Size", Vector3.new(1.1604, 0.1744, 1.1604))
  soft(I[164], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[164], "Material", Enum.Material.Neon)
  soft(I[164], "Transparency", 1)
  pcall(function() I[164].DoubleSided = true end)
  I[164].Anchored = true; I[164].CanCollide = false; I[164].CanQuery = false; I[164].CanTouch = false; I[164].CastShadow = false
  I[164].Parent = folder
  I[165] = meshPart(assets, "sim:of_bolt"); I[165].Name = "GearBolt0"
  I[165]:SetAttribute("SimPath", "GearBolt0")
  soft(I[165], "CFrame", CFrame.new(0.0531, 2.022, 0.1247, 0.9164, 0, 0.4002, -0.2843, -0.7039, 0.6509, 0.2817, -0.7103, -0.6451))
  soft(I[165], "Size", Vector3.new(0.1656, 0.2524, 0.1912))
  soft(I[165], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[165], "Material", Enum.Material.SmoothPlastic)
  soft(I[165], "Transparency", 1)
  pcall(function() I[165].DoubleSided = true end)
  I[165].Anchored = true; I[165].CanCollide = false; I[165].CanQuery = false; I[165].CanTouch = false; I[165].CastShadow = false
  I[165].Parent = folder
  I[166] = meshPart(assets, "sim:of_bolt"); I[166].Name = "GearBolt1"
  I[166]:SetAttribute("SimPath", "GearBolt1")
  soft(I[166], "CFrame", CFrame.new(0.0278, 2.2448, 0.2057, 0.0517, 0, -0.9987, -0.391, 0.9202, -0.0202, 0.9189, 0.3916, 0.0476))
  soft(I[166], "Size", Vector3.new(0.2256, 0.3438, 0.2605))
  soft(I[166], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[166], "Material", Enum.Material.SmoothPlastic)
  soft(I[166], "Transparency", 1)
  pcall(function() I[166].DoubleSided = true end)
  I[166].Anchored = true; I[166].CanCollide = false; I[166].CanQuery = false; I[166].CanTouch = false; I[166].CastShadow = false
  I[166].Parent = folder
  I[167] = meshPart(assets, "sim:of_bolt"); I[167].Name = "GearBolt2"
  I[167]:SetAttribute("SimPath", "GearBolt2")
  soft(I[167], "CFrame", CFrame.new(0.5227, 2.3273, -0.4831, 0.2059, 0, 0.9786, 0.738, 0.6567, -0.1553, -0.6427, 0.7541, 0.1352))
  soft(I[167], "Size", Vector3.new(0.1852, 0.2824, 0.2139))
  soft(I[167], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[167], "Material", Enum.Material.SmoothPlastic)
  soft(I[167], "Transparency", 1)
  pcall(function() I[167].DoubleSided = true end)
  I[167].Anchored = true; I[167].CanCollide = false; I[167].CanQuery = false; I[167].CanTouch = false; I[167].CastShadow = false
  I[167].Parent = folder
  I[168] = meshPart(assets, "sim:of_bolt"); I[168].Name = "GearBolt3"
  I[168]:SetAttribute("SimPath", "GearBolt3")
  soft(I[168], "CFrame", CFrame.new(0.4277, 2.3946, 0.2055, 0.6405, 0, -0.768, -0.6563, 0.5193, -0.5474, 0.3988, 0.8546, 0.3326))
  soft(I[168], "Size", Vector3.new(0.2314, 0.3527, 0.2672))
  soft(I[168], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[168], "Material", Enum.Material.SmoothPlastic)
  soft(I[168], "Transparency", 1)
  pcall(function() I[168].DoubleSided = true end)
  I[168].Anchored = true; I[168].CanCollide = false; I[168].CanQuery = false; I[168].CanTouch = false; I[168].CastShadow = false
  I[168].Parent = folder
  I[169] = meshPart(assets, "sim:of_bolt"); I[169].Name = "GearBolt4"
  I[169]:SetAttribute("SimPath", "GearBolt4")
  soft(I[169], "CFrame", CFrame.new(0.3607, 2.0463, -0.4191, 0.1178, 0, -0.993, -0.9555, -0.2723, -0.1133, -0.2704, 0.9622, -0.0321))
  soft(I[169], "Size", Vector3.new(0.1513, 0.2307, 0.1747))
  soft(I[169], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[169], "Material", Enum.Material.SmoothPlastic)
  soft(I[169], "Transparency", 1)
  pcall(function() I[169].DoubleSided = true end)
  I[169].Anchored = true; I[169].CanCollide = false; I[169].CanQuery = false; I[169].CanTouch = false; I[169].CastShadow = false
  I[169].Parent = folder
  I[170] = meshPart(assets, "sim:of_bolt"); I[170].Name = "GearBolt5"
  I[170]:SetAttribute("SimPath", "GearBolt5")
  soft(I[170], "CFrame", CFrame.new(0.1197, 1.8188, -0.3631, -0.7686, 0, -0.6397, -0.3497, -0.8373, 0.4202, -0.5356, 0.5467, 0.6436))
  soft(I[170], "Size", Vector3.new(0.1502, 0.229, 0.1735))
  soft(I[170], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[170], "Material", Enum.Material.SmoothPlastic)
  soft(I[170], "Transparency", 1)
  pcall(function() I[170].DoubleSided = true end)
  I[170].Anchored = true; I[170].CanCollide = false; I[170].CanQuery = false; I[170].CanTouch = false; I[170].CastShadow = false
  I[170].Parent = folder
  I[171] = meshPart(assets, "sim:of_bolt"); I[171].Name = "GearBolt6"
  I[171]:SetAttribute("SimPath", "GearBolt6")
  soft(I[171], "CFrame", CFrame.new(0.1442, 2.3644, 0.0084, -0.1855, 0, -0.9827, -0.4117, -0.908, 0.0777, -0.8922, 0.419, 0.1684))
  soft(I[171], "Size", Vector3.new(0.1962, 0.299, 0.2265))
  soft(I[171], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[171], "Material", Enum.Material.SmoothPlastic)
  soft(I[171], "Transparency", 1)
  pcall(function() I[171].DoubleSided = true end)
  I[171].Anchored = true; I[171].CanCollide = false; I[171].CanQuery = false; I[171].CanTouch = false; I[171].CastShadow = false
  I[171].Parent = folder
  I[172] = meshPart(assets, "sim:of_bolt"); I[172].Name = "GearBolt7"
  I[172]:SetAttribute("SimPath", "GearBolt7")
  soft(I[172], "CFrame", CFrame.new(0.1528, 2.0798, 0.2151, -0.2672, 0, -0.9636, -0.7703, -0.6008, 0.2136, -0.579, 0.7994, 0.1605))
  soft(I[172], "Size", Vector3.new(0.1486, 0.2265, 0.1716))
  soft(I[172], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[172], "Material", Enum.Material.SmoothPlastic)
  soft(I[172], "Transparency", 1)
  pcall(function() I[172].DoubleSided = true end)
  I[172].Anchored = true; I[172].CanCollide = false; I[172].CanQuery = false; I[172].CanTouch = false; I[172].CastShadow = false
  I[172].Parent = folder
  I[173] = Instance.new("Part"); I[173].Name = "Lamp"
  I[173]:SetAttribute("SimPath", "Lamp")
  soft(I[173], "CFrame", CFrame.new(0, 3, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[173], "Size", Vector3.new(1, 1, 1))
  soft(I[173], "Transparency", 1)
  I[173].Anchored = true; I[173].CanCollide = false; I[173].CanQuery = false; I[173].CanTouch = false; I[173].CastShadow = false
  I[173].Parent = folder
  I[174] = Instance.new("PointLight"); I[174].Name = "L"
  I[174]:SetAttribute("SimPath", "Lamp.L")
  soft(I[174], "Brightness", 0)
  soft(I[174], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[174], "Enabled", true)
  soft(I[174], "Range", 22)
  I[174].Parent = I[173]
  I[175] = meshPart(assets, "sim:plane"); I[175].Name = "ScarCrack0"
  I[175]:SetAttribute("SimPath", "ScarCrack0")
  soft(I[175], "CFrame", CFrame.new(0, 0.24, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[175], "Size", Vector3.new(3.5, 0.05, 3.5))
  soft(I[175], "Color", Color3.new(1, 1, 1))
  soft(I[175], "Material", Enum.Material.SmoothPlastic)
  soft(I[175], "Transparency", 1)
  pcall(function() I[175].DoubleSided = true end)
  I[175].Anchored = true; I[175].CanCollide = false; I[175].CanQuery = false; I[175].CanTouch = false; I[175].CastShadow = false
  I[175].Parent = folder
  I[176] = Instance.new("SurfaceAppearance"); I[176].Name = "Look"
  I[176]:SetAttribute("SimPath", "ScarCrack0.Look")
  soft(I[176], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[176], "Color", Color3.new(1, 0.33, 0.03))
  I[176].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[176], tex(assets, "sim:crack_glow__em"))
  soft(I[176], "EmissiveStrength", 3.5)
  soft(I[176], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[176].Parent = I[175]
  I[177] = meshPart(assets, "sim:plane"); I[177].Name = "ScarCrack1"
  I[177]:SetAttribute("SimPath", "ScarCrack1")
  soft(I[177], "CFrame", CFrame.new(0, 0.26, 0, 0.225, 0, 0.9744, 0, 1, 0, -0.9744, 0, 0.225))
  soft(I[177], "Size", Vector3.new(2.52, 0.05, 2.52))
  soft(I[177], "Color", Color3.new(1, 1, 1))
  soft(I[177], "Material", Enum.Material.SmoothPlastic)
  soft(I[177], "Transparency", 1)
  pcall(function() I[177].DoubleSided = true end)
  I[177].Anchored = true; I[177].CanCollide = false; I[177].CanQuery = false; I[177].CanTouch = false; I[177].CastShadow = false
  I[177].Parent = folder
  I[178] = Instance.new("SurfaceAppearance"); I[178].Name = "Look"
  I[178]:SetAttribute("SimPath", "ScarCrack1.Look")
  soft(I[178], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[178], "Color", Color3.new(1, 0.33, 0.03))
  I[178].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[178], tex(assets, "sim:crack_glow__em"))
  soft(I[178], "EmissiveStrength", 3.5)
  soft(I[178], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[178].Parent = I[177]
  I[179] = meshPart(assets, "sim:plane"); I[179].Name = "ScarCrack2"
  I[179]:SetAttribute("SimPath", "ScarCrack2")
  soft(I[179], "CFrame", CFrame.new(0, 0.28, 0, -0.8988, 0, 0.4384, 0, 1, 0, -0.4384, 0, -0.8988))
  soft(I[179], "Size", Vector3.new(1.75, 0.05, 1.75))
  soft(I[179], "Color", Color3.new(1, 1, 1))
  soft(I[179], "Material", Enum.Material.SmoothPlastic)
  soft(I[179], "Transparency", 1)
  pcall(function() I[179].DoubleSided = true end)
  I[179].Anchored = true; I[179].CanCollide = false; I[179].CanQuery = false; I[179].CanTouch = false; I[179].CastShadow = false
  I[179].Parent = folder
  I[180] = Instance.new("SurfaceAppearance"); I[180].Name = "Look"
  I[180]:SetAttribute("SimPath", "ScarCrack2.Look")
  soft(I[180], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[180], "Color", Color3.new(1, 0.62, 0.12))
  I[180].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[180], tex(assets, "sim:crack_glow__em"))
  soft(I[180], "EmissiveStrength", 4)
  soft(I[180], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[180].Parent = I[179]
  I[181] = meshPart(assets, "sim:plane"); I[181].Name = "ScarCrack3"
  I[181]:SetAttribute("SimPath", "ScarCrack3")
  soft(I[181], "CFrame", CFrame.new(0, 0.31, 0, -0.6293, 0, -0.7771, 0, 1, 0, 0.7771, 0, -0.6293))
  soft(I[181], "Size", Vector3.new(3.325, 0.05, 3.325))
  soft(I[181], "Color", Color3.new(1, 1, 1))
  soft(I[181], "Material", Enum.Material.SmoothPlastic)
  soft(I[181], "Transparency", 1)
  pcall(function() I[181].DoubleSided = true end)
  I[181].Anchored = true; I[181].CanCollide = false; I[181].CanQuery = false; I[181].CanTouch = false; I[181].CastShadow = false
  I[181].Parent = folder
  I[182] = Instance.new("SurfaceAppearance"); I[182].Name = "Look"
  I[182]:SetAttribute("SimPath", "ScarCrack3.Look")
  soft(I[182], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[182], "Color", Color3.new(1, 0.33, 0.03))
  I[182].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[182], tex(assets, "sim:glow_falloff__em"))
  soft(I[182], "EmissiveStrength", 1.6)
  soft(I[182], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[182].Parent = I[181]
  I[183] = meshPart(assets, "sim:rock_4"); I[183].Name = "ScarChip0"
  I[183]:SetAttribute("SimPath", "ScarChip0")
  soft(I[183], "CFrame", CFrame.new(-0.4762, 1.0376, -0.414, -0.8149, 0, 0.5797, 0.2353, 0.9139, 0.3307, -0.5298, 0.4059, -0.7447))
  soft(I[183], "Size", Vector3.new(0.4314, 0.3723, 0.3552))
  soft(I[183], "Color", Color3.new(1, 1, 1))
  soft(I[183], "Material", Enum.Material.SmoothPlastic)
  soft(I[183], "Transparency", 1)
  pcall(function() I[183].DoubleSided = true end)
  I[183].Anchored = true; I[183].CanCollide = false; I[183].CanQuery = false; I[183].CanTouch = false; I[183].CastShadow = false
  I[183].Parent = folder
  I[184] = Instance.new("SurfaceAppearance"); I[184].Name = "Look"
  I[184]:SetAttribute("SimPath", "ScarChip0.Look")
  soft(I[184], "Color", Color3.new(0.5397, 0.462, 0.4165))
  I[184].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[184], tex(assets, "sim:stone_cel__em"))
  soft(I[184], "EmissiveStrength", 0.25)
  soft(I[184], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[184].Parent = I[183]
  I[185] = Instance.new("ParticleEmitter"); I[185].Name = "Tail"
  I[185]:SetAttribute("SimPath", "ScarChip0.Tail")
  soft(I[185], "Brightness", 8)
  soft(I[185], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[185], "Enabled", true)
  soft(I[185], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[185], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[185], "FlipbookBlendFrames", false)
  soft(I[185], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[185], "LightEmission", 0.3)
  soft(I[185], "LightInfluence", 0)
  soft(I[185], "Rate", 0)
  soft(I[185], "Rotation", NumberRange.new(0, 360))
  soft(I[185], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3792, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[185], "Speed", NumberRange.new(0, 0))
  I[185].Texture = tex(assets, "sim:fire_cel_4x4")
  I[185].Rate = 0
  I[185].Parent = I[183]
  I[186] = meshPart(assets, "sim:rock_0"); I[186].Name = "ScarChip1"
  I[186]:SetAttribute("SimPath", "ScarChip1")
  soft(I[186], "CFrame", CFrame.new(0.3605, 0.9161, -0.2282, -0.1135, 0, -0.9935, 0.7112, -0.6983, -0.0813, -0.6938, -0.7158, 0.0793))
  soft(I[186], "Size", Vector3.new(0.8769, 0.6936, 0.8225))
  soft(I[186], "Color", Color3.new(1, 1, 1))
  soft(I[186], "Material", Enum.Material.SmoothPlastic)
  soft(I[186], "Transparency", 1)
  pcall(function() I[186].DoubleSided = true end)
  I[186].Anchored = true; I[186].CanCollide = false; I[186].CanQuery = false; I[186].CanTouch = false; I[186].CastShadow = false
  I[186].Parent = folder
  I[187] = Instance.new("SurfaceAppearance"); I[187].Name = "Look"
  I[187]:SetAttribute("SimPath", "ScarChip1.Look")
  soft(I[187], "Color", Color3.new(0.5318, 0.4708, 0.3487))
  I[187].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[187], tex(assets, "sim:stone_cel__em"))
  soft(I[187], "EmissiveStrength", 0.25)
  soft(I[187], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[187].Parent = I[186]
  I[188] = meshPart(assets, "sim:rock_1"); I[188].Name = "ScarChip2"
  I[188]:SetAttribute("SimPath", "ScarChip2")
  soft(I[188], "CFrame", CFrame.new(-0.2397, 1.3453, 0.0868, 0.5778, 0, -0.8162, 0.55, 0.7389, 0.3894, 0.603, -0.6739, 0.4269))
  soft(I[188], "Size", Vector3.new(0.8195, 0.3971, 0.502))
  soft(I[188], "Color", Color3.new(1, 1, 1))
  soft(I[188], "Material", Enum.Material.SmoothPlastic)
  soft(I[188], "Transparency", 1)
  pcall(function() I[188].DoubleSided = true end)
  I[188].Anchored = true; I[188].CanCollide = false; I[188].CanQuery = false; I[188].CanTouch = false; I[188].CastShadow = false
  I[188].Parent = folder
  I[189] = Instance.new("SurfaceAppearance"); I[189].Name = "Look"
  I[189]:SetAttribute("SimPath", "ScarChip2.Look")
  soft(I[189], "Color", Color3.new(0.4885, 0.4195, 0.3999))
  I[189].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[189], tex(assets, "sim:stone_cel__em"))
  soft(I[189], "EmissiveStrength", 0.25)
  soft(I[189], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[189].Parent = I[188]
  I[190] = Instance.new("ParticleEmitter"); I[190].Name = "Tail"
  I[190]:SetAttribute("SimPath", "ScarChip2.Tail")
  soft(I[190], "Brightness", 8)
  soft(I[190], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[190], "Enabled", true)
  soft(I[190], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[190], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[190], "FlipbookBlendFrames", false)
  soft(I[190], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[190], "LightEmission", 0.3)
  soft(I[190], "LightInfluence", 0)
  soft(I[190], "Rate", 0)
  soft(I[190], "Rotation", NumberRange.new(0, 360))
  soft(I[190], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3792, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[190], "Speed", NumberRange.new(0, 0))
  I[190].Texture = tex(assets, "sim:fire_cel_4x4")
  I[190].Rate = 0
  I[190].Parent = I[188]
  I[191] = meshPart(assets, "sim:rock_2"); I[191].Name = "ScarChip3"
  I[191]:SetAttribute("SimPath", "ScarChip3")
  soft(I[191], "CFrame", CFrame.new(-0.0345, 1.0057, 0.5967, -0.8536, 0, 0.5209, 0.4908, 0.3353, 0.8042, -0.1747, 0.9421, -0.2863))
  soft(I[191], "Size", Vector3.new(0.533, 0.6847, 0.7533))
  soft(I[191], "Color", Color3.new(1, 1, 1))
  soft(I[191], "Material", Enum.Material.SmoothPlastic)
  soft(I[191], "Transparency", 1)
  pcall(function() I[191].DoubleSided = true end)
  I[191].Anchored = true; I[191].CanCollide = false; I[191].CanQuery = false; I[191].CanTouch = false; I[191].CastShadow = false
  I[191].Parent = folder
  I[192] = Instance.new("SurfaceAppearance"); I[192].Name = "Look"
  I[192]:SetAttribute("SimPath", "ScarChip3.Look")
  soft(I[192], "Color", Color3.new(0.4503, 0.4436, 0.3676))
  I[192].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[192], tex(assets, "sim:stone_cel__em"))
  soft(I[192], "EmissiveStrength", 0.25)
  soft(I[192], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[192].Parent = I[191]
  I[193] = meshPart(assets, "sim:rock_3"); I[193].Name = "ScarChip4"
  I[193]:SetAttribute("SimPath", "ScarChip4")
  soft(I[193], "CFrame", CFrame.new(0.1385, 0.9425, -0.2027, -0.967, 0, 0.2547, 0.2287, 0.4397, 0.8685, -0.112, 0.8981, -0.4252))
  soft(I[193], "Size", Vector3.new(1.0964, 0.3723, 1.0001))
  soft(I[193], "Color", Color3.new(1, 1, 1))
  soft(I[193], "Material", Enum.Material.SmoothPlastic)
  soft(I[193], "Transparency", 1)
  pcall(function() I[193].DoubleSided = true end)
  I[193].Anchored = true; I[193].CanCollide = false; I[193].CanQuery = false; I[193].CanTouch = false; I[193].CastShadow = false
  I[193].Parent = folder
  I[194] = Instance.new("SurfaceAppearance"); I[194].Name = "Look"
  I[194]:SetAttribute("SimPath", "ScarChip4.Look")
  soft(I[194], "Color", Color3.new(0.4304, 0.4507, 0.4296))
  I[194].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[194], tex(assets, "sim:stone_cel__em"))
  soft(I[194], "EmissiveStrength", 0.25)
  soft(I[194], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[194].Parent = I[193]
  I[195] = Instance.new("ParticleEmitter"); I[195].Name = "Tail"
  I[195]:SetAttribute("SimPath", "ScarChip4.Tail")
  soft(I[195], "Brightness", 8)
  soft(I[195], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[195], "Enabled", true)
  soft(I[195], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[195], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[195], "FlipbookBlendFrames", false)
  soft(I[195], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[195], "LightEmission", 0.3)
  soft(I[195], "LightInfluence", 0)
  soft(I[195], "Rate", 0)
  soft(I[195], "Rotation", NumberRange.new(0, 360))
  soft(I[195], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3792, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[195], "Speed", NumberRange.new(0, 0))
  I[195].Texture = tex(assets, "sim:fire_cel_4x4")
  I[195].Rate = 0
  I[195].Parent = I[193]
  I[196] = meshPart(assets, "sim:rock_4"); I[196].Name = "ScarChip5"
  I[196]:SetAttribute("SimPath", "ScarChip5")
  soft(I[196], "CFrame", CFrame.new(0.1446, 1.2908, -0.2479, -0.939, 0, 0.3438, 0.3208, 0.3598, 0.8761, -0.1237, 0.933, -0.3379))
  soft(I[196], "Size", Vector3.new(0.8038, 0.6937, 0.6618))
  soft(I[196], "Color", Color3.new(1, 1, 1))
  soft(I[196], "Material", Enum.Material.SmoothPlastic)
  soft(I[196], "Transparency", 1)
  pcall(function() I[196].DoubleSided = true end)
  I[196].Anchored = true; I[196].CanCollide = false; I[196].CanQuery = false; I[196].CanTouch = false; I[196].CastShadow = false
  I[196].Parent = folder
  I[197] = Instance.new("SurfaceAppearance"); I[197].Name = "Look"
  I[197]:SetAttribute("SimPath", "ScarChip5.Look")
  soft(I[197], "Color", Color3.new(0.4421, 0.416, 0.4362))
  I[197].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[197], tex(assets, "sim:stone_cel__em"))
  soft(I[197], "EmissiveStrength", 0.25)
  soft(I[197], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[197].Parent = I[196]
  I[198] = meshPart(assets, "sim:rock_0"); I[198].Name = "ScarChip6"
  I[198]:SetAttribute("SimPath", "ScarChip6")
  soft(I[198], "CFrame", CFrame.new(-0.0913, 0.9248, -0.5288, 0.4891, 0, 0.8723, 0.2969, 0.9403, -0.1664, -0.8202, 0.3403, 0.4599))
  soft(I[198], "Size", Vector3.new(0.9873, 0.781, 0.9261))
  soft(I[198], "Color", Color3.new(1, 1, 1))
  soft(I[198], "Material", Enum.Material.SmoothPlastic)
  soft(I[198], "Transparency", 1)
  pcall(function() I[198].DoubleSided = true end)
  I[198].Anchored = true; I[198].CanCollide = false; I[198].CanQuery = false; I[198].CanTouch = false; I[198].CastShadow = false
  I[198].Parent = folder
  I[199] = Instance.new("SurfaceAppearance"); I[199].Name = "Look"
  I[199]:SetAttribute("SimPath", "ScarChip6.Look")
  soft(I[199], "Color", Color3.new(0.5096, 0.3905, 0.3441))
  I[199].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[199], tex(assets, "sim:stone_cel__em"))
  soft(I[199], "EmissiveStrength", 0.25)
  soft(I[199], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[199].Parent = I[198]
  I[200] = Instance.new("ParticleEmitter"); I[200].Name = "Tail"
  I[200]:SetAttribute("SimPath", "ScarChip6.Tail")
  soft(I[200], "Brightness", 8)
  soft(I[200], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[200], "Enabled", true)
  soft(I[200], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[200], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[200], "FlipbookBlendFrames", false)
  soft(I[200], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[200], "LightEmission", 0.3)
  soft(I[200], "LightInfluence", 0)
  soft(I[200], "Rate", 0)
  soft(I[200], "Rotation", NumberRange.new(0, 360))
  soft(I[200], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3792, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[200], "Speed", NumberRange.new(0, 0))
  I[200].Texture = tex(assets, "sim:fire_cel_4x4")
  I[200].Rate = 0
  I[200].Parent = I[198]
  I[201] = meshPart(assets, "sim:rock_1"); I[201].Name = "ScarChip7"
  I[201]:SetAttribute("SimPath", "ScarChip7")
  soft(I[201], "CFrame", CFrame.new(-0.3098, 1.0464, -0.5558, 0.0089, 0, 1, 0.475, -0.88, -0.0042, 0.8799, 0.475, -0.0078))
  soft(I[201], "Size", Vector3.new(0.7688, 0.3726, 0.471))
  soft(I[201], "Color", Color3.new(1, 1, 1))
  soft(I[201], "Material", Enum.Material.SmoothPlastic)
  soft(I[201], "Transparency", 1)
  pcall(function() I[201].DoubleSided = true end)
  I[201].Anchored = true; I[201].CanCollide = false; I[201].CanQuery = false; I[201].CanTouch = false; I[201].CastShadow = false
  I[201].Parent = folder
  I[202] = Instance.new("SurfaceAppearance"); I[202].Name = "Look"
  I[202]:SetAttribute("SimPath", "ScarChip7.Look")
  soft(I[202], "Color", Color3.new(0.5362, 0.4654, 0.3899))
  I[202].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[202], tex(assets, "sim:stone_cel__em"))
  soft(I[202], "EmissiveStrength", 0.25)
  soft(I[202], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[202].Parent = I[201]
  I[203] = Instance.new("Part"); I[203].Name = "ScarEmbers"
  I[203]:SetAttribute("SimPath", "ScarEmbers")
  soft(I[203], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[203], "Size", Vector3.new(5.6, 0.4, 5.6))
  soft(I[203], "Transparency", 1)
  I[203].Anchored = true; I[203].CanCollide = false; I[203].CanQuery = false; I[203].CanTouch = false; I[203].CastShadow = false
  I[203].Parent = folder
  I[204] = Instance.new("ParticleEmitter"); I[204].Name = "Up"
  I[204]:SetAttribute("SimPath", "ScarEmbers.Up")
  soft(I[204], "Acceleration", Vector3.new(0, 2.091, 0))
  soft(I[204], "Brightness", 8)
  soft(I[204], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[204], "Drag", 0.738)
  soft(I[204], "Enabled", true)
  soft(I[204], "Lifetime", NumberRange.new(0.9, 1.95))
  soft(I[204], "LightEmission", 1)
  soft(I[204], "LightInfluence", 0)
  soft(I[204], "Rate", 0)
  soft(I[204], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[204], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.225, 0.09), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[204], "Speed", NumberRange.new(2.2134, 6.6401))
  I[204].Texture = tex(assets, "sim:glow_soft")
  I[204].Rate = 0
  I[204].Parent = I[203]
  I[205] = meshPart(assets, "sim:of_egg_top"); I[205].Name = "Hat"
  I[205]:SetAttribute("SimPath", "Hat")
  soft(I[205], "CFrame", CFrame.new(0, 2.1967, -0.0393, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[205], "Size", Vector3.new(1.4908, 1.6065, 1.5695))
  soft(I[205], "Color", Color3.new(1, 1, 1))
  soft(I[205], "Material", Enum.Material.SmoothPlastic)
  soft(I[205], "Transparency", 1)
  pcall(function() I[205].DoubleSided = true end)
  I[205].Anchored = true; I[205].CanCollide = false; I[205].CanQuery = false; I[205].CanTouch = false; I[205].CastShadow = false
  I[205].Parent = folder
  I[206] = Instance.new("SurfaceAppearance"); I[206].Name = "Look"
  I[206]:SetAttribute("SimPath", "Hat.Look")
  I[206].ColorMap = tex(assets, "sim:of_egg_color")
  I[206].Parent = I[205]
  I[207] = Instance.new("Part"); I[207].Name = "Clonk"
  I[207]:SetAttribute("SimPath", "Clonk")
  soft(I[207], "CFrame", CFrame.new(0, 2.95, 0.05, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[207], "Size", Vector3.new(0.48, 0.48, 0.48))
  soft(I[207], "Transparency", 1)
  soft(I[207], "Shape", Enum.PartType.Ball)
  I[207].Anchored = true; I[207].CanCollide = false; I[207].CanQuery = false; I[207].CanTouch = false; I[207].CastShadow = false
  I[207].Parent = folder
  I[208] = Instance.new("Attachment"); I[208].Name = "A"
  I[208]:SetAttribute("SimPath", "Clonk.A")
  soft(I[208], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[208].Parent = I[207]
  I[209] = Instance.new("ParticleEmitter"); I[209].Name = "Flash"
  I[209]:SetAttribute("SimPath", "Clonk.A.Flash")
  soft(I[209], "Brightness", 4)
  soft(I[209], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[209], "Enabled", true)
  soft(I[209], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[209], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[209], "FlipbookStartRandom", true)
  soft(I[209], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[209], "LightEmission", 1)
  soft(I[209], "LightInfluence", 0)
  soft(I[209], "Rate", 0)
  soft(I[209], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 1.35, 0)}))
  soft(I[209], "Speed", NumberRange.new(0, 0))
  I[209].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[209], "ZOffset", 6)
  I[209].Rate = 0
  I[209].Parent = I[208]
  I[210] = Instance.new("ParticleEmitter"); I[210].Name = "Burst"
  I[210]:SetAttribute("SimPath", "Clonk.A.Burst")
  soft(I[210], "Brightness", 8)
  soft(I[210], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[210], "Enabled", true)
  soft(I[210], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[210], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[210], "FlipbookBlendFrames", false)
  soft(I[210], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[210], "LightInfluence", 0)
  soft(I[210], "Rate", 0)
  soft(I[210], "Rotation", NumberRange.new(0, 360))
  soft(I[210], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0), NumberSequenceKeypoint.new(1, 2.25, 0)}))
  soft(I[210], "Speed", NumberRange.new(0, 0))
  I[210].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[210], "ZOffset", 3)
  I[210].Rate = 0
  I[210].Parent = I[208]
  I[211] = Instance.new("ParticleEmitter"); I[211].Name = "Dark"
  I[211]:SetAttribute("SimPath", "Clonk.A.Dark")
  soft(I[211], "Brightness", 3)
  soft(I[211], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[211], "Enabled", true)
  soft(I[211], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[211], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[211], "FlipbookBlendFrames", false)
  soft(I[211], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[211], "LightInfluence", 0)
  soft(I[211], "Rate", 0)
  soft(I[211], "Rotation", NumberRange.new(0, 360))
  soft(I[211], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 2.55, 0)}))
  soft(I[211], "Speed", NumberRange.new(0, 0))
  I[211].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[211], "ZOffset", 0.5)
  I[211].Rate = 0
  I[211].Parent = I[208]
  I[212] = Instance.new("ParticleEmitter"); I[212].Name = "Bolt"
  I[212]:SetAttribute("SimPath", "Clonk.A.Bolt")
  soft(I[212], "Brightness", 6)
  soft(I[212], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[212], "Enabled", true)
  soft(I[212], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[212], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[212], "FlipbookStartRandom", true)
  soft(I[212], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[212], "LightEmission", 1)
  soft(I[212], "LightInfluence", 0)
  soft(I[212], "Rate", 0)
  soft(I[212], "Rotation", NumberRange.new(0, 360))
  soft(I[212], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.05, 0.3), NumberSequenceKeypoint.new(1, 1.8, 0.45)}))
  soft(I[212], "Speed", NumberRange.new(0, 0))
  I[212].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[212], "ZOffset", 4)
  I[212].Rate = 0
  I[212].Parent = I[208]
  I[213] = Instance.new("ParticleEmitter"); I[213].Name = "Clang"
  I[213]:SetAttribute("SimPath", "Clonk.A.Clang")
  soft(I[213], "Brightness", 6)
  soft(I[213], "Enabled", true)
  soft(I[213], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[213], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[213], "FlipbookStartRandom", true)
  soft(I[213], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[213], "LightInfluence", 0)
  soft(I[213], "Rate", 0)
  soft(I[213], "Rotation", NumberRange.new(-25, 25))
  soft(I[213], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.25, 1.65, 0), NumberSequenceKeypoint.new(0.8, 1.425, 0), NumberSequenceKeypoint.new(1, 0.15, 0)}))
  soft(I[213], "Speed", NumberRange.new(0, 0))
  I[213].Texture = tex(assets, "sim:of_clang_2x2")
  soft(I[213], "ZOffset", 5)
  I[213].Rate = 0
  I[213].Parent = I[208]
  I[214] = Instance.new("ParticleEmitter"); I[214].Name = "Needles"
  I[214]:SetAttribute("SimPath", "Clonk.Needles")
  soft(I[214], "Brightness", 4.5)
  soft(I[214], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[214], "Drag", 3.689)
  soft(I[214], "Enabled", true)
  soft(I[214], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[214], "LightEmission", 0.5)
  soft(I[214], "LightInfluence", 0)
  soft(I[214], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[214], "Rate", 0)
  soft(I[214], "Rotation", NumberRange.new(90, 90))
  soft(I[214], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[214], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.375, 0.135), NumberSequenceKeypoint.new(0.6, 0.255, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[214], "Speed", NumberRange.new(9.2961, 18.1496))
  soft(I[214], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[214].Texture = tex(assets, "sim:spark_needle")
  soft(I[214], "ZOffset", 2)
  I[214].Rate = 0
  I[214].Parent = I[207]
  I[215] = Instance.new("ParticleEmitter"); I[215].Name = "Fire"
  I[215]:SetAttribute("SimPath", "Clonk.Fire")
  soft(I[215], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[215], "Brightness", 7)
  soft(I[215], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[215], "Drag", 2.951)
  soft(I[215], "Enabled", true)
  soft(I[215], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[215], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[215], "FlipbookBlendFrames", false)
  soft(I[215], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[215], "LightInfluence", 0)
  soft(I[215], "Rate", 0)
  soft(I[215], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[215], "Rotation", NumberRange.new(0, 360))
  soft(I[215], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[215], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.24, 0), NumberSequenceKeypoint.new(0.3, 0.75, 0.21), NumberSequenceKeypoint.new(1, 0.18, 0)}))
  soft(I[215], "Speed", NumberRange.new(1.992, 5.3121))
  I[215].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[215], "ZOffset", 1.5)
  I[215].Rate = 0
  I[215].Parent = I[207]
  I[216] = Instance.new("ParticleEmitter"); I[216].Name = "Smoke"
  I[216]:SetAttribute("SimPath", "Clonk.Smoke")
  soft(I[216], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[216], "Brightness", 3)
  soft(I[216], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[216], "Drag", 2.213)
  soft(I[216], "Enabled", true)
  soft(I[216], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[216], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[216], "FlipbookBlendFrames", false)
  soft(I[216], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[216], "LightInfluence", 0.1)
  soft(I[216], "Rate", 0)
  soft(I[216], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[216], "Rotation", NumberRange.new(0, 360))
  soft(I[216], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[216], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0), NumberSequenceKeypoint.new(1, 0.975, 0.225)}))
  soft(I[216], "Speed", NumberRange.new(1.328, 3.32))
  I[216].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[216], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[216], "ZOffset", -1)
  I[216].Rate = 0
  I[216].Parent = I[207]
  I[217] = Instance.new("Part"); I[217].Name = "ClonkSky"
  I[217]:SetAttribute("SimPath", "ClonkSky")
  soft(I[217], "CFrame", CFrame.new(0, 2.95, 0.05, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[217], "Size", Vector3.new(1, 1, 1))
  soft(I[217], "Transparency", 1)
  I[217].Anchored = true; I[217].CanCollide = false; I[217].CanQuery = false; I[217].CanTouch = false; I[217].CastShadow = false
  I[217].Parent = folder
  I[218] = Instance.new("Attachment"); I[218].Name = "A"
  I[218]:SetAttribute("SimPath", "ClonkSky.A")
  soft(I[218], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[218].Parent = I[217]
  I[219] = Instance.new("ParticleEmitter"); I[219].Name = "Up"
  I[219]:SetAttribute("SimPath", "ClonkSky.A.Up")
  soft(I[219], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[219], "Brightness", 4)
  soft(I[219], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[219], "Drag", 1.623)
  soft(I[219], "Enabled", true)
  soft(I[219], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[219], "LightEmission", 1)
  soft(I[219], "LightInfluence", 0)
  soft(I[219], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[219], "Rate", 0)
  soft(I[219], "Rotation", NumberRange.new(90, 90))
  soft(I[219], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0.4), NumberSequenceKeypoint.new(0.4, 0.225, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[219], "Speed", NumberRange.new(7.5254, 16.3789))
  soft(I[219], "SpreadAngle", Vector2.new(40, 40))
  soft(I[219], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[219].Texture = tex(assets, "sim:spark_needle")
  soft(I[219], "ZOffset", 1)
  I[219].Rate = 0
  I[219].Parent = I[218]
  I[220] = Instance.new("ParticleEmitter"); I[220].Name = "Drops"
  I[220]:SetAttribute("SimPath", "ClonkSky.A.Drops")
  soft(I[220], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[220], "Brightness", 9)
  soft(I[220], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[220], "Drag", 0.738)
  soft(I[220], "Enabled", true)
  soft(I[220], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[220], "LightEmission", 1)
  soft(I[220], "LightInfluence", 0)
  soft(I[220], "Rate", 0)
  soft(I[220], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[220], "Speed", NumberRange.new(3.5414, 10.1815))
  soft(I[220], "SpreadAngle", Vector2.new(65, 65))
  I[220].Texture = tex(assets, "sim:glow_soft")
  I[220].Rate = 0
  I[220].Parent = I[218]
  I[221] = Instance.new("Part"); I[221].Name = "ClonkB"
  I[221]:SetAttribute("SimPath", "ClonkB")
  soft(I[221], "CFrame", CFrame.new(0, 2.95, 0.05, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[221], "Size", Vector3.new(1, 1, 1))
  soft(I[221], "Transparency", 1)
  I[221].Anchored = true; I[221].CanCollide = false; I[221].CanQuery = false; I[221].CanTouch = false; I[221].CastShadow = false
  I[221].Parent = folder
  I[222] = Instance.new("Attachment"); I[222].Name = "A"
  I[222]:SetAttribute("SimPath", "ClonkB.A")
  soft(I[222], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[222].Parent = I[221]
  I[223] = Instance.new("ParticleEmitter"); I[223].Name = "Ring0"
  I[223]:SetAttribute("SimPath", "ClonkB.A.Ring0")
  soft(I[223], "Brightness", 5)
  soft(I[223], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[223], "Enabled", true)
  soft(I[223], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[223], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[223], "FlipbookBlendFrames", false)
  soft(I[223], "Lifetime", NumberRange.new(0.6, 0.6))
  soft(I[223], "LightEmission", 0.2)
  soft(I[223], "LightInfluence", 0)
  soft(I[223], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[223], "Rate", 0)
  soft(I[223], "Rotation", NumberRange.new(0, 360))
  soft(I[223], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.5, 2.125, 0), NumberSequenceKeypoint.new(1, 2.5, 0)}))
  soft(I[223], "Speed", NumberRange.new(0.0074, 0.0074))
  I[223].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[223], "ZOffset", 0.5)
  I[223].Rate = 0
  I[223].Parent = I[222]
  I[224] = Instance.new("ParticleEmitter"); I[224].Name = "Ring1"
  I[224]:SetAttribute("SimPath", "ClonkB.A.Ring1")
  soft(I[224], "Brightness", 2.5)
  soft(I[224], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.8, 0.72))}))
  soft(I[224], "Enabled", true)
  soft(I[224], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[224], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[224], "FlipbookBlendFrames", false)
  soft(I[224], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[224], "LightEmission", 0.2)
  soft(I[224], "LightInfluence", 0)
  soft(I[224], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[224], "Rate", 0)
  soft(I[224], "Rotation", NumberRange.new(0, 360))
  soft(I[224], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7, 0), NumberSequenceKeypoint.new(0.5, 2.975, 0), NumberSequenceKeypoint.new(1, 3.5, 0)}))
  soft(I[224], "Speed", NumberRange.new(0.0074, 0.0074))
  I[224].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[224], "ZOffset", 0.5)
  I[224].Rate = 0
  I[224].Parent = I[222]
  I[225] = Instance.new("Part"); I[225].Name = "Eye0"
  I[225]:SetAttribute("SimPath", "Eye0")
  soft(I[225], "CFrame", CFrame.new(0.36, 1.9, -0.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[225], "Size", Vector3.new(1, 1, 1))
  soft(I[225], "Transparency", 1)
  I[225].Anchored = true; I[225].CanCollide = false; I[225].CanQuery = false; I[225].CanTouch = false; I[225].CastShadow = false
  I[225].Parent = folder
  I[226] = Instance.new("Attachment"); I[226].Name = "A"
  I[226]:SetAttribute("SimPath", "Eye0.A")
  soft(I[226], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[226].Parent = I[225]
  I[227] = Instance.new("ParticleEmitter"); I[227].Name = "Glint"
  I[227]:SetAttribute("SimPath", "Eye0.A.Glint")
  soft(I[227], "Brightness", 4)
  soft(I[227], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.8, 0.72))}))
  soft(I[227], "Enabled", true)
  soft(I[227], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[227], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[227], "FlipbookStartRandom", true)
  soft(I[227], "Lifetime", NumberRange.new(0.3, 0.3))
  soft(I[227], "LightEmission", 1)
  soft(I[227], "LightInfluence", 0)
  soft(I[227], "Rate", 0)
  soft(I[227], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.15, 0), NumberSequenceKeypoint.new(0.3, 1.3, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[227], "Speed", NumberRange.new(0, 0))
  I[227].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[227], "ZOffset", 2)
  I[227].Rate = 0
  I[227].Parent = I[226]
  I[228] = Instance.new("Part"); I[228].Name = "Eye1"
  I[228]:SetAttribute("SimPath", "Eye1")
  soft(I[228], "CFrame", CFrame.new(-0.36, 1.9, -0.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[228], "Size", Vector3.new(1, 1, 1))
  soft(I[228], "Transparency", 1)
  I[228].Anchored = true; I[228].CanCollide = false; I[228].CanQuery = false; I[228].CanTouch = false; I[228].CastShadow = false
  I[228].Parent = folder
  I[229] = Instance.new("Attachment"); I[229].Name = "A"
  I[229]:SetAttribute("SimPath", "Eye1.A")
  soft(I[229], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[229].Parent = I[228]
  I[230] = Instance.new("ParticleEmitter"); I[230].Name = "Glint"
  I[230]:SetAttribute("SimPath", "Eye1.A.Glint")
  soft(I[230], "Brightness", 4)
  soft(I[230], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.8, 0.72))}))
  soft(I[230], "Enabled", true)
  soft(I[230], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[230], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[230], "FlipbookStartRandom", true)
  soft(I[230], "Lifetime", NumberRange.new(0.3, 0.3))
  soft(I[230], "LightEmission", 1)
  soft(I[230], "LightInfluence", 0)
  soft(I[230], "Rate", 0)
  soft(I[230], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.15, 0), NumberSequenceKeypoint.new(0.3, 1.3, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[230], "Speed", NumberRange.new(0, 0))
  I[230].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[230], "ZOffset", 2)
  I[230].Rate = 0
  I[230].Parent = I[229]
  I[231] = Instance.new("Part"); I[231].Name = "Late0"
  I[231]:SetAttribute("SimPath", "Late0")
  soft(I[231], "CFrame", CFrame.new(0, 1.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[231], "Size", Vector3.new(7.2, 2.4, 7.2))
  soft(I[231], "Transparency", 1)
  I[231].Anchored = true; I[231].CanCollide = false; I[231].CanQuery = false; I[231].CanTouch = false; I[231].CastShadow = false
  I[231].Parent = folder
  I[232] = Instance.new("ParticleEmitter"); I[232].Name = "Mote"
  I[232]:SetAttribute("SimPath", "Late0.Mote")
  soft(I[232], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[232], "Brightness", 6)
  soft(I[232], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[232], "Drag", 0.6)
  soft(I[232], "Enabled", true)
  soft(I[232], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[232], "LightEmission", 1)
  soft(I[232], "LightInfluence", 0)
  soft(I[232], "Rate", 0)
  soft(I[232], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[232], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.168, 0.064), NumberSequenceKeypoint.new(0.7, 0.12, 0.048), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[232], "Speed", NumberRange.new(0.4, 1.6))
  I[232].Texture = tex(assets, "sim:glow_soft")
  I[232].Rate = 0
  I[232].Parent = I[231]
  I[233] = Instance.new("ParticleEmitter"); I[233].Name = "Wink"
  I[233]:SetAttribute("SimPath", "Late0.Wink")
  soft(I[233], "Brightness", 4)
  soft(I[233], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[233], "Enabled", true)
  soft(I[233], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[233], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[233], "FlipbookStartRandom", true)
  soft(I[233], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[233], "LightEmission", 0.9)
  soft(I[233], "LightInfluence", 0)
  soft(I[233], "Rate", 0)
  soft(I[233], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[233], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.6, 0.2), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[233], "Speed", NumberRange.new(0.1, 0.1))
  I[233].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[233], "ZOffset", 2)
  I[233].Rate = 0
  I[233].Parent = I[231]
  I[234] = Instance.new("Part"); I[234].Name = "Late0Floor"
  I[234]:SetAttribute("SimPath", "Late0Floor")
  soft(I[234], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[234], "Size", Vector3.new(1, 1, 1))
  soft(I[234], "Transparency", 1)
  I[234].Anchored = true; I[234].CanCollide = false; I[234].CanQuery = false; I[234].CanTouch = false; I[234].CastShadow = false
  I[234].Parent = folder
  I[235] = Instance.new("Attachment"); I[235].Name = "A"
  I[235]:SetAttribute("SimPath", "Late0Floor.A")
  soft(I[235], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[235].Parent = I[234]
  I[236] = Instance.new("ParticleEmitter"); I[236].Name = "Ring"
  I[236]:SetAttribute("SimPath", "Late0Floor.A.Ring")
  soft(I[236], "Brightness", 4)
  soft(I[236], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[236], "Enabled", true)
  soft(I[236], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[236], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[236], "FlipbookBlendFrames", false)
  soft(I[236], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[236], "LightEmission", 0.4)
  soft(I[236], "LightInfluence", 0)
  soft(I[236], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[236], "Rate", 0)
  soft(I[236], "Rotation", NumberRange.new(0, 360))
  soft(I[236], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2, 0), NumberSequenceKeypoint.new(0.4, 6.8, 0), NumberSequenceKeypoint.new(1, 9.6, 0)}))
  soft(I[236], "Speed", NumberRange.new(0.01, 0.01))
  I[236].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[236], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[236].Rate = 0
  I[236].Parent = I[235]
  I[237] = Instance.new("ParticleEmitter"); I[237].Name = "Pool"
  I[237]:SetAttribute("SimPath", "Late0Floor.A.Pool")
  soft(I[237], "Brightness", 2)
  soft(I[237], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[237], "Enabled", true)
  soft(I[237], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[237], "LightEmission", 0.8)
  soft(I[237], "LightInfluence", 0)
  soft(I[237], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[237], "Rate", 0)
  soft(I[237], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.8, 0), NumberSequenceKeypoint.new(1, 6.8, 0)}))
  soft(I[237], "Speed", NumberRange.new(0.01, 0.01))
  I[237].Texture = tex(assets, "sim:glow_falloff")
  soft(I[237], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[237].Rate = 0
  I[237].Parent = I[235]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind0.T0" then I[73].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind0.T1" then I[73].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind1.T0" then I[77].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind1.T1" then I[77].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind2.T0" then I[81].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind2.T1" then I[81].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind3.T0" then I[85].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind3.T1" then I[85].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind4.T0" then I[89].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind4.T1" then I[89].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[122].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[122].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[123].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[123].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[124].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[124].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T0" then I[128].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T1" then I[128].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T0" then I[132].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T1" then I[132].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T0" then I[136].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T1" then I[136].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T0" then I[140].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T1" then I[140].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(5.6, 5.4, -12), Vector3.new(0, 3.1, 0)); cam.FieldOfView = 54 end
  task.delay(0.0400, function() local x = find(h, "Dial0"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.0400, function() local x = find(h, "Dial0"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.52, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(12, 0.05, 12)}):Play() end)
  task.delay(0.0400, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(78 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.1600, function() local x = find(h, "Power0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.1600, function() local x = find(h, "Power0"); TweenService:Create(x, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.32, 0.22, 4.32)}):Play() end)
  task.delay(0.1800, function() local x = find(h, "Dial1"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.1800, function() local x = find(h, "Dial1"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.52, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(8.64, 0.05, 8.64)}):Play() end)
  task.delay(0.1800, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-195 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.2000, function() local x = find(h, "Band"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.2000, function() local x = find(h, "BandGlow"); if not x then return end; x.Transparency = 0.88 end)
  task.delay(0.2000, function() local x = find(h, "Band"); x.Size = Vector3.new(0.8093, 0.108, 0.8099); TweenService:Create(x, TweenInfo.new(0.36, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.6976, 0.36, 2.6997)}):Play() end)
  task.delay(0.2000, function() local x = find(h, "BandGlow"); x.Size = Vector3.new(0.8335, 0.1112, 0.8342); TweenService:Create(x, TweenInfo.new(0.36, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.7785, 0.3708, 2.7807)}):Play() end)
  task.delay(0.2000, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.2000, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.2400, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(78 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.2600, function() local x = find(h, "ClickL0.L"); if not x then return end; x.Brightness = 0.6 end)
  task.delay(0.2800, function() local x = find(h, "Power0On.Spit"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.2800, function() local x = find(h, "Click0.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.2800, function() local x = find(h, "Click0.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.2800, function() if h.screen == false then return end; camfx("shake", {amp = 0.06, freq = 30, time = 0.14}) end)
  task.delay(0.3200, function() local x = find(h, "Dial2"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.3200, function() local x = find(h, "Dial2"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.52, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.32, 0.05, 4.32)}):Play() end)
  task.delay(0.3200, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(390 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.3200, function() local x = find(h, "Click0Dust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.3800, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-195 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.3800, function() local x = find(h, "ClickL0.L"); TweenService:Create(x, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(0.4000, function() local x = find(h, "Seam.Leak"); if not x then return end; x.Rate = 30.12 end)
  task.delay(0.4000, function() local x = find(h, "Seam.Leak"); if not x then return end; x.Enabled = true task.delay(0.9, function() local x = find(h, "Seam.Leak"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.4400, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(78 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.4800, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.4800, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.5200, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(390 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.5600, function() local x = find(h, "Power1"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.5600, function() local x = find(h, "Power1"); TweenService:Create(x, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.76, 0.22, 4.76)}):Play() end)
  task.delay(0.5800, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-195 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.6400, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(78 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.6600, function() local x = find(h, "ClickL1.L"); if not x then return end; x.Brightness = 0.72 end)
  task.delay(0.6800, function() local x = find(h, "Power1On.Spit"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6800, function() local x = find(h, "Click1.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6800, function() local x = find(h, "Click1.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6800, function() if h.screen == false then return end; camfx("shake", {amp = 0.09, freq = 30, time = 0.14}) end)
  task.delay(0.7040, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.7040, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.7200, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(390 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.7200, function() local x = find(h, "Click1Dust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7800, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-195 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.7800, function() local x = find(h, "ClickL1.L"); TweenService:Create(x, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(0.8000, function() local x = find(h, "Wind0"); local P = {Vector3.new(4.4, 0.4, 0), Vector3.new(4.191, 0.436, 0.891), Vector3.new(3.809, 0.473, 1.696), Vector3.new(3.28, 0.509, 2.383), Vector3.new(2.636, 0.545, 2.928), Vector3.new(1.912, 0.582, 3.312), Vector3.new(1.146, 0.618, 3.528), Vector3.new(0.376, 0.655, 3.574), Vector3.new(-0.364, 0.691, 3.46), Vector3.new(-1.039, 0.727, 3.199), Vector3.new(-1.624, 0.764, 2.813), Vector3.new(-2.097, 0.8, 2.329), Vector3.new(-2.442, 0.836, 1.774), Vector3.new(-2.652, 0.873, 1.181), Vector3.new(-2.727, 0.909, 0.58), Vector3.new(-2.673, 0.945, 0), Vector3.new(-2.502, 0.982, -0.532), Vector3.new(-2.231, 1.018, -0.993), Vector3.new(-1.883, 1.055, -1.368), Vector3.new(-1.48, 1.091, -1.644), Vector3.new(-1.048, 1.127, -1.816), Vector3.new(-0.612, 1.164, -1.885), Vector3.new(-0.195, 1.2, -1.856), Vector3.new(0.183, 1.236, -1.742), Vector3.new(0.506, 1.273, -1.556), Vector3.new(0.761, 1.309, -1.317), Vector3.new(0.941, 1.345, -1.045), Vector3.new(1.044, 1.382, -0.759), Vector3.new(1.074, 1.418, -0.478), Vector3.new(1.037, 1.455, -0.221), Vector3.new(0.945, 1.491, 0), Vector3.new(0.812, 1.527, 0.173), Vector3.new(0.653, 1.564, 0.291), Vector3.new(0.485, 1.6, 0.353)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.16, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8000, function() local x = find(h, "Wind0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.8000, function() local x = find(h, "Wind2"); local P = {Vector3.new(-3.56, 0.4, 2.586), Vector3.new(-3.914, 0.436, 1.743), Vector3.new(-4.079, 0.473, 0.867), Vector3.new(-4.055, 0.509, 0), Vector3.new(-3.853, 0.545, -0.819), Vector3.new(-3.494, 0.582, -1.555), Vector3.new(-3.001, 0.618, -2.18), Vector3.new(-2.405, 0.655, -2.671), Vector3.new(-1.739, 0.691, -3.013), Vector3.new(-1.039, 0.727, -3.199), Vector3.new(-0.34, 0.764, -3.231), Vector3.new(0.328, 0.8, -3.116), Vector3.new(0.933, 0.836, -2.87), Vector3.new(1.452, 0.873, -2.514), Vector3.new(1.865, 0.909, -2.072), Vector3.new(2.162, 0.945, -1.571), Vector3.new(2.336, 0.982, -1.04), Vector3.new(2.389, 1.018, -0.508), Vector3.new(2.327, 1.055, 0), Vector3.new(2.164, 1.091, 0.46), Vector3.new(1.916, 1.127, 0.853), Vector3.new(1.603, 1.164, 1.165), Vector3.new(1.249, 1.2, 1.387), Vector3.new(0.876, 1.236, 1.517), Vector3.new(0.506, 1.273, 1.556), Vector3.new(0.159, 1.309, 1.513), Vector3.new(-0.147, 1.345, 1.398), Vector3.new(-0.399, 1.382, 1.228), Vector3.new(-0.588, 1.418, 1.018), Vector3.new(-0.71, 1.455, 0.788), Vector3.new(-0.765, 1.491, 0.556), Vector3.new(-0.759, 1.527, 0.338), Vector3.new(-0.7, 1.564, 0.149), Vector3.new(-0.6, 1.6, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.16, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8000, function() local x = find(h, "Wind2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.8000, function() local x = find(h, "Wind4"); local P = {Vector3.new(1.36, 0.4, -4.185), Vector3.new(2.142, 0.436, -3.711), Vector3.new(2.79, 0.473, -3.099), Vector3.new(3.28, 0.509, -2.383), Vector3.new(3.599, 0.545, -1.602), Vector3.new(3.741, 0.582, -0.795), Vector3.new(3.709, 0.618, 0), Vector3.new(3.515, 0.655, 0.747), Vector3.new(3.178, 0.691, 1.415), Vector3.new(2.721, 0.727, 1.977), Vector3.new(2.174, 0.764, 2.414), Vector3.new(1.567, 0.8, 2.714), Vector3.new(0.933, 0.836, 2.87), Vector3.new(0.303, 0.873, 2.887), Vector3.new(-0.291, 0.909, 2.773), Vector3.new(-0.826, 0.945, 2.542), Vector3.new(-1.279, 0.982, 2.215), Vector3.new(-1.634, 1.018, 1.815), Vector3.new(-1.883, 1.055, 1.368), Vector3.new(-2.021, 1.091, 0.9), Vector3.new(-2.051, 1.127, 0.436), Vector3.new(-1.982, 1.164, 0), Vector3.new(-1.826, 1.2, -0.388), Vector3.new(-1.6, 1.236, -0.712), Vector3.new(-1.324, 1.273, -0.962), Vector3.new(-1.018, 1.309, -1.13), Vector3.new(-0.703, 1.345, -1.218), Vector3.new(-0.399, 1.382, -1.228), Vector3.new(-0.123, 1.418, -1.169), Vector3.new(0.111, 1.455, -1.055), Vector3.new(0.292, 1.491, -0.899), Vector3.new(0.415, 1.527, -0.719), Vector3.new(0.479, 1.564, -0.531), Vector3.new(0.485, 1.6, -0.353)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.16, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8000, function() local x = find(h, "Wind4.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.8400, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(78 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.8832, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.8832, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.9000, function() local x = find(h, "Wind1"); local P = {Vector3.new(1.36, 0.4, 4.185), Vector3.new(0.448, 0.436, 4.261), Vector3.new(-0.436, 0.473, 4.147), Vector3.new(-1.253, 0.509, 3.856), Vector3.new(-1.97, 0.545, 3.412), Vector3.new(-2.559, 0.582, 2.842), Vector3.new(-3.001, 0.618, 2.18), Vector3.new(-3.283, 0.655, 1.462), Vector3.new(-3.403, 0.691, 0.723), Vector3.new(-3.364, 0.727, 0), Vector3.new(-3.177, 0.764, -0.675), Vector3.new(-2.862, 0.8, -1.274), Vector3.new(-2.442, 0.836, -1.774), Vector3.new(-1.943, 0.873, -2.157), Vector3.new(-1.394, 0.909, -2.414), Vector3.new(-0.826, 0.945, -2.542), Vector3.new(-0.267, 0.982, -2.544), Vector3.new(0.255, 1.018, -2.429), Vector3.new(0.719, 1.055, -2.213), Vector3.new(1.106, 1.091, -1.916), Vector3.new(1.403, 1.127, -1.558), Vector3.new(1.603, 1.164, -1.165), Vector3.new(1.705, 1.2, -0.759), Vector3.new(1.713, 1.236, -0.364), Vector3.new(1.636, 1.273, 0), Vector3.new(1.488, 1.309, 0.316), Vector3.new(1.285, 1.345, 0.572), Vector3.new(1.044, 1.382, 0.759), Vector3.new(0.787, 1.418, 0.874), Vector3.new(0.53, 1.455, 0.919), Vector3.new(0.292, 1.491, 0.899), Vector3.new(0.087, 1.527, 0.826), Vector3.new(-0.075, 1.564, 0.711), Vector3.new(-0.185, 1.6, 0.571)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1405, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9000, function() local x = find(h, "Wind1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.9000, function() local x = find(h, "Wind3"); local P = {Vector3.new(-3.56, 0.4, -2.586), Vector3.new(-2.867, 0.436, -3.184), Vector3.new(-2.085, 0.473, -3.611), Vector3.new(-1.253, 0.509, -3.856), Vector3.new(-0.412, 0.545, -3.918), Vector3.new(0.4, 0.582, -3.803), Vector3.new(1.146, 0.618, -3.528), Vector3.new(1.797, 0.655, -3.112), Vector3.new(2.328, 0.691, -2.585), Vector3.new(2.721, 0.727, -1.977), Vector3.new(2.968, 0.764, -1.321), Vector3.new(3.065, 0.8, -0.651), Vector3.new(3.018, 0.836, 0), Vector3.new(2.84, 0.873, 0.604), Vector3.new(2.547, 0.909, 1.134), Vector3.new(2.162, 0.945, 1.571), Vector3.new(1.711, 0.982, 1.901), Vector3.new(1.221, 1.018, 2.115), Vector3.new(0.719, 1.055, 2.213), Vector3.new(0.231, 1.091, 2.2), Vector3.new(-0.219, 1.127, 2.085), Vector3.new(-0.612, 1.164, 1.885), Vector3.new(-0.933, 1.2, 1.617), Vector3.new(-1.172, 1.236, 1.302), Vector3.new(-1.324, 1.273, 0.962), Vector3.new(-1.39, 1.309, 0.619), Vector3.new(-1.375, 1.345, 0.292), Vector3.new(-1.291, 1.382, 0), Vector3.new(-1.15, 1.418, -0.244), Vector3.new(-0.969, 1.455, -0.431), Vector3.new(-0.765, 1.491, -0.556), Vector3.new(-0.556, 1.527, -0.617), Vector3.new(-0.358, 1.564, -0.619), Vector3.new(-0.185, 1.6, -0.571)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1405, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9000, function() local x = find(h, "Wind3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.9200, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(390 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.9200, function() local x = find(h, "Power2"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.9200, function() local x = find(h, "Power2"); TweenService:Create(x, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(5.2, 0.22, 5.2)}):Play() end)
  task.delay(0.9800, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-195 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.0000, function() local x = find(h, "Roof0"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(1.0000, function() local x = find(h, "Roof0"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.52, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(8, 0.05, 8)}):Play() end)
  task.delay(1.0000, function() local x = find(h, "Roof0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(96 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.0000, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Rate = 82.82 end)
  task.delay(1.0000, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = true task.delay(0.9, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.0200, function() local x = find(h, "ClickL2.L"); if not x then return end; x.Brightness = 0.84 end)
  task.delay(1.0266, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.0266, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.0400, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(78 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.0400, function() local x = find(h, "Power2On.Spit"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0400, function() local x = find(h, "Click2.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0400, function() local x = find(h, "Click2.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0400, function() if h.screen == false then return end; camfx("shake", {amp = 0.12, freq = 30, time = 0.14}) end)
  task.delay(1.0800, function() local x = find(h, "Click2Dust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1000, function() local x = find(h, "Seam.Leak"); if not x then return end; x.Rate = 97.88 end)
  task.delay(1.1000, function() local x = find(h, "Seam.Leak"); if not x then return end; x.Enabled = true task.delay(0.9, function() local x = find(h, "Seam.Leak"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.1200, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(390 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.1200, function() local x = find(h, "Roof0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(96 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.1400, function() local x = find(h, "Roof1"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(1.1400, function() local x = find(h, "Roof1"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.52, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(5.76, 0.05, 5.76)}):Play() end)
  task.delay(1.1400, function() local x = find(h, "Roof1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-240 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.1400, function() local x = find(h, "ClickL2.L"); TweenService:Create(x, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(1.1412, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.1412, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.1800, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-195 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.2330, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.2330, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.2400, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(78 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.2400, function() local x = find(h, "Roof0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(96 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.2400, function() local x = find(h, "Power3"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(1.2400, function() local x = find(h, "Power3"); TweenService:Create(x, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.76, 0.22, 4.76)}):Play() end)
  task.delay(1.2600, function() local x = find(h, "Roof1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-240 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.2800, function() local x = find(h, "Roof2"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(1.2800, function() local x = find(h, "Roof2"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.52, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.88, 0.05, 2.88)}):Play() end)
  task.delay(1.2800, function() local x = find(h, "Roof2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(480 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.3064, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.3064, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.3200, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(390 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.3400, function() local x = find(h, "ClickL3.L"); if not x then return end; x.Brightness = 0.96 end)
  task.delay(1.3600, function() local x = find(h, "Roof0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(96 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.3600, function() local x = find(h, "Power3On.Spit"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3600, function() local x = find(h, "Click3.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3600, function() local x = find(h, "Click3.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3600, function() if h.screen == false then return end; camfx("shake", {amp = 0.15, freq = 30, time = 0.14}) end)
  task.delay(1.3744, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.3744, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.3800, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-195 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.3800, function() local x = find(h, "Roof1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-240 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.4000, function() local x = find(h, "Roof2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(480 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.4000, function() local x = find(h, "Click3Dust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4400, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(78 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.4424, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.4424, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.4600, function() local x = find(h, "ClickL3.L"); TweenService:Create(x, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(1.4800, function() local x = find(h, "Roof0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(96 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.5000, function() local x = find(h, "Roof1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-240 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.5104, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.5104, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.5200, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(390 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.5200, function() local x = find(h, "Roof2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(480 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.5200, function() local x = find(h, "Power4"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(1.5200, function() local x = find(h, "Power4"); TweenService:Create(x, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.32, 0.22, 4.32)}):Play() end)
  task.delay(1.5784, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.5784, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.5800, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-195 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.6000, function() local x = find(h, "Roof0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(96 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.6200, function() local x = find(h, "Roof1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-240 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.6200, function() local x = find(h, "ClickL4.L"); if not x then return end; x.Brightness = 1.08 end)
  task.delay(1.6400, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(78 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.6400, function() local x = find(h, "Roof2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(480 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.6400, function() local x = find(h, "Power4On.Spit"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.6400, function() local x = find(h, "Click4.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.6400, function() local x = find(h, "Click4.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.6400, function() if h.screen == false then return end; camfx("shake", {amp = 0.18, freq = 30, time = 0.14}) end)
  task.delay(1.6464, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.6464, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.6800, function() local x = find(h, "Power0"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.4, 0.3, 0.4)}):Play() end)
  task.delay(1.6800, function() local x = find(h, "Power1"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.4, 0.3, 0.4)}):Play() end)
  task.delay(1.6800, function() local x = find(h, "Power2"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.4, 0.3, 0.4)}):Play() end)
  task.delay(1.6800, function() local x = find(h, "Power3"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.4, 0.3, 0.4)}):Play() end)
  task.delay(1.6800, function() local x = find(h, "Power4"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.4, 0.3, 0.4)}):Play() end)
  task.delay(1.6800, function() local x = find(h, "Click4Dust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7144, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.7144, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.7200, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(390 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.7200, function() local x = find(h, "Roof0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(96 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.7400, function() local x = find(h, "Roof1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-240 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.7400, function() local x = find(h, "ClickL4.L"); TweenService:Create(x, TweenInfo.new(0.3545, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(1.7600, function() local x = find(h, "Roof2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(480 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.7800, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-195 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.7824, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.7824, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.8400, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(78 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.8400, function() local x = find(h, "Roof0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(96 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.8504, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.8504, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.8600, function() local x = find(h, "Roof1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-240 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.8800, function() local x = find(h, "Roof2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(480 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.9184, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.9184, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.9200, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0935); local ang = math.rad(417.112 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0935 then c:Disconnect() end end) end)
  task.delay(1.9600, function() local x = find(h, "Roof0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0805); local ang = math.rad(119.255 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0805 then c:Disconnect() end end) end)
  task.delay(1.9600, function() local x = find(h, "Wind0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.9600, function() local x = find(h, "Wind2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.9600, function() local x = find(h, "Wind4.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.9800, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.074); local ang = math.rad(-263.514 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.074 then c:Disconnect() end end) end)
  task.delay(1.9800, function() local x = find(h, "Roof1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.074); local ang = math.rad(-324.324 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.074 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Roof2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(711.111 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Power0"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.0000, function() local x = find(h, "Power1"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.0000, function() local x = find(h, "Power2"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.0000, function() local x = find(h, "Power3"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.0000, function() local x = find(h, "Power4"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.0000, function() local x = find(h, "Band"); TweenService:Create(x, TweenInfo.new(0.445, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(8.6322, 0.216, 8.6391)}):Play() end)
  task.delay(2.0000, function() local x = find(h, "BandGlow"); TweenService:Create(x, TweenInfo.new(0.445, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(8.8912, 0.2225, 8.8983)}):Play() end)
  task.delay(2.0000, function() local x = find(h, "Pop.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0000, function() local x = find(h, "Pop.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0000, function() local x = find(h, "Pop.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0000, function() local x = find(h, "Pop.A.Clang"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0000, function() local x = find(h, "Pop.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0000, function() local x = find(h, "Pop.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(24) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0000, function() local x = find(h, "PopSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(34) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0000, function() local x = find(h, "PopSky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(34) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0000, function() local x = find(h, "Floor.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0000, function() local x = find(h, "Floor.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0000, function() local x = find(h, "FloorDome"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(2.0000, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(24.3, 8.748, 24.3)}):Play() end)
  task.delay(2.0000, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 4.424, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 4.424, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.0000, function() local x = find(h, "FloorShell"); if not x then return end; x.Transparency = 0.86 end)
  task.delay(2.0000, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(22.356, 8.0482, 22.356)}):Play() end)
  task.delay(2.0000, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 4.0741, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 4.0741, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.0000, function() local x = find(h, "PillarOut"); if not x then return end; x.Enabled = true end)
  task.delay(2.0000, function() local x = find(h, "PillarOut"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 2.7}):Play() end)
  task.delay(2.0000, function() local x = find(h, "PillarOut"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1485, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.945}):Play() end)
  task.delay(2.0000, function() local x = find(h, "PillarMid"); if not x then return end; x.Enabled = true end)
  task.delay(2.0000, function() local x = find(h, "PillarMid"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 1.512}):Play() end)
  task.delay(2.0000, function() local x = find(h, "PillarMid"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1485, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.5292}):Play() end)
  task.delay(2.0000, function() local x = find(h, "PillarCore"); if not x then return end; x.Enabled = true end)
  task.delay(2.0000, function() local x = find(h, "PillarCore"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.54}):Play() end)
  task.delay(2.0000, function() local x = find(h, "PillarCore"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1485, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.189}):Play() end)
  task.delay(2.0000, function() local x = find(h, "Gear0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "Gear0"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(-0.087, 2.818, -0.522), Vector3.new(-0.173, 3.397, -1.043), Vector3.new(-0.26, 3.538, -1.565), Vector3.new(-0.347, 3.24, -2.087), Vector3.new(-0.433, 2.503, -2.609), Vector3.new(-0.52, 1.327, -3.13), Vector3.new(-0.578, 0.3, -3.478)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9702, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.3902); local ang = math.rad(374.674 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.3902 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear0Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.0000, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(-0.087, 2.818, -0.522), Vector3.new(-0.173, 3.397, -1.043), Vector3.new(-0.26, 3.538, -1.565), Vector3.new(-0.347, 3.24, -2.087), Vector3.new(-0.433, 2.503, -2.609), Vector3.new(-0.52, 1.327, -3.13), Vector3.new(-0.578, 0.3, -3.478)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9702, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.3902); local ang = math.rad(374.674 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.3902 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.0000, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Enabled = true task.delay(0.6551, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0000, function() local x = find(h, "Gear1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "Gear1"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(0.301, 2.468, -0.257), Vector3.new(0.603, 2.82, -0.514), Vector3.new(0.904, 2.858, -0.771), Vector3.new(1.205, 2.58, -1.029), Vector3.new(1.507, 1.988, -1.286), Vector3.new(1.808, 1.08, -1.543), Vector3.new(2.009, 0.3, -1.714)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9341, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.3541); local ang = math.rad(375.228 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.3541 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear1Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.0000, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(0.301, 2.468, -0.257), Vector3.new(0.603, 2.82, -0.514), Vector3.new(0.904, 2.858, -0.771), Vector3.new(1.205, 2.58, -1.029), Vector3.new(1.507, 1.988, -1.286), Vector3.new(1.808, 1.08, -1.543), Vector3.new(2.009, 0.3, -1.714)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9341, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.3541); local ang = math.rad(375.228 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.3541 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.0000, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Enabled = true task.delay(0.6299, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0000, function() local x = find(h, "Gear2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "Gear2"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(0.438, 3.432, -0.067), Vector3.new(0.876, 4.409, -0.133), Vector3.new(1.314, 4.73, -0.2), Vector3.new(1.752, 4.396, -0.267), Vector3.new(2.19, 3.406, -0.334), Vector3.new(2.627, 1.761, -0.4), Vector3.new(2.919, 0.3, -0.445)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0334, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4534); local ang = math.rad(373.795 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4534 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear2Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.0000, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(0.438, 3.432, -0.067), Vector3.new(0.876, 4.409, -0.133), Vector3.new(1.314, 4.73, -0.2), Vector3.new(1.752, 4.396, -0.267), Vector3.new(2.19, 3.406, -0.334), Vector3.new(2.627, 1.761, -0.4), Vector3.new(2.919, 0.3, -0.445)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0334, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4534); local ang = math.rad(373.795 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4534 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.0000, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Enabled = true task.delay(0.6994, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0000, function() local x = find(h, "Gear3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "Gear3"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(0.277, 3.082, 0.428), Vector3.new(0.554, 3.832, 0.857), Vector3.new(0.831, 4.051, 1.285), Vector3.new(1.108, 3.737, 1.713), Vector3.new(1.385, 2.891, 2.142), Vector3.new(1.662, 1.514, 2.57), Vector3.new(1.846, 0.3, 2.855)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9974, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear3"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4174); local ang = math.rad(374.282 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4174 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear3Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.0000, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(0.277, 3.082, 0.428), Vector3.new(0.554, 3.832, 0.857), Vector3.new(0.831, 4.051, 1.285), Vector3.new(1.108, 3.737, 1.713), Vector3.new(1.385, 2.891, 2.142), Vector3.new(1.662, 1.514, 2.57), Vector3.new(1.846, 0.3, 2.855)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9974, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear3Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4174); local ang = math.rad(374.282 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4174 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.0000, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Enabled = true task.delay(0.6742, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0000, function() local x = find(h, "Gear4"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "Gear4"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(-0.052, 2.968, 0.616), Vector3.new(-0.105, 3.645, 1.233), Vector3.new(-0.157, 3.83, 1.849), Vector3.new(-0.209, 3.523, 2.466), Vector3.new(-0.262, 2.724, 3.082), Vector3.new(-0.314, 1.434, 3.698), Vector3.new(-0.349, 0.3, 4.109)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9857, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear4"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4057); local ang = math.rad(374.445 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4057 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear4Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.0000, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(-0.052, 2.968, 0.616), Vector3.new(-0.105, 3.645, 1.233), Vector3.new(-0.157, 3.83, 1.849), Vector3.new(-0.209, 3.523, 2.466), Vector3.new(-0.262, 2.724, 3.082), Vector3.new(-0.314, 1.434, 3.698), Vector3.new(-0.349, 0.3, 4.109)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9857, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear4Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4057); local ang = math.rad(374.445 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4057 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.0000, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Enabled = true task.delay(0.666, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0000, function() local x = find(h, "Gear5"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "Gear5"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(-0.308, 3.199, 0.248), Vector3.new(-0.617, 4.025, 0.496), Vector3.new(-0.925, 4.278, 0.744), Vector3.new(-1.233, 3.957, 0.993), Vector3.new(-1.541, 3.063, 1.241), Vector3.new(-1.85, 1.596, 1.489), Vector3.new(-2.055, 0.3, 1.654)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0094, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear5"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4294); local ang = math.rad(374.124 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4294 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear5Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.0000, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(-0.308, 3.199, 0.248), Vector3.new(-0.617, 4.025, 0.496), Vector3.new(-0.925, 4.278, 0.744), Vector3.new(-1.233, 3.957, 0.993), Vector3.new(-1.541, 3.063, 1.241), Vector3.new(-1.85, 1.596, 1.489), Vector3.new(-2.055, 0.3, 1.654)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0094, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear5Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4294); local ang = math.rad(374.124 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4294 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.0000, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Enabled = true task.delay(0.6826, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0000, function() local x = find(h, "Gear6"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "Gear6"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(-0.384, 3.304, 0.048), Vector3.new(-0.767, 4.199, 0.096), Vector3.new(-1.151, 4.482, 0.144), Vector3.new(-1.534, 4.155, 0.193), Vector3.new(-1.918, 3.218, 0.241), Vector3.new(-2.302, 1.671, 0.289), Vector3.new(-2.557, 0.3, 0.321)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0203, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear6"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4403); local ang = math.rad(373.96 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4403 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear6Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.0000, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(-0.384, 3.304, 0.048), Vector3.new(-0.767, 4.199, 0.096), Vector3.new(-1.151, 4.482, 0.144), Vector3.new(-1.534, 4.155, 0.193), Vector3.new(-1.918, 3.218, 0.241), Vector3.new(-2.302, 1.671, 0.289), Vector3.new(-2.557, 0.3, 0.321)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0203, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear6Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4403); local ang = math.rad(373.96 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4403 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.0000, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Enabled = true task.delay(0.6902, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0000, function() local x = find(h, "Gear7"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "Gear7"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(-0.375, 3.156, -0.496), Vector3.new(-0.75, 3.954, -0.991), Vector3.new(-1.125, 4.194, -1.487), Vector3.new(-1.501, 3.876, -1.983), Vector3.new(-1.876, 3, -2.478), Vector3.new(-2.251, 1.566, -2.974), Vector3.new(-2.501, 0.3, -3.304)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.005, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear7"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.425); local ang = math.rad(374.172 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.425 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear7Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.0000, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(-0.375, 3.156, -0.496), Vector3.new(-0.75, 3.954, -0.991), Vector3.new(-1.125, 4.194, -1.487), Vector3.new(-1.501, 3.876, -1.983), Vector3.new(-1.876, 3, -2.478), Vector3.new(-2.251, 1.566, -2.974), Vector3.new(-2.501, 0.3, -3.304)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.005, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear7Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.425); local ang = math.rad(374.172 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.425 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.0000, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Enabled = true task.delay(0.6795, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0000, function() local x = find(h, "GearBolt0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() toss(h, "GearBolt0", Vector3.new(-21.84, 36.73, 2.16), Vector3.new(-0.330, 1.942, -4.878)) end)
  task.delay(2.0000, function() local x = find(h, "GearBolt1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() toss(h, "GearBolt1", Vector3.new(11.33, 37.58, 10.05), Vector3.new(2.990, 5.880, -1.467)) end)
  task.delay(2.0000, function() local x = find(h, "GearBolt2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() toss(h, "GearBolt2", Vector3.new(-14.8, 27.02, -4.91), Vector3.new(1.188, 1.176, 5.644)) end)
  task.delay(2.0000, function() local x = find(h, "GearBolt3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() toss(h, "GearBolt3", Vector3.new(11.44, 31.47, -2.65), Vector3.new(-3.003, -6.095, 4.942)) end)
  task.delay(2.0000, function() local x = find(h, "GearBolt4"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() toss(h, "GearBolt4", Vector3.new(-5.11, 37.62, 17.61), Vector3.new(6.711, 0.076, 6.960)) end)
  task.delay(2.0000, function() local x = find(h, "GearBolt5"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() toss(h, "GearBolt5", Vector3.new(-19.76, 27.56, -8.38), Vector3.new(-0.553, 0.280, 2.009)) end)
  task.delay(2.0000, function() local x = find(h, "GearBolt6"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() toss(h, "GearBolt6", Vector3.new(2.13, 28.3, -15.99), Vector3.new(1.117, -6.701, 1.617)) end)
  task.delay(2.0000, function() local x = find(h, "GearBolt7"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() toss(h, "GearBolt7", Vector3.new(19.24, 29.13, -9.65), Vector3.new(1.294, -2.513, -1.900)) end)
  task.delay(2.0000, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 1.6 end)
  task.delay(2.0000, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.2 end)
  task.delay(2.0000, function() if h.screen == false then return end; camfx("shake", {amp = 0.35, freq = 26, time = 0.42}) end)
  task.delay(2.0000, function() local x = find(h, "Hat"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "Hat"); local P = {Vector3.new(0, 2.1967, -0.0393), Vector3.new(0.5, 7.5, 0.2), Vector3.new(0.2, 8.4, 0.5)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.62, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Hat"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.005); local ang = math.rad(666.269 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.005 then c:Disconnect() end end) end)
  task.delay(2.0135, function() local x = find(h, "Pop.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0135, function() local x = find(h, "ScarCrack0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0135, function() local x = find(h, "ScarCrack0"); TweenService:Create(x, TweenInfo.new(0.162, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(14, 0.05, 14)}):Play() end)
  task.delay(2.0135, function() local x = find(h, "ScarCrack1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0135, function() local x = find(h, "ScarCrack1"); TweenService:Create(x, TweenInfo.new(0.2295, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(10.08, 0.05, 10.08)}):Play() end)
  task.delay(2.0135, function() local x = find(h, "ScarCrack2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0135, function() local x = find(h, "ScarCrack2"); TweenService:Create(x, TweenInfo.new(0.309, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(7, 0.05, 7)}):Play() end)
  task.delay(2.0135, function() local x = find(h, "ScarCrack3"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(2.0135, function() local x = find(h, "ScarCrack3"); TweenService:Create(x, TweenInfo.new(0.3965, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(13.3, 0.05, 13.3)}):Play() end)
  task.delay(2.0270, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(115.556 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.0270, function() local x = find(h, "FloorDust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0270, function() local x = find(h, "Twist0"); local P = {Vector3.new(2.8, 0.4, 0), Vector3.new(2.708, 0.537, 0.576), Vector3.new(2.501, 0.675, 1.113), Vector3.new(2.189, 0.812, 1.59), Vector3.new(1.79, 0.949, 1.988), Vector3.new(1.322, 1.086, 2.289), Vector3.new(0.807, 1.224, 2.484), Vector3.new(0.27, 1.361, 2.566), Vector3.new(-0.266, 1.498, 2.535), Vector3.new(-0.778, 1.635, 2.394), Vector3.new(-1.243, 1.773, 2.153), Vector3.new(-1.643, 1.91, 1.824), Vector3.new(-1.961, 2.047, 1.425), Vector3.new(-2.185, 2.184, 0.973), Vector3.new(-2.309, 2.322, 0.491), Vector3.new(-2.329, 2.459, 0), Vector3.new(-2.248, 2.596, -0.478), Vector3.new(-2.071, 2.733, -0.922), Vector3.new(-1.808, 2.871, -1.314), Vector3.new(-1.475, 3.008, -1.638), Vector3.new(-1.086, 3.145, -1.881), Vector3.new(-0.662, 3.282, -2.036), Vector3.new(-0.221, 3.42, -2.098), Vector3.new(0.217, 3.557, -2.067), Vector3.new(0.633, 3.694, -1.947), Vector3.new(1.008, 3.831, -1.746), Vector3.new(1.328, 3.969, -1.475), Vector3.new(1.58, 4.106, -1.148), Vector3.new(1.755, 4.243, -0.782), Vector3.new(1.849, 4.38, -0.393), Vector3.new(1.859, 4.518, 0), Vector3.new(1.788, 4.655, 0.38), Vector3.new(1.641, 4.792, 0.731), Vector3.new(1.428, 4.929, 1.037), Vector3.new(1.16, 5.067, 1.288), Vector3.new(0.851, 5.204, 1.474), Vector3.new(0.516, 5.341, 1.589), Vector3.new(0.171, 5.478, 1.63), Vector3.new(-0.168, 5.616, 1.599), Vector3.new(-0.487, 5.753, 1.499), Vector3.new(-0.773, 5.89, 1.338), Vector3.new(-1.013, 6.027, 1.125), Vector3.new(-1.199, 6.165, 0.871), Vector3.new(-1.326, 6.302, 0.59), Vector3.new(-1.389, 6.439, 0.295), Vector3.new(-1.388, 6.576, 0), Vector3.new(-1.327, 6.714, -0.282), Vector3.new(-1.211, 6.851, -0.539), Vector3.new(-1.047, 6.988, -0.761), Vector3.new(-0.845, 7.125, -0.938), Vector3.new(-0.616, 7.263, -1.066), Vector3.new(-0.371, 7.4, -1.141)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.978, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0270, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.0270, function() local x = find(h, "Twist2"); local P = {Vector3.new(-2.8, 0.4, 0), Vector3.new(-2.708, 0.537, -0.576), Vector3.new(-2.501, 0.675, -1.113), Vector3.new(-2.189, 0.812, -1.59), Vector3.new(-1.79, 0.949, -1.988), Vector3.new(-1.322, 1.086, -2.289), Vector3.new(-0.807, 1.224, -2.484), Vector3.new(-0.27, 1.361, -2.566), Vector3.new(0.266, 1.498, -2.535), Vector3.new(0.778, 1.635, -2.394), Vector3.new(1.243, 1.773, -2.153), Vector3.new(1.643, 1.91, -1.824), Vector3.new(1.961, 2.047, -1.425), Vector3.new(2.185, 2.184, -0.973), Vector3.new(2.309, 2.322, -0.491), Vector3.new(2.329, 2.459, 0), Vector3.new(2.248, 2.596, 0.478), Vector3.new(2.071, 2.733, 0.922), Vector3.new(1.808, 2.871, 1.314), Vector3.new(1.475, 3.008, 1.638), Vector3.new(1.086, 3.145, 1.881), Vector3.new(0.662, 3.282, 2.036), Vector3.new(0.221, 3.42, 2.098), Vector3.new(-0.217, 3.557, 2.067), Vector3.new(-0.633, 3.694, 1.947), Vector3.new(-1.008, 3.831, 1.746), Vector3.new(-1.328, 3.969, 1.475), Vector3.new(-1.58, 4.106, 1.148), Vector3.new(-1.755, 4.243, 0.782), Vector3.new(-1.849, 4.38, 0.393), Vector3.new(-1.859, 4.518, 0), Vector3.new(-1.788, 4.655, -0.38), Vector3.new(-1.641, 4.792, -0.731), Vector3.new(-1.428, 4.929, -1.037), Vector3.new(-1.16, 5.067, -1.288), Vector3.new(-0.851, 5.204, -1.474), Vector3.new(-0.516, 5.341, -1.589), Vector3.new(-0.171, 5.478, -1.63), Vector3.new(0.168, 5.616, -1.599), Vector3.new(0.487, 5.753, -1.499), Vector3.new(0.773, 5.89, -1.338), Vector3.new(1.013, 6.027, -1.125), Vector3.new(1.199, 6.165, -0.871), Vector3.new(1.326, 6.302, -0.59), Vector3.new(1.389, 6.439, -0.295), Vector3.new(1.388, 6.576, 0), Vector3.new(1.327, 6.714, 0.282), Vector3.new(1.211, 6.851, 0.539), Vector3.new(1.047, 6.988, 0.761), Vector3.new(0.845, 7.125, 0.938), Vector3.new(0.616, 7.263, 1.066), Vector3.new(0.371, 7.4, 1.141)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.978, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0270, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.0270, function() local x = find(h, "ScarChip0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() toss(h, "ScarChip0", Vector3.new(-11.51, 23.8, 2.05), Vector3.new(-5.499, -3.988, 5.969)) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() toss(h, "ScarChip1", Vector3.new(7.95, 23.91, -10.13), Vector3.new(-0.369, -5.734, 6.068)) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() toss(h, "ScarChip2", Vector3.new(-3.53, 37.88, -7.63), Vector3.new(-6.378, -6.335, 1.764)) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() toss(h, "ScarChip3", Vector3.new(-10.65, 32.29, -8.35), Vector3.new(5.645, -5.571, -6.121)) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip4"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() toss(h, "ScarChip4", Vector3.new(3.77, 20.4, 12.89), Vector3.new(-2.946, 6.507, 3.843)) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip5"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() toss(h, "ScarChip5", Vector3.new(-6.18, 23.73, -3.46), Vector3.new(3.962, -1.917, -2.927)) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip6"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() toss(h, "ScarChip6", Vector3.new(-0.54, 22.69, -9.16), Vector3.new(0.408, 3.823, -1.266)) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip7"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() toss(h, "ScarChip7", Vector3.new(-1.82, 24.58, 9.04), Vector3.new(-3.749, 5.162, -5.003)) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip6.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip6.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip6.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0405, function() local x = find(h, "Wind1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.0405, function() local x = find(h, "Wind3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.0450, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(2.0500, function() local x = find(h, "Late0Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0540, function() local x = find(h, "Roof0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(142.222 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.0675, function() local x = find(h, "Roof0"); TweenService:Create(x, TweenInfo.new(0.3775, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.0675, function() local x = find(h, "Roof0"); TweenService:Create(x, TweenInfo.new(0.3775, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(10.4, 0.05, 10.4)}):Play() end)
  task.delay(2.0675, function() local x = find(h, "Roof1"); TweenService:Create(x, TweenInfo.new(0.3775, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.0675, function() local x = find(h, "Roof1"); TweenService:Create(x, TweenInfo.new(0.3775, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(7.488, 0.05, 7.488)}):Play() end)
  task.delay(2.0675, function() local x = find(h, "Roof2"); TweenService:Create(x, TweenInfo.new(0.3775, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.0675, function() local x = find(h, "Roof2"); TweenService:Create(x, TweenInfo.new(0.3775, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(3.744, 0.05, 3.744)}):Play() end)
  task.delay(2.0675, function() local x = find(h, "Band"); TweenService:Create(x, TweenInfo.new(0.3775, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.0675, function() local x = find(h, "BandGlow"); TweenService:Create(x, TweenInfo.new(0.3775, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.0810, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(577.778 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.0810, function() local x = find(h, "Pop.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0810, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.504, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.0810, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.504, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.0810, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(1.519, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(2.0945, function() local x = find(h, "Pop.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0945, function() local x = find(h, "Twist1"); local P = {Vector3.new(0, 0.4, 2.8), Vector3.new(-0.576, 0.537, 2.708), Vector3.new(-1.113, 0.675, 2.501), Vector3.new(-1.59, 0.812, 2.189), Vector3.new(-1.988, 0.949, 1.79), Vector3.new(-2.289, 1.086, 1.322), Vector3.new(-2.484, 1.224, 0.807), Vector3.new(-2.566, 1.361, 0.27), Vector3.new(-2.535, 1.498, -0.266), Vector3.new(-2.394, 1.635, -0.778), Vector3.new(-2.153, 1.773, -1.243), Vector3.new(-1.824, 1.91, -1.643), Vector3.new(-1.425, 2.047, -1.961), Vector3.new(-0.973, 2.184, -2.185), Vector3.new(-0.491, 2.322, -2.309), Vector3.new(0, 2.459, -2.329), Vector3.new(0.478, 2.596, -2.248), Vector3.new(0.922, 2.733, -2.071), Vector3.new(1.314, 2.871, -1.808), Vector3.new(1.638, 3.008, -1.475), Vector3.new(1.881, 3.145, -1.086), Vector3.new(2.036, 3.282, -0.662), Vector3.new(2.098, 3.42, -0.221), Vector3.new(2.067, 3.557, 0.217), Vector3.new(1.947, 3.694, 0.633), Vector3.new(1.746, 3.831, 1.008), Vector3.new(1.475, 3.969, 1.328), Vector3.new(1.148, 4.106, 1.58), Vector3.new(0.782, 4.243, 1.755), Vector3.new(0.393, 4.38, 1.849), Vector3.new(0, 4.518, 1.859), Vector3.new(-0.38, 4.655, 1.788), Vector3.new(-0.731, 4.792, 1.641), Vector3.new(-1.037, 4.929, 1.428), Vector3.new(-1.288, 5.067, 1.16), Vector3.new(-1.474, 5.204, 0.851), Vector3.new(-1.589, 5.341, 0.516), Vector3.new(-1.63, 5.478, 0.171), Vector3.new(-1.599, 5.616, -0.168), Vector3.new(-1.499, 5.753, -0.487), Vector3.new(-1.338, 5.89, -0.773), Vector3.new(-1.125, 6.027, -1.013), Vector3.new(-0.871, 6.165, -1.199), Vector3.new(-0.59, 6.302, -1.326), Vector3.new(-0.295, 6.439, -1.389), Vector3.new(0, 6.576, -1.388), Vector3.new(0.282, 6.714, -1.327), Vector3.new(0.539, 6.851, -1.211), Vector3.new(0.761, 6.988, -1.047), Vector3.new(0.938, 7.125, -0.845), Vector3.new(1.066, 7.263, -0.616), Vector3.new(1.141, 7.4, -0.371)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.998, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0945, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.0945, function() local x = find(h, "Twist3"); local P = {Vector3.new(0, 0.4, -2.8), Vector3.new(0.576, 0.537, -2.708), Vector3.new(1.113, 0.675, -2.501), Vector3.new(1.59, 0.812, -2.189), Vector3.new(1.988, 0.949, -1.79), Vector3.new(2.289, 1.086, -1.322), Vector3.new(2.484, 1.224, -0.807), Vector3.new(2.566, 1.361, -0.27), Vector3.new(2.535, 1.498, 0.266), Vector3.new(2.394, 1.635, 0.778), Vector3.new(2.153, 1.773, 1.243), Vector3.new(1.824, 1.91, 1.643), Vector3.new(1.425, 2.047, 1.961), Vector3.new(0.973, 2.184, 2.185), Vector3.new(0.491, 2.322, 2.309), Vector3.new(0, 2.459, 2.329), Vector3.new(-0.478, 2.596, 2.248), Vector3.new(-0.922, 2.733, 2.071), Vector3.new(-1.314, 2.871, 1.808), Vector3.new(-1.638, 3.008, 1.475), Vector3.new(-1.881, 3.145, 1.086), Vector3.new(-2.036, 3.282, 0.662), Vector3.new(-2.098, 3.42, 0.221), Vector3.new(-2.067, 3.557, -0.217), Vector3.new(-1.947, 3.694, -0.633), Vector3.new(-1.746, 3.831, -1.008), Vector3.new(-1.475, 3.969, -1.328), Vector3.new(-1.148, 4.106, -1.58), Vector3.new(-0.782, 4.243, -1.755), Vector3.new(-0.393, 4.38, -1.849), Vector3.new(0, 4.518, -1.859), Vector3.new(0.38, 4.655, -1.788), Vector3.new(0.731, 4.792, -1.641), Vector3.new(1.037, 4.929, -1.428), Vector3.new(1.288, 5.067, -1.16), Vector3.new(1.474, 5.204, -0.851), Vector3.new(1.589, 5.341, -0.516), Vector3.new(1.63, 5.478, -0.171), Vector3.new(1.599, 5.616, 0.168), Vector3.new(1.499, 5.753, 0.487), Vector3.new(1.338, 5.89, 0.773), Vector3.new(1.125, 6.027, 1.013), Vector3.new(0.871, 6.165, 1.199), Vector3.new(0.59, 6.302, 1.326), Vector3.new(0.295, 6.439, 1.389), Vector3.new(0, 6.576, 1.388), Vector3.new(-0.282, 6.714, 1.327), Vector3.new(-0.539, 6.851, 1.211), Vector3.new(-0.761, 6.988, 1.047), Vector3.new(-0.938, 7.125, 0.845), Vector3.new(-1.066, 7.263, 0.616), Vector3.new(-1.141, 7.4, 0.371)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.998, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0945, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.1080, function() local x = find(h, "PopSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(17) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1200, function() local x = find(h, "Late0.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(21) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1215, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(-288.889 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.1350, function() local x = find(h, "Floor.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1600, function() local x = find(h, "Late0Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1620, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(115.556 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.1620, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.1620, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Enabled = true task.delay(1.543, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.1890, function() local x = find(h, "Pop.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2160, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0715); local ang = math.rad(545.455 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0715 then c:Disconnect() end end) end)
  task.delay(2.2160, function() local x = find(h, "PillarOut"); TweenService:Create(x, TweenInfo.new(0.544, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(2.2160, function() local x = find(h, "PillarOut"); TweenService:Create(x, TweenInfo.new(0.474, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(2.2160, function() local x = find(h, "PillarMid"); TweenService:Create(x, TweenInfo.new(0.544, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(2.2160, function() local x = find(h, "PillarMid"); TweenService:Create(x, TweenInfo.new(0.474, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(2.2160, function() local x = find(h, "PillarCore"); TweenService:Create(x, TweenInfo.new(0.544, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(2.2160, function() local x = find(h, "PillarCore"); TweenService:Create(x, TweenInfo.new(0.474, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(2.2565, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0835); local ang = math.rad(-233.533 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0835 then c:Disconnect() end end) end)
  task.delay(2.3050, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(89.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.3500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(2.3500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.3750, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(445.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.4275, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-222.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.4800, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(89.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.4800, function() local x = find(h, "Eye0.A.Glint"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5500, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(445.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.6025, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-222.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.6200, function() local x = find(h, "Hat"); local P = {Vector3.new(0.2, 8.4, 0.5), Vector3.new(0, 2.95, 0.05)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.385, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 0, -1, 0, 1, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6550, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(89.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.7250, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(445.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.7250, function() local x = find(h, "Eye1.A.Glint"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7775, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-222.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.7950, function() local x = find(h, "PillarOut"); if not x then return end; x.Enabled = false end)
  task.delay(2.7950, function() local x = find(h, "PillarMid"); if not x then return end; x.Enabled = false end)
  task.delay(2.7950, function() local x = find(h, "PillarCore"); if not x then return end; x.Enabled = false end)
  task.delay(2.8300, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(89.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.9000, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(445.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.9341, function() local x = find(h, "Gear1"); local P = {Vector3.new(2.009, 0.3, -1.714), Vector3.new(2.135, 1.125, -1.821), Vector3.new(2.26, 1.4, -1.929), Vector3.new(2.386, 1.125, -2.036), Vector3.new(2.511, 0.3, -2.143)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9341, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(2.009, 0.3, -1.714), Vector3.new(2.135, 1.125, -1.821), Vector3.new(2.26, 1.4, -1.929), Vector3.new(2.386, 1.125, -2.036), Vector3.new(2.511, 0.3, -2.143)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9525, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-222.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.9702, function() local x = find(h, "Gear0"); local P = {Vector3.new(-0.578, 0.3, -3.478), Vector3.new(-0.614, 1.125, -3.695), Vector3.new(-0.65, 1.4, -3.913), Vector3.new(-0.686, 1.125, -4.13), Vector3.new(-0.722, 0.3, -4.348)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9702, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-0.578, 0.3, -3.478), Vector3.new(-0.614, 1.125, -3.695), Vector3.new(-0.65, 1.4, -3.913), Vector3.new(-0.686, 1.125, -4.13), Vector3.new(-0.722, 0.3, -4.348)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9857, function() local x = find(h, "Gear4"); local P = {Vector3.new(-0.349, 0.3, 4.109), Vector3.new(-0.371, 1.125, 4.366), Vector3.new(-0.393, 1.4, 4.623), Vector3.new(-0.414, 1.125, 4.88), Vector3.new(-0.436, 0.3, 5.137)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9857, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(-0.349, 0.3, 4.109), Vector3.new(-0.371, 1.125, 4.366), Vector3.new(-0.393, 1.4, 4.623), Vector3.new(-0.414, 1.125, 4.88), Vector3.new(-0.436, 0.3, 5.137)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9975, function() local x = find(h, "Gear3"); local P = {Vector3.new(1.846, 0.3, 2.855), Vector3.new(1.962, 1.125, 3.034), Vector3.new(2.077, 1.4, 3.212), Vector3.new(2.193, 1.125, 3.391), Vector3.new(2.308, 0.3, 3.569)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9975, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(1.846, 0.3, 2.855), Vector3.new(1.962, 1.125, 3.034), Vector3.new(2.077, 1.4, 3.212), Vector3.new(2.193, 1.125, 3.391), Vector3.new(2.308, 0.3, 3.569)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0050, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(89.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.0050, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.0050, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.0050, function() local x = find(h, "Gear7"); local P = {Vector3.new(-2.501, 0.3, -3.304), Vector3.new(-2.657, 1.125, -3.511), Vector3.new(-2.814, 1.4, -3.717), Vector3.new(-2.97, 1.125, -3.924), Vector3.new(-3.126, 0.3, -4.13)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0050, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-2.501, 0.3, -3.304), Vector3.new(-2.657, 1.125, -3.511), Vector3.new(-2.814, 1.4, -3.717), Vector3.new(-2.97, 1.125, -3.924), Vector3.new(-3.126, 0.3, -4.13)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0050, function() local x = find(h, "Hat"); local P = {Vector3.new(0, 2.95, 0.05), Vector3.new(0, 2.95, 0.030000000000000002)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0050, function() local x = find(h, "Hat"); TweenService:Create(x, TweenInfo.new(0.1225, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(1.2672, 0.8836, 1.3341)}):Play() end)
  task.delay(3.0050, function() local x = find(h, "Clonk.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.0050, function() local x = find(h, "Clonk.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.0050, function() local x = find(h, "Clonk.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.0050, function() local x = find(h, "Clonk.A.Clang"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.0050, function() local x = find(h, "Clonk.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.0050, function() local x = find(h, "Clonk.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.0050, function() local x = find(h, "ClonkSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.0050, function() local x = find(h, "ClonkSky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.0050, function() local x = find(h, "ClonkB.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.0094, function() local x = find(h, "Gear5"); local P = {Vector3.new(-2.055, 0.3, 1.654), Vector3.new(-2.184, 1.125, 1.758), Vector3.new(-2.312, 1.4, 1.861), Vector3.new(-2.441, 1.125, 1.964), Vector3.new(-2.569, 0.3, 2.068)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0094, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-2.055, 0.3, 1.654), Vector3.new(-2.184, 1.125, 1.758), Vector3.new(-2.312, 1.4, 1.861), Vector3.new(-2.441, 1.125, 1.964), Vector3.new(-2.569, 0.3, 2.068)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0202, function() local x = find(h, "Gear6"); local P = {Vector3.new(-2.557, 0.3, 0.321), Vector3.new(-2.717, 1.125, 0.341), Vector3.new(-2.877, 1.4, 0.361), Vector3.new(-3.037, 1.125, 0.381), Vector3.new(-3.197, 0.3, 0.401)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0202, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-2.557, 0.3, 0.321), Vector3.new(-2.717, 1.125, 0.341), Vector3.new(-2.877, 1.4, 0.361), Vector3.new(-3.037, 1.125, 0.381), Vector3.new(-3.197, 0.3, 0.401)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0334, function() local x = find(h, "Gear2"); local P = {Vector3.new(2.919, 0.3, -0.445), Vector3.new(3.102, 1.125, -0.473), Vector3.new(3.284, 1.4, -0.5), Vector3.new(3.467, 1.125, -0.528), Vector3.new(3.649, 0.3, -0.556)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0334, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(2.919, 0.3, -0.445), Vector3.new(3.102, 1.125, -0.473), Vector3.new(3.284, 1.4, -0.5), Vector3.new(3.467, 1.125, -0.528), Vector3.new(3.649, 0.3, -0.556)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0750, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(445.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.0925, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.0925, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.1100, function() local x = find(h, "Clonk.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1275, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-222.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.1275, function() local x = find(h, "Hat"); TweenService:Create(x, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(1.1926, 1.2852, 1.2556)}):Play() end)
  task.delay(3.1275, function() local x = find(h, "ClonkB.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1450, function() local x = find(h, "ClonkSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1800, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(89.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.1809, function() local x = find(h, "ScarChip7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0384, 0.0186, 0.0236)}):Play() end)
  task.delay(3.2129, function() local x = find(h, "ScarChip5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0402, 0.0347, 0.0331)}):Play() end)
  task.delay(3.2500, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(445.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.3025, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-222.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.3051, function() local x = find(h, "ScarChip3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0267, 0.0342, 0.0377)}):Play() end)
  task.delay(3.3414, function() local x = find(h, "ScarChip2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.041, 0.0199, 0.0251)}):Play() end)
  task.delay(3.3541, function() local x = find(h, "Gear1"); local P = {Vector3.new(2.511, 0.517, -2.143), Vector3.new(2.572, 0.517, -2.195)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3541, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(2.511, 0.517, -2.143), Vector3.new(2.572, 0.517, -2.195)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3550, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(89.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.3902, function() local x = find(h, "Gear0"); local P = {Vector3.new(-0.722, 0.487, -4.348), Vector3.new(-0.735, 0.487, -4.426)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3902, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-0.722, 0.487, -4.348), Vector3.new(-0.735, 0.487, -4.426)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4058, function() local x = find(h, "Gear4"); local P = {Vector3.new(-0.436, 0.509, 5.137), Vector3.new(-0.443, 0.509, 5.216)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4058, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(-0.436, 0.509, 5.137), Vector3.new(-0.443, 0.509, 5.216)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4175, function() local x = find(h, "Gear3"); local P = {Vector3.new(2.308, 0.408, 3.569), Vector3.new(2.351, 0.408, 3.636)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4175, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(2.308, 0.408, 3.569), Vector3.new(2.351, 0.408, 3.636)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4250, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(445.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.4250, function() local x = find(h, "Gear7"); local P = {Vector3.new(-3.126, 0.53, -4.13), Vector3.new(-3.175, 0.53, -4.194)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4250, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-3.126, 0.53, -4.13), Vector3.new(-3.175, 0.53, -4.194)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4294, function() local x = find(h, "Gear5"); local P = {Vector3.new(-2.569, 0.478, 2.068), Vector3.new(-2.631, 0.478, 2.118)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4294, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-2.569, 0.478, 2.068), Vector3.new(-2.631, 0.478, 2.118)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4324, function() local x = find(h, "ScarChip4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0548, 0.0186, 0.05)}):Play() end)
  task.delay(3.4402, function() local x = find(h, "Gear6"); local P = {Vector3.new(-3.197, 0.465, 0.401), Vector3.new(-3.276, 0.465, 0.411)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4402, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-3.197, 0.465, 0.401), Vector3.new(-3.276, 0.465, 0.411)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4504, function() local x = find(h, "Gear1"); local P = {Vector3.new(2.572, 0.438, -2.195), Vector3.new(2.633, 0.438, -2.247)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4504, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(2.572, 0.438, -2.195), Vector3.new(2.633, 0.438, -2.247)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4534, function() local x = find(h, "Gear2"); local P = {Vector3.new(3.649, 0.465, -0.556), Vector3.new(3.728, 0.465, -0.568)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4534, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(3.649, 0.465, -0.556), Vector3.new(3.728, 0.465, -0.568)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4775, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-222.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.4864, function() local x = find(h, "Gear0"); local P = {Vector3.new(-0.735, 0.419, -4.426), Vector3.new(-0.749, 0.419, -4.505)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4864, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-0.735, 0.419, -4.426), Vector3.new(-0.749, 0.419, -4.505)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4950, function() local x = find(h, "ScarCrack0"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.4950, function() local x = find(h, "ScarCrack1"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.4950, function() local x = find(h, "ScarCrack2"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.4950, function() local x = find(h, "ScarCrack3"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.5020, function() local x = find(h, "Gear4"); local P = {Vector3.new(-0.443, 0.434, 5.216), Vector3.new(-0.45, 0.434, 5.296)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5020, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(-0.443, 0.434, 5.216), Vector3.new(-0.45, 0.434, 5.296)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5137, function() local x = find(h, "Gear3"); local P = {Vector3.new(2.351, 0.36, 3.636), Vector3.new(2.395, 0.36, 3.704)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5137, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(2.351, 0.36, 3.636), Vector3.new(2.395, 0.36, 3.704)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5213, function() local x = find(h, "Gear7"); local P = {Vector3.new(-3.175, 0.447, -4.194), Vector3.new(-3.223, 0.447, -4.258)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5213, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-3.175, 0.447, -4.194), Vector3.new(-3.223, 0.447, -4.258)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5256, function() local x = find(h, "Gear5"); local P = {Vector3.new(-2.631, 0.41, 2.118), Vector3.new(-2.694, 0.41, 2.168)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5256, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-2.631, 0.41, 2.118), Vector3.new(-2.694, 0.41, 2.168)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5300, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(89.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.5365, function() local x = find(h, "Gear6"); local P = {Vector3.new(-3.276, 0.403, 0.411), Vector3.new(-3.355, 0.403, 0.421)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5365, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-3.276, 0.403, 0.411), Vector3.new(-3.355, 0.403, 0.421)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5466, function() local x = find(h, "Gear1"); local P = {Vector3.new(2.633, 0.383, -2.247), Vector3.new(2.694, 0.383, -2.299)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5466, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(2.633, 0.383, -2.247), Vector3.new(2.694, 0.383, -2.299)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5496, function() local x = find(h, "Gear2"); local P = {Vector3.new(3.728, 0.403, -0.568), Vector3.new(3.807, 0.403, -0.58)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5496, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(3.728, 0.403, -0.568), Vector3.new(3.807, 0.403, -0.58)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5827, function() local x = find(h, "Gear0"); local P = {Vector3.new(-0.749, 0.372, -4.505), Vector3.new(-0.762, 0.372, -4.584)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5827, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-0.749, 0.372, -4.505), Vector3.new(-0.762, 0.372, -4.584)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5983, function() local x = find(h, "Gear4"); local P = {Vector3.new(-0.45, 0.383, 5.296), Vector3.new(-0.457, 0.383, 5.376)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5983, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(-0.45, 0.383, 5.296), Vector3.new(-0.457, 0.383, 5.376)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6000, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(445.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.6100, function() local x = find(h, "Gear3"); local P = {Vector3.new(2.395, 0.327, 3.704), Vector3.new(2.438, 0.327, 3.771)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6100, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(2.395, 0.327, 3.704), Vector3.new(2.438, 0.327, 3.771)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6175, function() local x = find(h, "Gear7"); local P = {Vector3.new(-3.223, 0.39, -4.258), Vector3.new(-3.271, 0.39, -4.322)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6175, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-3.223, 0.39, -4.258), Vector3.new(-3.271, 0.39, -4.322)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6219, function() local x = find(h, "Gear5"); local P = {Vector3.new(-2.694, 0.363, 2.168), Vector3.new(-2.756, 0.363, 2.218)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6219, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-2.694, 0.363, 2.168), Vector3.new(-2.756, 0.363, 2.218)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6327, function() local x = find(h, "Gear6"); local P = {Vector3.new(-3.355, 0.36, 0.421), Vector3.new(-3.435, 0.36, 0.431)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6327, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-3.355, 0.36, 0.421), Vector3.new(-3.435, 0.36, 0.431)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6429, function() local x = find(h, "Gear1"); local P = {Vector3.new(2.694, 0.319, -2.299), Vector3.new(2.755, 0.319, -2.351)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6429, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(2.694, 0.319, -2.299), Vector3.new(2.755, 0.319, -2.351)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6459, function() local x = find(h, "Gear2"); local P = {Vector3.new(3.807, 0.36, -0.58), Vector3.new(3.886, 0.36, -0.592)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6459, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(3.807, 0.36, -0.58), Vector3.new(3.886, 0.36, -0.592)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6525, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-222.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.6789, function() local x = find(h, "Gear0"); local P = {Vector3.new(-0.762, 0.316, -4.584), Vector3.new(-0.775, 0.316, -4.663)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6789, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-0.762, 0.316, -4.584), Vector3.new(-0.775, 0.316, -4.663)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6945, function() local x = find(h, "Gear4"); local P = {Vector3.new(-0.457, 0.322, 5.376), Vector3.new(-0.463, 0.322, 5.456)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6945, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(-0.457, 0.322, 5.376), Vector3.new(-0.463, 0.322, 5.456)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7050, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(89.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.7062, function() local x = find(h, "Gear3"); local P = {Vector3.new(2.438, 0.288, 3.771), Vector3.new(2.482, 0.288, 3.838)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7062, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(2.438, 0.288, 3.771), Vector3.new(2.482, 0.288, 3.838)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7138, function() local x = find(h, "Gear7"); local P = {Vector3.new(-3.271, 0.323, -4.322), Vector3.new(-3.319, 0.323, -4.385)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7138, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-3.271, 0.323, -4.322), Vector3.new(-3.319, 0.323, -4.385)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7181, function() local x = find(h, "Gear5"); local P = {Vector3.new(-2.756, 0.308, 2.218), Vector3.new(-2.818, 0.308, 2.268)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7181, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-2.756, 0.308, 2.218), Vector3.new(-2.818, 0.308, 2.268)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7253, function() local x = find(h, "ScarChip0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0216, 0.0186, 0.0178)}):Play() end)
  task.delay(3.7290, function() local x = find(h, "Gear6"); local P = {Vector3.new(-3.435, 0.309, 0.431), Vector3.new(-3.514, 0.309, 0.441)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7290, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-3.435, 0.309, 0.431), Vector3.new(-3.514, 0.309, 0.441)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7421, function() local x = find(h, "Gear2"); local P = {Vector3.new(3.886, 0.309, -0.592), Vector3.new(3.966, 0.309, -0.604)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7421, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(3.886, 0.309, -0.592), Vector3.new(3.966, 0.309, -0.604)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7508, function() local x = find(h, "ScarChip1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0438, 0.0347, 0.0411)}):Play() end)
  task.delay(3.7750, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(445.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.8275, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-222.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.8364, function() local x = find(h, "ScarChip6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0494, 0.0391, 0.0463)}):Play() end)
  task.delay(3.8800, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(89.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.8868, function() local x = find(h, "GearBolt4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0076, 0.0115, 0.0087)}):Play() end)
  task.delay(3.8889, function() local x = find(h, "GearBolt7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0074, 0.0113, 0.0086)}):Play() end)
  task.delay(3.9500, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(445.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.0025, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-222.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.0550, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(89.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.0870, function() local x = find(h, "GearBolt5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0075, 0.0115, 0.0087)}):Play() end)
  task.delay(4.1126, function() local x = find(h, "GearBolt6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0098, 0.015, 0.0113)}):Play() end)
  task.delay(4.1143, function() local x = find(h, "GearBolt0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0083, 0.0126, 0.0096)}):Play() end)
  task.delay(4.1250, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(445.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.1474, function() local x = find(h, "GearBolt2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0093, 0.0141, 0.0107)}):Play() end)
  task.delay(4.1775, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-222.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.1950, function() local x = find(h, "Gear0"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0457, 0.0076, 0.0452)}):Play() end)
  task.delay(4.1950, function() local x = find(h, "Gear0Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0457, 0.0076, 0.0452)}):Play() end)
  task.delay(4.2300, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(89.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.2307, function() local x = find(h, "GearBolt1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0113, 0.0172, 0.013)}):Play() end)
  task.delay(4.2650, function() local x = find(h, "Gear1"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0527, 0.0079, 0.0527)}):Play() end)
  task.delay(4.2650, function() local x = find(h, "Gear1Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0527, 0.0079, 0.0527)}):Play() end)
  task.delay(4.3000, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(445.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.3350, function() local x = find(h, "Gear2"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0416, 0.0069, 0.0412)}):Play() end)
  task.delay(4.3350, function() local x = find(h, "Gear2Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0416, 0.0069, 0.0412)}):Play() end)
  task.delay(4.3525, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-222.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.3628, function() local x = find(h, "GearBolt3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0116, 0.0176, 0.0134)}):Play() end)
  task.delay(4.3700, function() local x = find(h, "Dial0"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.3700, function() local x = find(h, "Dial0"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(15.6, 0.05, 15.6)}):Play() end)
  task.delay(4.3700, function() local x = find(h, "Dial1"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.3700, function() local x = find(h, "Dial1"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(11.232, 0.05, 11.232)}):Play() end)
  task.delay(4.3700, function() local x = find(h, "Dial2"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.3700, function() local x = find(h, "Dial2"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(5.616, 0.05, 5.616)}):Play() end)
  task.delay(4.4050, function() local x = find(h, "Gear3"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.032, 0.0048, 0.032)}):Play() end)
  task.delay(4.4050, function() local x = find(h, "Gear3Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.032, 0.0048, 0.032)}):Play() end)
  task.delay(4.4750, function() local x = find(h, "Gear4"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0498, 0.0082, 0.0493)}):Play() end)
  task.delay(4.4750, function() local x = find(h, "Gear4Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0498, 0.0082, 0.0493)}):Play() end)
  task.delay(4.5450, function() local x = find(h, "Gear5"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0453, 0.0068, 0.0453)}):Play() end)
  task.delay(4.5450, function() local x = find(h, "Gear5Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0453, 0.0068, 0.0453)}):Play() end)
  task.delay(4.5450, function() local x = find(h, "Hat"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0596, 0.0643, 0.0628)}):Play() end)
  task.delay(4.6150, function() local x = find(h, "Gear6"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0417, 0.0069, 0.0413)}):Play() end)
  task.delay(4.6150, function() local x = find(h, "Gear6Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0417, 0.0069, 0.0413)}):Play() end)
  task.delay(4.6850, function() local x = find(h, "Gear7"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0553, 0.0083, 0.0553)}):Play() end)
  task.delay(4.6850, function() local x = find(h, "Gear7Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0553, 0.0083, 0.0553)}):Play() end)
  task.delay(4.7200, function() local x = find(h, "Gear0"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.7200, function() local x = find(h, "Gear0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.7900, function() local x = find(h, "Gear1"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.7900, function() local x = find(h, "Gear1Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.8600, function() local x = find(h, "Gear2"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.8600, function() local x = find(h, "Gear2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9300, function() local x = find(h, "Gear3"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9300, function() local x = find(h, "Gear3Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9825, function() local x = find(h, "Hat"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0000, function() local x = find(h, "Gear4"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0000, function() local x = find(h, "Gear4Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0700, function() local x = find(h, "Gear5"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0700, function() local x = find(h, "Gear5Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0700, function() local x = find(h, "ScarChip0"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0700, function() local x = find(h, "ScarChip1"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0700, function() local x = find(h, "ScarChip2"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0700, function() local x = find(h, "ScarChip3"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0700, function() local x = find(h, "ScarChip4"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0700, function() local x = find(h, "ScarChip5"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0700, function() local x = find(h, "ScarChip6"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0700, function() local x = find(h, "ScarChip7"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1400, function() local x = find(h, "Gear6"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1400, function() local x = find(h, "Gear6Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.2100, function() local x = find(h, "Gear7"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.2100, function() local x = find(h, "Gear7Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.5950, function() local x = find(h, "GearBolt0"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.5950, function() local x = find(h, "GearBolt1"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.5950, function() local x = find(h, "GearBolt2"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.5950, function() local x = find(h, "GearBolt3"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.5950, function() local x = find(h, "GearBolt4"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.5950, function() local x = find(h, "GearBolt5"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.5950, function() local x = find(h, "GearBolt6"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.5950, function() local x = find(h, "GearBolt7"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.59 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M