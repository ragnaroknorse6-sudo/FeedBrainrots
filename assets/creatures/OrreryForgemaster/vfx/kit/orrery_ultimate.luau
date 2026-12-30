-- Ultimate: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "Ultimate", DURATION = 9.196}
M.NEEDS = {textures = {"sim:beam_energy__vt", "sim:beam_paint__vt", "sim:bolt_2x2", "sim:crack_glow", "sim:crack_glow__em", "sim:fire_cel_4x4", "sim:flame_tongue", "sim:glow_falloff", "sim:glow_falloff__em", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:of_apex_color", "sim:of_clock_gear", "sim:of_clock_gear__em", "sim:of_clock_ring", "sim:of_clock_ring__em", "sim:ring_paint_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle", "sim:stone_cel", "sim:stone_cel__em"}, meshes = {"sim:crater_rim", "sim:dome", "sim:of_anvil", "sim:of_bolt", "sim:of_gear_a", "sim:of_gear_b", "sim:of_hammer", "sim:of_hoop", "sim:of_ring", "sim:plane", "sim:rock_0", "sim:rock_1", "sim:rock_2", "sim:rock_3", "sim:rock_4"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[Ultimate] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[Ultimate] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[Ultimate] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[Ultimate] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[Ultimate] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  I[1] = meshPart(assets, "sim:plane"); I[1].Name = "Sky0"
  I[1]:SetAttribute("SimPath", "Sky0")
  soft(I[1], "CFrame", CFrame.new(0, 21, -9, 1, 0, 0, 0, -1, 0, 0, 0, -1))
  soft(I[1], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[1], "Color", Color3.new(1, 1, 1))
  soft(I[1], "Material", Enum.Material.SmoothPlastic)
  soft(I[1], "Transparency", 1)
  pcall(function() I[1].DoubleSided = true end)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("SurfaceAppearance"); I[2].Name = "Look"
  I[2]:SetAttribute("SimPath", "Sky0.Look")
  soft(I[2], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[2], "Color", Color3.new(1, 0.62, 0.12))
  I[2].ColorMap = tex(assets, "sim:of_clock_ring")
  emissiveMask(I[2], tex(assets, "sim:of_clock_ring__em"))
  soft(I[2], "EmissiveStrength", 2.4)
  soft(I[2], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[2].Parent = I[1]
  I[3] = meshPart(assets, "sim:plane"); I[3].Name = "Sky1"
  I[3]:SetAttribute("SimPath", "Sky1")
  soft(I[3], "CFrame", CFrame.new(0, 21.03, -9, 1, 0, 0, 0, -1, 0, 0, 0, -1))
  soft(I[3], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[3], "Color", Color3.new(1, 1, 1))
  soft(I[3], "Material", Enum.Material.SmoothPlastic)
  soft(I[3], "Transparency", 1)
  pcall(function() I[3].DoubleSided = true end)
  I[3].Anchored = true; I[3].CanCollide = false; I[3].CanQuery = false; I[3].CanTouch = false; I[3].CastShadow = false
  I[3].Parent = folder
  I[4] = Instance.new("SurfaceAppearance"); I[4].Name = "Look"
  I[4]:SetAttribute("SimPath", "Sky1.Look")
  soft(I[4], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[4], "Color", Color3.new(0.12, 0.8, 0.72))
  I[4].ColorMap = tex(assets, "sim:of_clock_gear")
  emissiveMask(I[4], tex(assets, "sim:of_clock_gear__em"))
  soft(I[4], "EmissiveStrength", 2.4)
  soft(I[4], "EmissiveTint", Color3.new(0.12, 0.8, 0.72))
  I[4].Parent = I[3]
  I[5] = meshPart(assets, "sim:plane"); I[5].Name = "Sky2"
  I[5]:SetAttribute("SimPath", "Sky2")
  soft(I[5], "CFrame", CFrame.new(0, 21.06, -9, 1, 0, 0, 0, -1, 0, 0, 0, -1))
  soft(I[5], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[5], "Color", Color3.new(1, 1, 1))
  soft(I[5], "Material", Enum.Material.SmoothPlastic)
  soft(I[5], "Transparency", 1)
  pcall(function() I[5].DoubleSided = true end)
  I[5].Anchored = true; I[5].CanCollide = false; I[5].CanQuery = false; I[5].CanTouch = false; I[5].CastShadow = false
  I[5].Parent = folder
  I[6] = Instance.new("SurfaceAppearance"); I[6].Name = "Look"
  I[6]:SetAttribute("SimPath", "Sky2.Look")
  soft(I[6], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[6], "Color", Color3.new(1, 0.62, 0.12))
  I[6].ColorMap = tex(assets, "sim:of_clock_gear")
  emissiveMask(I[6], tex(assets, "sim:of_clock_gear__em"))
  soft(I[6], "EmissiveStrength", 2.4)
  soft(I[6], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[6].Parent = I[5]
  I[7] = meshPart(assets, "sim:plane"); I[7].Name = "Dial0"
  I[7]:SetAttribute("SimPath", "Dial0")
  soft(I[7], "CFrame", CFrame.new(0, 0.34, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[7], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[7], "Color", Color3.new(1, 1, 1))
  soft(I[7], "Material", Enum.Material.SmoothPlastic)
  soft(I[7], "Transparency", 1)
  pcall(function() I[7].DoubleSided = true end)
  I[7].Anchored = true; I[7].CanCollide = false; I[7].CanQuery = false; I[7].CanTouch = false; I[7].CastShadow = false
  I[7].Parent = folder
  I[8] = Instance.new("SurfaceAppearance"); I[8].Name = "Look"
  I[8]:SetAttribute("SimPath", "Dial0.Look")
  soft(I[8], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[8], "Color", Color3.new(1, 0.62, 0.12))
  I[8].ColorMap = tex(assets, "sim:of_clock_ring")
  emissiveMask(I[8], tex(assets, "sim:of_clock_ring__em"))
  soft(I[8], "EmissiveStrength", 2.6)
  soft(I[8], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[8].Parent = I[7]
  I[9] = meshPart(assets, "sim:plane"); I[9].Name = "Dial1"
  I[9]:SetAttribute("SimPath", "Dial1")
  soft(I[9], "CFrame", CFrame.new(0, 0.37, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[9], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[9], "Color", Color3.new(1, 1, 1))
  soft(I[9], "Material", Enum.Material.SmoothPlastic)
  soft(I[9], "Transparency", 1)
  pcall(function() I[9].DoubleSided = true end)
  I[9].Anchored = true; I[9].CanCollide = false; I[9].CanQuery = false; I[9].CanTouch = false; I[9].CastShadow = false
  I[9].Parent = folder
  I[10] = Instance.new("SurfaceAppearance"); I[10].Name = "Look"
  I[10]:SetAttribute("SimPath", "Dial1.Look")
  soft(I[10], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[10], "Color", Color3.new(0.12, 0.8, 0.72))
  I[10].ColorMap = tex(assets, "sim:of_clock_gear")
  emissiveMask(I[10], tex(assets, "sim:of_clock_gear__em"))
  soft(I[10], "EmissiveStrength", 2.6)
  soft(I[10], "EmissiveTint", Color3.new(0.12, 0.8, 0.72))
  I[10].Parent = I[9]
  I[11] = meshPart(assets, "sim:plane"); I[11].Name = "Dial2"
  I[11]:SetAttribute("SimPath", "Dial2")
  soft(I[11], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[11], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[11], "Color", Color3.new(1, 1, 1))
  soft(I[11], "Material", Enum.Material.SmoothPlastic)
  soft(I[11], "Transparency", 1)
  pcall(function() I[11].DoubleSided = true end)
  I[11].Anchored = true; I[11].CanCollide = false; I[11].CanQuery = false; I[11].CanTouch = false; I[11].CastShadow = false
  I[11].Parent = folder
  I[12] = Instance.new("SurfaceAppearance"); I[12].Name = "Look"
  I[12]:SetAttribute("SimPath", "Dial2.Look")
  soft(I[12], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[12], "Color", Color3.new(1, 0.62, 0.12))
  I[12].ColorMap = tex(assets, "sim:of_clock_gear")
  emissiveMask(I[12], tex(assets, "sim:of_clock_gear__em"))
  soft(I[12], "EmissiveStrength", 2.6)
  soft(I[12], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[12].Parent = I[11]
  I[13] = meshPart(assets, "sim:of_ring"); I[13].Name = "Ring0"
  I[13]:SetAttribute("SimPath", "Ring0")
  soft(I[13], "CFrame", CFrame.new(0, 17, -9, 1, 0, 0, 0, 0.9135, -0.4067, 0, 0.4067, 0.9135))
  soft(I[13], "Size", Vector3.new(1.1, 0.05, 1.1))
  soft(I[13], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[13], "Material", Enum.Material.SmoothPlastic)
  soft(I[13], "Transparency", 1)
  pcall(function() I[13].DoubleSided = true end)
  I[13].Anchored = true; I[13].CanCollide = false; I[13].CanQuery = false; I[13].CanTouch = false; I[13].CastShadow = false
  I[13].Parent = folder
  I[14] = meshPart(assets, "sim:of_hoop"); I[14].Name = "Ring0Glow"
  I[14]:SetAttribute("SimPath", "Ring0Glow")
  soft(I[14], "CFrame", CFrame.new(0, 17, -9, 1, 0, 0, 0, 0.9135, -0.4067, 0, 0.4067, 0.9135))
  soft(I[14], "Size", Vector3.new(1.1, 0.05, 1.1))
  soft(I[14], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[14], "Material", Enum.Material.Neon)
  soft(I[14], "Transparency", 1)
  pcall(function() I[14].DoubleSided = true end)
  I[14].Anchored = true; I[14].CanCollide = false; I[14].CanQuery = false; I[14].CanTouch = false; I[14].CastShadow = false
  I[14].Parent = folder
  I[15] = Instance.new("Part"); I[15].Name = "Planet0"
  I[15]:SetAttribute("SimPath", "Planet0")
  soft(I[15], "CFrame", CFrame.new(11, 17, -9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[15], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[15], "Transparency", 1)
  I[15].Anchored = true; I[15].CanCollide = false; I[15].CanQuery = false; I[15].CanTouch = false; I[15].CastShadow = false
  I[15].Parent = folder
  I[16] = Instance.new("Attachment"); I[16].Name = "T0"
  I[16]:SetAttribute("SimPath", "Planet0.T0")
  soft(I[16], "CFrame", CFrame.new(0, 0.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[16].Parent = I[15]
  I[17] = Instance.new("Attachment"); I[17].Name = "T1"
  I[17]:SetAttribute("SimPath", "Planet0.T1")
  soft(I[17], "CFrame", CFrame.new(0, -0.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[17].Parent = I[15]
  I[18] = Instance.new("Trail"); I[18].Name = "Trail"
  I[18]:SetAttribute("SimPath", "Planet0.Trail")
  soft(I[18], "Brightness", 4)
  soft(I[18], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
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
  I[19] = Instance.new("Attachment"); I[19].Name = "H"
  I[19]:SetAttribute("SimPath", "Planet0.H")
  soft(I[19], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[19].Parent = I[15]
  I[20] = Instance.new("ParticleEmitter"); I[20].Name = "Head"
  I[20]:SetAttribute("SimPath", "Planet0.H.Head")
  soft(I[20], "Brightness", 3)
  soft(I[20], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[20], "Enabled", true)
  soft(I[20], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[20], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[20], "FlipbookStartRandom", true)
  soft(I[20], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[20], "LightEmission", 1)
  soft(I[20], "LightInfluence", 0)
  soft(I[20], "LockedToPart", true)
  soft(I[20], "Rate", 0)
  soft(I[20], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 0.88, 0)}))
  soft(I[20], "Speed", NumberRange.new(0, 0))
  I[20].Texture = tex(assets, "sim:impact_star4_2x2")
  I[20].Rate = 0
  I[20].Parent = I[19]
  I[21] = meshPart(assets, "sim:of_ring"); I[21].Name = "Ring1"
  I[21]:SetAttribute("SimPath", "Ring1")
  soft(I[21], "CFrame", CFrame.new(0, 17, -9, 0.766, -0.6428, 0, 0.5567, 0.6634, 0.5, -0.3214, -0.383, 0.866))
  soft(I[21], "Size", Vector3.new(0.86, 0.05, 0.86))
  soft(I[21], "Color", Color3.new(0.95, 0.6, 0.25))
  soft(I[21], "Material", Enum.Material.SmoothPlastic)
  soft(I[21], "Transparency", 1)
  pcall(function() I[21].DoubleSided = true end)
  I[21].Anchored = true; I[21].CanCollide = false; I[21].CanQuery = false; I[21].CanTouch = false; I[21].CastShadow = false
  I[21].Parent = folder
  I[22] = meshPart(assets, "sim:of_hoop"); I[22].Name = "Ring1Glow"
  I[22]:SetAttribute("SimPath", "Ring1Glow")
  soft(I[22], "CFrame", CFrame.new(0, 17, -9, 0.766, -0.6428, 0, 0.5567, 0.6634, 0.5, -0.3214, -0.383, 0.866))
  soft(I[22], "Size", Vector3.new(0.86, 0.05, 0.86))
  soft(I[22], "Color", Color3.new(0.12, 0.8, 0.72))
  soft(I[22], "Material", Enum.Material.Neon)
  soft(I[22], "Transparency", 1)
  pcall(function() I[22].DoubleSided = true end)
  I[22].Anchored = true; I[22].CanCollide = false; I[22].CanQuery = false; I[22].CanTouch = false; I[22].CastShadow = false
  I[22].Parent = folder
  I[23] = Instance.new("Part"); I[23].Name = "Planet1"
  I[23]:SetAttribute("SimPath", "Planet1")
  soft(I[23], "CFrame", CFrame.new(-1.493, 12.765, -1.665, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[23], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[23], "Transparency", 1)
  I[23].Anchored = true; I[23].CanCollide = false; I[23].CanQuery = false; I[23].CanTouch = false; I[23].CastShadow = false
  I[23].Parent = folder
  I[24] = Instance.new("Attachment"); I[24].Name = "T0"
  I[24]:SetAttribute("SimPath", "Planet1.T0")
  soft(I[24], "CFrame", CFrame.new(0, 0.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[24].Parent = I[23]
  I[25] = Instance.new("Attachment"); I[25].Name = "T1"
  I[25]:SetAttribute("SimPath", "Planet1.T1")
  soft(I[25], "CFrame", CFrame.new(0, -0.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[25].Parent = I[23]
  I[26] = Instance.new("Trail"); I[26].Name = "Trail"
  I[26]:SetAttribute("SimPath", "Planet1.Trail")
  soft(I[26], "Brightness", 4)
  soft(I[26], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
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
  I[27] = Instance.new("Attachment"); I[27].Name = "H"
  I[27]:SetAttribute("SimPath", "Planet1.H")
  soft(I[27], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[27].Parent = I[23]
  I[28] = Instance.new("ParticleEmitter"); I[28].Name = "Head"
  I[28]:SetAttribute("SimPath", "Planet1.H.Head")
  soft(I[28], "Brightness", 3)
  soft(I[28], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[28], "Enabled", true)
  soft(I[28], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[28], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[28], "FlipbookStartRandom", true)
  soft(I[28], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[28], "LightEmission", 1)
  soft(I[28], "LightInfluence", 0)
  soft(I[28], "LockedToPart", true)
  soft(I[28], "Rate", 0)
  soft(I[28], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 0.88, 0)}))
  soft(I[28], "Speed", NumberRange.new(0, 0))
  I[28].Texture = tex(assets, "sim:impact_star4_2x2")
  I[28].Rate = 0
  I[28].Parent = I[27]
  I[29] = meshPart(assets, "sim:of_ring"); I[29].Name = "Ring2"
  I[29]:SetAttribute("SimPath", "Ring2")
  soft(I[29], "CFrame", CFrame.new(0, 17, -9, 0.866, 0.5, 0, -0.3214, 0.5567, -0.766, -0.383, 0.6634, 0.6428))
  soft(I[29], "Size", Vector3.new(0.62, 0.05, 0.62))
  soft(I[29], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[29], "Material", Enum.Material.SmoothPlastic)
  soft(I[29], "Transparency", 1)
  pcall(function() I[29].DoubleSided = true end)
  I[29].Anchored = true; I[29].CanCollide = false; I[29].CanQuery = false; I[29].CanTouch = false; I[29].CastShadow = false
  I[29].Parent = folder
  I[30] = meshPart(assets, "sim:of_hoop"); I[30].Name = "Ring2Glow"
  I[30]:SetAttribute("SimPath", "Ring2Glow")
  soft(I[30], "CFrame", CFrame.new(0, 17, -9, 0.866, 0.5, 0, -0.3214, 0.5567, -0.766, -0.383, 0.6634, 0.6428))
  soft(I[30], "Size", Vector3.new(0.62, 0.05, 0.62))
  soft(I[30], "Color", Color3.new(1, 0.33, 0.03))
  soft(I[30], "Material", Enum.Material.Neon)
  soft(I[30], "Transparency", 1)
  pcall(function() I[30].DoubleSided = true end)
  I[30].Anchored = true; I[30].CanCollide = false; I[30].CanQuery = false; I[30].CanTouch = false; I[30].CastShadow = false
  I[30].Parent = folder
  I[31] = Instance.new("Part"); I[31].Name = "Planet2"
  I[31]:SetAttribute("SimPath", "Planet2")
  soft(I[31], "CFrame", CFrame.new(-5.826, 15.376, -10.363, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[31], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[31], "Transparency", 1)
  I[31].Anchored = true; I[31].CanCollide = false; I[31].CanQuery = false; I[31].CanTouch = false; I[31].CastShadow = false
  I[31].Parent = folder
  I[32] = Instance.new("Attachment"); I[32].Name = "T0"
  I[32]:SetAttribute("SimPath", "Planet2.T0")
  soft(I[32], "CFrame", CFrame.new(0, 0.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[32].Parent = I[31]
  I[33] = Instance.new("Attachment"); I[33].Name = "T1"
  I[33]:SetAttribute("SimPath", "Planet2.T1")
  soft(I[33], "CFrame", CFrame.new(0, -0.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[33].Parent = I[31]
  I[34] = Instance.new("Trail"); I[34].Name = "Trail"
  I[34]:SetAttribute("SimPath", "Planet2.Trail")
  soft(I[34], "Brightness", 4)
  soft(I[34], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[34], "Enabled", true)
  soft(I[34], "FaceCamera", true)
  soft(I[34], "Lifetime", 0.465)
  soft(I[34], "LightEmission", 0.3)
  soft(I[34], "LightInfluence", 0)
  soft(I[34], "MinLength", 0.05)
  I[34].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[34], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[34], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[34].Parent = I[31]
  I[35] = Instance.new("Attachment"); I[35].Name = "H"
  I[35]:SetAttribute("SimPath", "Planet2.H")
  soft(I[35], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[35].Parent = I[31]
  I[36] = Instance.new("ParticleEmitter"); I[36].Name = "Head"
  I[36]:SetAttribute("SimPath", "Planet2.H.Head")
  soft(I[36], "Brightness", 3)
  soft(I[36], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[36], "Enabled", true)
  soft(I[36], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[36], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[36], "FlipbookStartRandom", true)
  soft(I[36], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[36], "LightEmission", 1)
  soft(I[36], "LightInfluence", 0)
  soft(I[36], "LockedToPart", true)
  soft(I[36], "Rate", 0)
  soft(I[36], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 0.88, 0)}))
  soft(I[36], "Speed", NumberRange.new(0, 0))
  I[36].Texture = tex(assets, "sim:impact_star4_2x2")
  I[36].Rate = 0
  I[36].Parent = I[35]
  I[37] = Instance.new("Part"); I[37].Name = "Pull"
  I[37]:SetAttribute("SimPath", "Pull")
  soft(I[37], "CFrame", CFrame.new(0, 17, -9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[37], "Size", Vector3.new(26, 26, 26))
  soft(I[37], "Transparency", 1)
  soft(I[37], "Shape", Enum.PartType.Ball)
  I[37].Anchored = true; I[37].CanCollide = false; I[37].CanQuery = false; I[37].CanTouch = false; I[37].CastShadow = false
  I[37].Parent = folder
  I[38] = Instance.new("ParticleEmitter"); I[38].Name = "Pull"
  I[38]:SetAttribute("SimPath", "Pull.Pull")
  soft(I[38], "Brightness", 4)
  soft(I[38], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[38], "Enabled", true)
  soft(I[38], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[38], "LightEmission", 1)
  soft(I[38], "LightInfluence", 0)
  soft(I[38], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[38], "Rate", 0)
  soft(I[38], "Rotation", NumberRange.new(90, 90))
  soft(I[38], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[38], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[38], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[38], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[38], "Speed", NumberRange.new(23.019, 30.692))
  soft(I[38], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[38].Texture = tex(assets, "sim:spark_needle")
  I[38].Rate = 0
  I[38].Parent = I[37]
  I[39] = Instance.new("Part"); I[39].Name = "Stop"
  I[39]:SetAttribute("SimPath", "Stop")
  soft(I[39], "CFrame", CFrame.new(-1.281, 7.67, 0.737, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[39], "Size", Vector3.new(1, 1, 1))
  soft(I[39], "Transparency", 1)
  I[39].Anchored = true; I[39].CanCollide = false; I[39].CanQuery = false; I[39].CanTouch = false; I[39].CastShadow = false
  I[39].Parent = folder
  I[40] = Instance.new("Attachment"); I[40].Name = "A"
  I[40]:SetAttribute("SimPath", "Stop.A")
  soft(I[40], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[40].Parent = I[39]
  I[41] = Instance.new("ParticleEmitter"); I[41].Name = "Glint"
  I[41]:SetAttribute("SimPath", "Stop.A.Glint")
  soft(I[41], "Brightness", 4)
  soft(I[41], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.8, 0.72))}))
  soft(I[41], "Enabled", true)
  soft(I[41], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[41], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[41], "FlipbookStartRandom", true)
  soft(I[41], "Lifetime", NumberRange.new(0.24, 0.24))
  soft(I[41], "LightEmission", 1)
  soft(I[41], "LightInfluence", 0)
  soft(I[41], "Rate", 0)
  soft(I[41], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.4, 3.5, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[41], "Speed", NumberRange.new(0, 0))
  I[41].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[41], "ZOffset", 4)
  I[41].Rate = 0
  I[41].Parent = I[40]
  I[42] = Instance.new("Part"); I[42].Name = "Hush"
  I[42]:SetAttribute("SimPath", "Hush")
  soft(I[42], "CFrame", CFrame.new(-1.281, 7.67, 0.737, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[42], "Size", Vector3.new(1, 1, 1))
  soft(I[42], "Transparency", 1)
  I[42].Anchored = true; I[42].CanCollide = false; I[42].CanQuery = false; I[42].CanTouch = false; I[42].CastShadow = false
  I[42].Parent = folder
  I[43] = Instance.new("Attachment"); I[43].Name = "A"
  I[43]:SetAttribute("SimPath", "Hush.A")
  soft(I[43], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[43].Parent = I[42]
  I[44] = Instance.new("ParticleEmitter"); I[44].Name = "Ring0"
  I[44]:SetAttribute("SimPath", "Hush.A.Ring0")
  soft(I[44], "Brightness", 2.5)
  soft(I[44], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.8, 0.72))}))
  soft(I[44], "Enabled", true)
  soft(I[44], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[44], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[44], "FlipbookBlendFrames", false)
  soft(I[44], "Lifetime", NumberRange.new(0.6, 0.6))
  soft(I[44], "LightEmission", 0.2)
  soft(I[44], "LightInfluence", 0)
  soft(I[44], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[44], "Rate", 0)
  soft(I[44], "Rotation", NumberRange.new(0, 360))
  soft(I[44], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.6, 0), NumberSequenceKeypoint.new(0.5, 6.8, 0), NumberSequenceKeypoint.new(1, 8, 0)}))
  soft(I[44], "Speed", NumberRange.new(0.0074, 0.0074))
  I[44].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[44], "ZOffset", 0.5)
  I[44].Rate = 0
  I[44].Parent = I[43]
  I[45] = Instance.new("ParticleEmitter"); I[45].Name = "Ring1"
  I[45]:SetAttribute("SimPath", "Hush.A.Ring1")
  soft(I[45], "Brightness", 5)
  soft(I[45], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[45], "Enabled", true)
  soft(I[45], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[45], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[45], "FlipbookBlendFrames", false)
  soft(I[45], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[45], "LightEmission", 0.2)
  soft(I[45], "LightInfluence", 0)
  soft(I[45], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[45], "Rate", 0)
  soft(I[45], "Rotation", NumberRange.new(0, 360))
  soft(I[45], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.4, 0), NumberSequenceKeypoint.new(0.5, 10.2, 0), NumberSequenceKeypoint.new(1, 12, 0)}))
  soft(I[45], "Speed", NumberRange.new(0.0074, 0.0074))
  I[45].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[45], "ZOffset", 0.5)
  I[45].Rate = 0
  I[45].Parent = I[43]
  I[46] = meshPart(assets, "sim:of_anvil"); I[46].Name = "Anvil"
  I[46]:SetAttribute("SimPath", "Anvil")
  soft(I[46], "CFrame", CFrame.new(0.8625, -4.025, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[46], "Size", Vector3.new(8.625, 4.025, 3.45))
  soft(I[46], "Color", Color3.new(1, 0.45, 0.06))
  soft(I[46], "Material", Enum.Material.Neon)
  soft(I[46], "Transparency", 1)
  pcall(function() I[46].DoubleSided = true end)
  I[46].Anchored = true; I[46].CanCollide = false; I[46].CanQuery = false; I[46].CanTouch = false; I[46].CastShadow = false
  I[46].Parent = folder
  I[47] = meshPart(assets, "sim:of_anvil"); I[47].Name = "AnvilSkin"
  I[47]:SetAttribute("SimPath", "AnvilSkin")
  soft(I[47], "CFrame", CFrame.new(0.8625, -4.025, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[47], "Size", Vector3.new(9.0563, 4.2262, 3.6225))
  soft(I[47], "Color", Color3.new(1, 1, 1))
  soft(I[47], "Material", Enum.Material.SmoothPlastic)
  soft(I[47], "Transparency", 1)
  pcall(function() I[47].DoubleSided = true end)
  I[47].Anchored = true; I[47].CanCollide = false; I[47].CanQuery = false; I[47].CanTouch = false; I[47].CastShadow = false
  I[47].Parent = folder
  I[48] = Instance.new("SurfaceAppearance"); I[48].Name = "Look"
  I[48]:SetAttribute("SimPath", "AnvilSkin.Look")
  soft(I[48], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[48], "Color", Color3.new(1, 0.62, 0.12))
  I[48].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[48], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[48], "EmissiveStrength", 2)
  soft(I[48], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[48].Parent = I[47]
  I[49] = Instance.new("Part"); I[49].Name = "AnvilRise"
  I[49]:SetAttribute("SimPath", "AnvilRise")
  soft(I[49], "CFrame", CFrame.new(0, 0.45, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[49], "Size", Vector3.new(1.68, 0.1, 1.68))
  soft(I[49], "Transparency", 1)
  I[49].Anchored = true; I[49].CanCollide = false; I[49].CanQuery = false; I[49].CanTouch = false; I[49].CastShadow = false
  I[49].Parent = folder
  I[50] = Instance.new("Attachment"); I[50].Name = "A"
  I[50]:SetAttribute("SimPath", "AnvilRise.A")
  soft(I[50], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[50].Parent = I[49]
  I[51] = Instance.new("ParticleEmitter"); I[51].Name = "Ring0"
  I[51]:SetAttribute("SimPath", "AnvilRise.A.Ring0")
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
  soft(I[51], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4, 0), NumberSequenceKeypoint.new(1, 7, 0)}))
  soft(I[51], "Speed", NumberRange.new(0.0074, 0.0074))
  I[51].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[51], "ZOffset", 0.3)
  I[51].Rate = 0
  I[51].Parent = I[50]
  I[52] = Instance.new("ParticleEmitter"); I[52].Name = "Race"
  I[52]:SetAttribute("SimPath", "AnvilRise.Race")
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
  soft(I[52], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.896, 0.336), NumberSequenceKeypoint.new(0.5, 0.672, 0.224), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[52], "Speed", NumberRange.new(12.3948, 27.2686))
  soft(I[52], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[52].Texture = tex(assets, "sim:spark_needle")
  I[52].Rate = 0
  I[52].Parent = I[49]
  I[53] = Instance.new("Part"); I[53].Name = "AnvilRiseDust"
  I[53]:SetAttribute("SimPath", "AnvilRiseDust")
  soft(I[53], "CFrame", CFrame.new(0, 2.06, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[53], "Size", Vector3.new(2.24, 0.5, 2.24))
  soft(I[53], "Transparency", 1)
  I[53].Anchored = true; I[53].CanCollide = false; I[53].CanQuery = false; I[53].CanTouch = false; I[53].CastShadow = false
  I[53].Parent = folder
  I[54] = Instance.new("ParticleEmitter"); I[54].Name = "Puffs"
  I[54]:SetAttribute("SimPath", "AnvilRiseDust.Puffs")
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
  soft(I[54], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.392, 0.112), NumberSequenceKeypoint.new(1, 1.064, 0.224)}))
  soft(I[54], "Speed", NumberRange.new(5.7843, 11.5685))
  I[54].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[54], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[54].Rate = 0
  I[54].Parent = I[53]
  I[55] = meshPart(assets, "sim:of_hammer"); I[55].Name = "House"
  I[55]:SetAttribute("SimPath", "House")
  soft(I[55], "CFrame", CFrame.new(0, 40, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[55], "Size", Vector3.new(7.14, 27.272, 8.28))
  soft(I[55], "Color", Color3.new(1, 1, 1))
  soft(I[55], "Material", Enum.Material.SmoothPlastic)
  soft(I[55], "Transparency", 1)
  pcall(function() I[55].DoubleSided = true end)
  I[55].Anchored = true; I[55].CanCollide = false; I[55].CanQuery = false; I[55].CanTouch = false; I[55].CastShadow = false
  I[55].Parent = folder
  I[56] = Instance.new("SurfaceAppearance"); I[56].Name = "Look"
  I[56]:SetAttribute("SimPath", "House.Look")
  I[56].ColorMap = tex(assets, "sim:of_apex_color")
  I[56].Parent = I[55]
  I[57] = Instance.new("Attachment"); I[57].Name = "A"
  I[57]:SetAttribute("SimPath", "House.A")
  soft(I[57], "CFrame", CFrame.new(0, -9.8179, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[57].Parent = I[55]
  I[58] = Instance.new("ParticleEmitter"); I[58].Name = "Flame"
  I[58]:SetAttribute("SimPath", "House.A.Flame")
  soft(I[58], "Brightness", 8)
  soft(I[58], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.6, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[58], "Enabled", true)
  soft(I[58], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[58], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[58], "FlipbookBlendFrames", false)
  soft(I[58], "Lifetime", NumberRange.new(0.375, 0.75))
  soft(I[58], "LightInfluence", 0)
  soft(I[58], "Rate", 0)
  soft(I[58], "Rotation", NumberRange.new(0, 360))
  soft(I[58], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.5, 1), NumberSequenceKeypoint.new(0.4, 3, 1), NumberSequenceKeypoint.new(1, 0.2, 0)}))
  soft(I[58], "Speed", NumberRange.new(1.4756, 6.6401))
  soft(I[58], "SpreadAngle", Vector2.new(180, 180))
  I[58].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[58], "ZOffset", -2)
  I[58].Rate = 0
  I[58].Parent = I[57]
  I[59] = meshPart(assets, "sim:of_hammer"); I[59].Name = "HouseGlow"
  I[59]:SetAttribute("SimPath", "HouseGlow")
  soft(I[59], "CFrame", CFrame.new(0, 40, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[59], "Size", Vector3.new(7.4256, 28.3629, 8.6112))
  soft(I[59], "Color", Color3.new(1, 0.33, 0.03))
  soft(I[59], "Material", Enum.Material.Neon)
  soft(I[59], "Transparency", 1)
  pcall(function() I[59].DoubleSided = true end)
  I[59].Anchored = true; I[59].CanCollide = false; I[59].CanQuery = false; I[59].CanTouch = false; I[59].CastShadow = false
  I[59].Parent = folder
  I[60] = Instance.new("Part"); I[60].Name = "Tear0"
  I[60]:SetAttribute("SimPath", "Tear0")
  soft(I[60], "CFrame", CFrame.new(4.6, 34, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[60], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[60], "Transparency", 1)
  I[60].Anchored = true; I[60].CanCollide = false; I[60].CanQuery = false; I[60].CanTouch = false; I[60].CastShadow = false
  I[60].Parent = folder
  I[61] = Instance.new("Attachment"); I[61].Name = "T0"
  I[61]:SetAttribute("SimPath", "Tear0.T0")
  soft(I[61], "CFrame", CFrame.new(0, 0.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[61].Parent = I[60]
  I[62] = Instance.new("Attachment"); I[62].Name = "T1"
  I[62]:SetAttribute("SimPath", "Tear0.T1")
  soft(I[62], "CFrame", CFrame.new(0, -0.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[62].Parent = I[60]
  I[63] = Instance.new("Trail"); I[63].Name = "Trail"
  I[63]:SetAttribute("SimPath", "Tear0.Trail")
  soft(I[63], "Brightness", 4)
  soft(I[63], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[63], "Enabled", true)
  soft(I[63], "FaceCamera", true)
  soft(I[63], "Lifetime", 0.332)
  soft(I[63], "LightEmission", 0.3)
  soft(I[63], "LightInfluence", 0)
  soft(I[63], "MinLength", 0.05)
  I[63].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[63], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[63], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[63].Parent = I[60]
  I[64] = Instance.new("Part"); I[64].Name = "Tear1"
  I[64]:SetAttribute("SimPath", "Tear1")
  soft(I[64], "CFrame", CFrame.new(2.3, 34, -9.0163, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[64], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[64], "Transparency", 1)
  I[64].Anchored = true; I[64].CanCollide = false; I[64].CanQuery = false; I[64].CanTouch = false; I[64].CastShadow = false
  I[64].Parent = folder
  I[65] = Instance.new("Attachment"); I[65].Name = "T0"
  I[65]:SetAttribute("SimPath", "Tear1.T0")
  soft(I[65], "CFrame", CFrame.new(0, 0.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[65].Parent = I[64]
  I[66] = Instance.new("Attachment"); I[66].Name = "T1"
  I[66]:SetAttribute("SimPath", "Tear1.T1")
  soft(I[66], "CFrame", CFrame.new(0, -0.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[66].Parent = I[64]
  I[67] = Instance.new("Trail"); I[67].Name = "Trail"
  I[67]:SetAttribute("SimPath", "Tear1.Trail")
  soft(I[67], "Brightness", 4)
  soft(I[67], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[67], "Enabled", true)
  soft(I[67], "FaceCamera", true)
  soft(I[67], "Lifetime", 0.332)
  soft(I[67], "LightEmission", 0.3)
  soft(I[67], "LightInfluence", 0)
  soft(I[67], "MinLength", 0.05)
  I[67].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[67], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[67], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[67].Parent = I[64]
  I[68] = Instance.new("Part"); I[68].Name = "Tear2"
  I[68]:SetAttribute("SimPath", "Tear2")
  soft(I[68], "CFrame", CFrame.new(-2.3, 34, -9.0163, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[68], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[68], "Transparency", 1)
  I[68].Anchored = true; I[68].CanCollide = false; I[68].CanQuery = false; I[68].CanTouch = false; I[68].CastShadow = false
  I[68].Parent = folder
  I[69] = Instance.new("Attachment"); I[69].Name = "T0"
  I[69]:SetAttribute("SimPath", "Tear2.T0")
  soft(I[69], "CFrame", CFrame.new(0, 0.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[69].Parent = I[68]
  I[70] = Instance.new("Attachment"); I[70].Name = "T1"
  I[70]:SetAttribute("SimPath", "Tear2.T1")
  soft(I[70], "CFrame", CFrame.new(0, -0.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[70].Parent = I[68]
  I[71] = Instance.new("Trail"); I[71].Name = "Trail"
  I[71]:SetAttribute("SimPath", "Tear2.Trail")
  soft(I[71], "Brightness", 4)
  soft(I[71], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[71], "Enabled", true)
  soft(I[71], "FaceCamera", true)
  soft(I[71], "Lifetime", 0.332)
  soft(I[71], "LightEmission", 0.3)
  soft(I[71], "LightInfluence", 0)
  soft(I[71], "MinLength", 0.05)
  I[71].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[71], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[71], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[71].Parent = I[68]
  I[72] = Instance.new("Part"); I[72].Name = "Tear3"
  I[72]:SetAttribute("SimPath", "Tear3")
  soft(I[72], "CFrame", CFrame.new(-4.6, 34, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[72], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[72], "Transparency", 1)
  I[72].Anchored = true; I[72].CanCollide = false; I[72].CanQuery = false; I[72].CanTouch = false; I[72].CastShadow = false
  I[72].Parent = folder
  I[73] = Instance.new("Attachment"); I[73].Name = "T0"
  I[73]:SetAttribute("SimPath", "Tear3.T0")
  soft(I[73], "CFrame", CFrame.new(0, 0.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[73].Parent = I[72]
  I[74] = Instance.new("Attachment"); I[74].Name = "T1"
  I[74]:SetAttribute("SimPath", "Tear3.T1")
  soft(I[74], "CFrame", CFrame.new(0, -0.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[74].Parent = I[72]
  I[75] = Instance.new("Trail"); I[75].Name = "Trail"
  I[75]:SetAttribute("SimPath", "Tear3.Trail")
  soft(I[75], "Brightness", 4)
  soft(I[75], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[75], "Enabled", true)
  soft(I[75], "FaceCamera", true)
  soft(I[75], "Lifetime", 0.332)
  soft(I[75], "LightEmission", 0.3)
  soft(I[75], "LightInfluence", 0)
  soft(I[75], "MinLength", 0.05)
  I[75].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[75], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[75], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[75].Parent = I[72]
  I[76] = Instance.new("Part"); I[76].Name = "Tear4"
  I[76]:SetAttribute("SimPath", "Tear4")
  soft(I[76], "CFrame", CFrame.new(-2.3, 34, -16.9837, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[76], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[76], "Transparency", 1)
  I[76].Anchored = true; I[76].CanCollide = false; I[76].CanQuery = false; I[76].CanTouch = false; I[76].CastShadow = false
  I[76].Parent = folder
  I[77] = Instance.new("Attachment"); I[77].Name = "T0"
  I[77]:SetAttribute("SimPath", "Tear4.T0")
  soft(I[77], "CFrame", CFrame.new(0, 0.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[77].Parent = I[76]
  I[78] = Instance.new("Attachment"); I[78].Name = "T1"
  I[78]:SetAttribute("SimPath", "Tear4.T1")
  soft(I[78], "CFrame", CFrame.new(0, -0.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[78].Parent = I[76]
  I[79] = Instance.new("Trail"); I[79].Name = "Trail"
  I[79]:SetAttribute("SimPath", "Tear4.Trail")
  soft(I[79], "Brightness", 4)
  soft(I[79], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[79], "Enabled", true)
  soft(I[79], "FaceCamera", true)
  soft(I[79], "Lifetime", 0.332)
  soft(I[79], "LightEmission", 0.3)
  soft(I[79], "LightInfluence", 0)
  soft(I[79], "MinLength", 0.05)
  I[79].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[79], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[79], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[79].Parent = I[76]
  I[80] = Instance.new("Part"); I[80].Name = "Tear5"
  I[80]:SetAttribute("SimPath", "Tear5")
  soft(I[80], "CFrame", CFrame.new(2.3, 34, -16.9837, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[80], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[80], "Transparency", 1)
  I[80].Anchored = true; I[80].CanCollide = false; I[80].CanQuery = false; I[80].CanTouch = false; I[80].CastShadow = false
  I[80].Parent = folder
  I[81] = Instance.new("Attachment"); I[81].Name = "T0"
  I[81]:SetAttribute("SimPath", "Tear5.T0")
  soft(I[81], "CFrame", CFrame.new(0, 0.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[81].Parent = I[80]
  I[82] = Instance.new("Attachment"); I[82].Name = "T1"
  I[82]:SetAttribute("SimPath", "Tear5.T1")
  soft(I[82], "CFrame", CFrame.new(0, -0.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[82].Parent = I[80]
  I[83] = Instance.new("Trail"); I[83].Name = "Trail"
  I[83]:SetAttribute("SimPath", "Tear5.Trail")
  soft(I[83], "Brightness", 4)
  soft(I[83], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[83], "Enabled", true)
  soft(I[83], "FaceCamera", true)
  soft(I[83], "Lifetime", 0.332)
  soft(I[83], "LightEmission", 0.3)
  soft(I[83], "LightInfluence", 0)
  soft(I[83], "MinLength", 0.05)
  I[83].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[83], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[83], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[83].Parent = I[80]
  I[84] = Instance.new("Part"); I[84].Name = "Hit"
  I[84]:SetAttribute("SimPath", "Hit")
  soft(I[84], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[84], "Size", Vector3.new(3.36, 3.36, 3.36))
  soft(I[84], "Transparency", 1)
  soft(I[84], "Shape", Enum.PartType.Ball)
  I[84].Anchored = true; I[84].CanCollide = false; I[84].CanQuery = false; I[84].CanTouch = false; I[84].CastShadow = false
  I[84].Parent = folder
  I[85] = Instance.new("Attachment"); I[85].Name = "A"
  I[85]:SetAttribute("SimPath", "Hit.A")
  soft(I[85], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[85].Parent = I[84]
  I[86] = Instance.new("ParticleEmitter"); I[86].Name = "Flash"
  I[86]:SetAttribute("SimPath", "Hit.A.Flash")
  soft(I[86], "Brightness", 4)
  soft(I[86], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[86], "Enabled", true)
  soft(I[86], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[86], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[86], "FlipbookStartRandom", true)
  soft(I[86], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[86], "LightEmission", 1)
  soft(I[86], "LightInfluence", 0)
  soft(I[86], "Rate", 0)
  soft(I[86], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 5.25, 0), NumberSequenceKeypoint.new(1, 9.45, 0)}))
  soft(I[86], "Speed", NumberRange.new(0, 0))
  I[86].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[86], "ZOffset", 6)
  I[86].Rate = 0
  I[86].Parent = I[85]
  I[87] = Instance.new("ParticleEmitter"); I[87].Name = "Burst"
  I[87]:SetAttribute("SimPath", "Hit.A.Burst")
  soft(I[87], "Brightness", 8)
  soft(I[87], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[87], "Enabled", true)
  soft(I[87], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[87], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[87], "FlipbookBlendFrames", false)
  soft(I[87], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[87], "LightInfluence", 0)
  soft(I[87], "Rate", 0)
  soft(I[87], "Rotation", NumberRange.new(0, 360))
  soft(I[87], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6.3, 0), NumberSequenceKeypoint.new(1, 15.75, 0)}))
  soft(I[87], "Speed", NumberRange.new(0, 0))
  I[87].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[87], "ZOffset", 3)
  I[87].Rate = 0
  I[87].Parent = I[85]
  I[88] = Instance.new("ParticleEmitter"); I[88].Name = "Dark"
  I[88]:SetAttribute("SimPath", "Hit.A.Dark")
  soft(I[88], "Brightness", 3)
  soft(I[88], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[88], "Enabled", true)
  soft(I[88], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[88], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[88], "FlipbookBlendFrames", false)
  soft(I[88], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[88], "LightInfluence", 0)
  soft(I[88], "Rate", 0)
  soft(I[88], "Rotation", NumberRange.new(0, 360))
  soft(I[88], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 8.4, 0), NumberSequenceKeypoint.new(1, 17.85, 0)}))
  soft(I[88], "Speed", NumberRange.new(0, 0))
  I[88].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[88], "ZOffset", 0.5)
  I[88].Rate = 0
  I[88].Parent = I[85]
  I[89] = Instance.new("ParticleEmitter"); I[89].Name = "Bolt"
  I[89]:SetAttribute("SimPath", "Hit.A.Bolt")
  soft(I[89], "Brightness", 6)
  soft(I[89], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[89], "Enabled", true)
  soft(I[89], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[89], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[89], "FlipbookStartRandom", true)
  soft(I[89], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[89], "LightEmission", 1)
  soft(I[89], "LightInfluence", 0)
  soft(I[89], "Rate", 0)
  soft(I[89], "Rotation", NumberRange.new(0, 360))
  soft(I[89], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 7.35, 2.1), NumberSequenceKeypoint.new(1, 12.6, 3.15)}))
  soft(I[89], "Speed", NumberRange.new(0, 0))
  I[89].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[89], "ZOffset", 4)
  I[89].Rate = 0
  I[89].Parent = I[85]
  I[90] = Instance.new("ParticleEmitter"); I[90].Name = "Needles"
  I[90]:SetAttribute("SimPath", "Hit.Needles")
  soft(I[90], "Brightness", 4.5)
  soft(I[90], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[90], "Drag", 3.689)
  soft(I[90], "Enabled", true)
  soft(I[90], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[90], "LightEmission", 0.5)
  soft(I[90], "LightInfluence", 0)
  soft(I[90], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[90], "Rate", 0)
  soft(I[90], "Rotation", NumberRange.new(90, 90))
  soft(I[90], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[90], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 2.625, 0.945), NumberSequenceKeypoint.new(0.6, 1.785, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[90], "Speed", NumberRange.new(65.0729, 127.0471))
  soft(I[90], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[90].Texture = tex(assets, "sim:spark_needle")
  soft(I[90], "ZOffset", 2)
  I[90].Rate = 0
  I[90].Parent = I[84]
  I[91] = Instance.new("ParticleEmitter"); I[91].Name = "Fire"
  I[91]:SetAttribute("SimPath", "Hit.Fire")
  soft(I[91], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[91], "Brightness", 7)
  soft(I[91], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[91], "Drag", 2.951)
  soft(I[91], "Enabled", true)
  soft(I[91], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[91], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[91], "FlipbookBlendFrames", false)
  soft(I[91], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[91], "LightInfluence", 0)
  soft(I[91], "Rate", 0)
  soft(I[91], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[91], "Rotation", NumberRange.new(0, 360))
  soft(I[91], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[91], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.68, 0), NumberSequenceKeypoint.new(0.3, 5.25, 1.47), NumberSequenceKeypoint.new(1, 1.26, 0)}))
  soft(I[91], "Speed", NumberRange.new(13.9442, 37.1845))
  I[91].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[91], "ZOffset", 1.5)
  I[91].Rate = 0
  I[91].Parent = I[84]
  I[92] = Instance.new("ParticleEmitter"); I[92].Name = "Smoke"
  I[92]:SetAttribute("SimPath", "Hit.Smoke")
  soft(I[92], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[92], "Brightness", 3)
  soft(I[92], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[92], "Drag", 2.213)
  soft(I[92], "Enabled", true)
  soft(I[92], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[92], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[92], "FlipbookBlendFrames", false)
  soft(I[92], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[92], "LightInfluence", 0.1)
  soft(I[92], "Rate", 0)
  soft(I[92], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[92], "Rotation", NumberRange.new(0, 360))
  soft(I[92], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[92], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.1, 0), NumberSequenceKeypoint.new(1, 6.825, 1.575)}))
  soft(I[92], "Speed", NumberRange.new(9.2961, 23.2403))
  I[92].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[92], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[92], "ZOffset", -1)
  I[92].Rate = 0
  I[92].Parent = I[84]
  I[93] = Instance.new("Part"); I[93].Name = "HitSky"
  I[93]:SetAttribute("SimPath", "HitSky")
  soft(I[93], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[93], "Size", Vector3.new(1, 1, 1))
  soft(I[93], "Transparency", 1)
  I[93].Anchored = true; I[93].CanCollide = false; I[93].CanQuery = false; I[93].CanTouch = false; I[93].CastShadow = false
  I[93].Parent = folder
  I[94] = Instance.new("Attachment"); I[94].Name = "A"
  I[94]:SetAttribute("SimPath", "HitSky.A")
  soft(I[94], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[94].Parent = I[93]
  I[95] = Instance.new("ParticleEmitter"); I[95].Name = "Up"
  I[95]:SetAttribute("SimPath", "HitSky.A.Up")
  soft(I[95], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[95], "Brightness", 4)
  soft(I[95], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[95], "Drag", 1.623)
  soft(I[95], "Enabled", true)
  soft(I[95], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[95], "LightEmission", 1)
  soft(I[95], "LightInfluence", 0)
  soft(I[95], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[95], "Rate", 0)
  soft(I[95], "Rotation", NumberRange.new(90, 90))
  soft(I[95], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.52, 0.4), NumberSequenceKeypoint.new(0.4, 1.575, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[95], "Speed", NumberRange.new(52.6781, 114.6522))
  soft(I[95], "SpreadAngle", Vector2.new(40, 40))
  soft(I[95], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[95].Texture = tex(assets, "sim:spark_needle")
  soft(I[95], "ZOffset", 1)
  I[95].Rate = 0
  I[95].Parent = I[94]
  I[96] = Instance.new("ParticleEmitter"); I[96].Name = "Drops"
  I[96]:SetAttribute("SimPath", "HitSky.A.Drops")
  soft(I[96], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[96], "Brightness", 9)
  soft(I[96], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[96], "Drag", 0.738)
  soft(I[96], "Enabled", true)
  soft(I[96], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[96], "LightEmission", 1)
  soft(I[96], "LightInfluence", 0)
  soft(I[96], "Rate", 0)
  soft(I[96], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[96], "Speed", NumberRange.new(24.7897, 71.2703))
  soft(I[96], "SpreadAngle", Vector2.new(65, 65))
  I[96].Texture = tex(assets, "sim:glow_soft")
  I[96].Rate = 0
  I[96].Parent = I[94]
  I[97] = Instance.new("Part"); I[97].Name = "Floor"
  I[97]:SetAttribute("SimPath", "Floor")
  soft(I[97], "CFrame", CFrame.new(0, 0.45, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[97], "Size", Vector3.new(7.68, 0.1, 7.68))
  soft(I[97], "Transparency", 1)
  I[97].Anchored = true; I[97].CanCollide = false; I[97].CanQuery = false; I[97].CanTouch = false; I[97].CastShadow = false
  I[97].Parent = folder
  I[98] = Instance.new("Attachment"); I[98].Name = "A"
  I[98]:SetAttribute("SimPath", "Floor.A")
  soft(I[98], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[98].Parent = I[97]
  I[99] = Instance.new("ParticleEmitter"); I[99].Name = "Ring0"
  I[99]:SetAttribute("SimPath", "Floor.A.Ring0")
  soft(I[99], "Brightness", 5)
  soft(I[99], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[99], "Enabled", true)
  soft(I[99], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[99], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[99], "FlipbookBlendFrames", false)
  soft(I[99], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[99], "LightEmission", 0.2)
  soft(I[99], "LightInfluence", 0)
  soft(I[99], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[99], "Rate", 0)
  soft(I[99], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6.4, 0), NumberSequenceKeypoint.new(1, 32, 0)}))
  soft(I[99], "Speed", NumberRange.new(0.0074, 0.0074))
  I[99].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[99], "ZOffset", 0.3)
  I[99].Rate = 0
  I[99].Parent = I[98]
  I[100] = Instance.new("ParticleEmitter"); I[100].Name = "Ring1"
  I[100]:SetAttribute("SimPath", "Floor.A.Ring1")
  soft(I[100], "Brightness", 5)
  soft(I[100], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[100], "Enabled", true)
  soft(I[100], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[100], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[100], "FlipbookBlendFrames", false)
  soft(I[100], "Lifetime", NumberRange.new(0.78, 0.78))
  soft(I[100], "LightEmission", 0.2)
  soft(I[100], "LightInfluence", 0)
  soft(I[100], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[100], "Rate", 0)
  soft(I[100], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6.4, 0), NumberSequenceKeypoint.new(1, 24.96, 0)}))
  soft(I[100], "Speed", NumberRange.new(0.0074, 0.0074))
  I[100].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[100], "ZOffset", 0.25)
  I[100].Rate = 0
  I[100].Parent = I[98]
  I[101] = Instance.new("ParticleEmitter"); I[101].Name = "Ring2"
  I[101]:SetAttribute("SimPath", "Floor.A.Ring2")
  soft(I[101], "Brightness", 5)
  soft(I[101], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[101], "Enabled", true)
  soft(I[101], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[101], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[101], "FlipbookBlendFrames", false)
  soft(I[101], "Lifetime", NumberRange.new(0.93, 0.93))
  soft(I[101], "LightEmission", 0.2)
  soft(I[101], "LightInfluence", 0)
  soft(I[101], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[101], "Rate", 0)
  soft(I[101], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6.4, 0), NumberSequenceKeypoint.new(1, 17.92, 0)}))
  soft(I[101], "Speed", NumberRange.new(0.0074, 0.0074))
  I[101].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[101], "ZOffset", 0.2)
  I[101].Rate = 0
  I[101].Parent = I[98]
  I[102] = Instance.new("ParticleEmitter"); I[102].Name = "Race"
  I[102]:SetAttribute("SimPath", "Floor.Race")
  soft(I[102], "Brightness", 4)
  soft(I[102], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[102], "Drag", 3.689)
  soft(I[102], "Enabled", true)
  soft(I[102], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[102], "LightEmission", 0.6)
  soft(I[102], "LightInfluence", 0)
  soft(I[102], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[102], "Rate", 0)
  soft(I[102], "Rotation", NumberRange.new(90, 90))
  soft(I[102], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[102], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[102], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.096, 1.536), NumberSequenceKeypoint.new(0.5, 3.072, 1.024), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[102], "Speed", NumberRange.new(56.6621, 124.6567))
  soft(I[102], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[102].Texture = tex(assets, "sim:spark_needle")
  I[102].Rate = 0
  I[102].Parent = I[97]
  I[103] = Instance.new("Part"); I[103].Name = "FloorDust"
  I[103]:SetAttribute("SimPath", "FloorDust")
  soft(I[103], "CFrame", CFrame.new(0, 4.06, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[103], "Size", Vector3.new(10.24, 0.5, 10.24))
  soft(I[103], "Transparency", 1)
  I[103].Anchored = true; I[103].CanCollide = false; I[103].CanQuery = false; I[103].CanTouch = false; I[103].CastShadow = false
  I[103].Parent = folder
  I[104] = Instance.new("ParticleEmitter"); I[104].Name = "Puffs"
  I[104]:SetAttribute("SimPath", "FloorDust.Puffs")
  soft(I[104], "Brightness", 4)
  soft(I[104], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[104], "Drag", 2.213)
  soft(I[104], "Enabled", true)
  soft(I[104], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[104], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[104], "FlipbookBlendFrames", false)
  soft(I[104], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[104], "LightInfluence", 0.2)
  soft(I[104], "Rate", 0)
  soft(I[104], "Rotation", NumberRange.new(0, 360))
  soft(I[104], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[104], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[104], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.792, 0.512), NumberSequenceKeypoint.new(1, 4.864, 1.024)}))
  soft(I[104], "Speed", NumberRange.new(26.4423, 52.8846))
  I[104].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[104], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[104].Rate = 0
  I[104].Parent = I[103]
  I[105] = meshPart(assets, "sim:dome"); I[105].Name = "FloorDome"
  I[105]:SetAttribute("SimPath", "FloorDome")
  soft(I[105], "CFrame", CFrame.new(0, 0.1, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[105], "Size", Vector3.new(2, 1, 2))
  soft(I[105], "Color", Color3.new(1, 1, 1))
  soft(I[105], "Material", Enum.Material.SmoothPlastic)
  soft(I[105], "Transparency", 1)
  pcall(function() I[105].DoubleSided = true end)
  I[105].Anchored = true; I[105].CanCollide = false; I[105].CanQuery = false; I[105].CanTouch = false; I[105].CastShadow = false
  I[105].Parent = folder
  I[106] = Instance.new("SurfaceAppearance"); I[106].Name = "Look"
  I[106]:SetAttribute("SimPath", "FloorDome.Look")
  soft(I[106], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[106], "Color", Color3.new(1, 0.62, 0.12))
  I[106].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[106], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[106], "EmissiveStrength", 2.5)
  soft(I[106], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[106].Parent = I[105]
  I[107] = meshPart(assets, "sim:dome"); I[107].Name = "FloorShell"
  I[107]:SetAttribute("SimPath", "FloorShell")
  soft(I[107], "CFrame", CFrame.new(0, 0.1, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[107], "Size", Vector3.new(2, 1, 2))
  soft(I[107], "Color", Color3.new(0.75, 0.2, 0.01))
  soft(I[107], "Material", Enum.Material.Neon)
  soft(I[107], "Transparency", 1)
  pcall(function() I[107].DoubleSided = true end)
  I[107].Anchored = true; I[107].CanCollide = false; I[107].CanQuery = false; I[107].CanTouch = false; I[107].CastShadow = false
  I[107].Parent = folder
  I[108] = meshPart(assets, "sim:plane"); I[108].Name = "ScarCrack0"
  I[108]:SetAttribute("SimPath", "ScarCrack0")
  soft(I[108], "CFrame", CFrame.new(0, 0.24, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[108], "Size", Vector3.new(13, 0.05, 13))
  soft(I[108], "Color", Color3.new(1, 1, 1))
  soft(I[108], "Material", Enum.Material.SmoothPlastic)
  soft(I[108], "Transparency", 1)
  pcall(function() I[108].DoubleSided = true end)
  I[108].Anchored = true; I[108].CanCollide = false; I[108].CanQuery = false; I[108].CanTouch = false; I[108].CastShadow = false
  I[108].Parent = folder
  I[109] = Instance.new("SurfaceAppearance"); I[109].Name = "Look"
  I[109]:SetAttribute("SimPath", "ScarCrack0.Look")
  soft(I[109], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[109], "Color", Color3.new(1, 0.33, 0.03))
  I[109].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[109], tex(assets, "sim:crack_glow__em"))
  soft(I[109], "EmissiveStrength", 3.5)
  soft(I[109], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[109].Parent = I[108]
  I[110] = meshPart(assets, "sim:plane"); I[110].Name = "ScarCrack1"
  I[110]:SetAttribute("SimPath", "ScarCrack1")
  soft(I[110], "CFrame", CFrame.new(0, 0.26, -13, 0.225, 0, 0.9744, 0, 1, 0, -0.9744, 0, 0.225))
  soft(I[110], "Size", Vector3.new(9.36, 0.05, 9.36))
  soft(I[110], "Color", Color3.new(1, 1, 1))
  soft(I[110], "Material", Enum.Material.SmoothPlastic)
  soft(I[110], "Transparency", 1)
  pcall(function() I[110].DoubleSided = true end)
  I[110].Anchored = true; I[110].CanCollide = false; I[110].CanQuery = false; I[110].CanTouch = false; I[110].CastShadow = false
  I[110].Parent = folder
  I[111] = Instance.new("SurfaceAppearance"); I[111].Name = "Look"
  I[111]:SetAttribute("SimPath", "ScarCrack1.Look")
  soft(I[111], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[111], "Color", Color3.new(1, 0.33, 0.03))
  I[111].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[111], tex(assets, "sim:crack_glow__em"))
  soft(I[111], "EmissiveStrength", 3.5)
  soft(I[111], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[111].Parent = I[110]
  I[112] = meshPart(assets, "sim:plane"); I[112].Name = "ScarCrack2"
  I[112]:SetAttribute("SimPath", "ScarCrack2")
  soft(I[112], "CFrame", CFrame.new(0, 0.28, -13, -0.8988, 0, 0.4384, 0, 1, 0, -0.4384, 0, -0.8988))
  soft(I[112], "Size", Vector3.new(6.5, 0.05, 6.5))
  soft(I[112], "Color", Color3.new(1, 1, 1))
  soft(I[112], "Material", Enum.Material.SmoothPlastic)
  soft(I[112], "Transparency", 1)
  pcall(function() I[112].DoubleSided = true end)
  I[112].Anchored = true; I[112].CanCollide = false; I[112].CanQuery = false; I[112].CanTouch = false; I[112].CastShadow = false
  I[112].Parent = folder
  I[113] = Instance.new("SurfaceAppearance"); I[113].Name = "Look"
  I[113]:SetAttribute("SimPath", "ScarCrack2.Look")
  soft(I[113], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[113], "Color", Color3.new(1, 0.62, 0.12))
  I[113].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[113], tex(assets, "sim:crack_glow__em"))
  soft(I[113], "EmissiveStrength", 4)
  soft(I[113], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[113].Parent = I[112]
  I[114] = meshPart(assets, "sim:plane"); I[114].Name = "ScarCrack3"
  I[114]:SetAttribute("SimPath", "ScarCrack3")
  soft(I[114], "CFrame", CFrame.new(0, 0.31, -13, -0.6293, 0, -0.7771, 0, 1, 0, 0.7771, 0, -0.6293))
  soft(I[114], "Size", Vector3.new(12.35, 0.05, 12.35))
  soft(I[114], "Color", Color3.new(1, 1, 1))
  soft(I[114], "Material", Enum.Material.SmoothPlastic)
  soft(I[114], "Transparency", 1)
  pcall(function() I[114].DoubleSided = true end)
  I[114].Anchored = true; I[114].CanCollide = false; I[114].CanQuery = false; I[114].CanTouch = false; I[114].CastShadow = false
  I[114].Parent = folder
  I[115] = Instance.new("SurfaceAppearance"); I[115].Name = "Look"
  I[115]:SetAttribute("SimPath", "ScarCrack3.Look")
  soft(I[115], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[115], "Color", Color3.new(1, 0.33, 0.03))
  I[115].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[115], tex(assets, "sim:glow_falloff__em"))
  soft(I[115], "EmissiveStrength", 1.6)
  soft(I[115], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[115].Parent = I[114]
  I[116] = meshPart(assets, "sim:crater_rim"); I[116].Name = "ScarRim"
  I[116]:SetAttribute("SimPath", "ScarRim")
  soft(I[116], "CFrame", CFrame.new(0.0591, 0, -13.0643, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907))
  soft(I[116], "Size", Vector3.new(10.7114, 0.05, 11.1278))
  soft(I[116], "Color", Color3.new(1, 1, 1))
  soft(I[116], "Material", Enum.Material.SmoothPlastic)
  soft(I[116], "Transparency", 1)
  pcall(function() I[116].DoubleSided = true end)
  I[116].Anchored = true; I[116].CanCollide = false; I[116].CanQuery = false; I[116].CanTouch = false; I[116].CastShadow = false
  I[116].Parent = folder
  I[117] = Instance.new("SurfaceAppearance"); I[117].Name = "Look"
  I[117]:SetAttribute("SimPath", "ScarRim.Look")
  soft(I[117], "Color", Color3.new(0.5, 0.44, 0.4))
  I[117].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[117], tex(assets, "sim:stone_cel__em"))
  soft(I[117], "EmissiveStrength", 0.3)
  soft(I[117], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[117].Parent = I[116]
  I[118] = meshPart(assets, "sim:rock_4"); I[118].Name = "ScarChip0"
  I[118]:SetAttribute("SimPath", "ScarChip0")
  soft(I[118], "CFrame", CFrame.new(-0.4762, 1.0376, -13.414, -0.8149, 0, 0.5797, 0.2353, 0.9139, 0.3307, -0.5298, 0.4059, -0.7447))
  soft(I[118], "Size", Vector3.new(1.6025, 1.3829, 1.3194))
  soft(I[118], "Color", Color3.new(1, 1, 1))
  soft(I[118], "Material", Enum.Material.SmoothPlastic)
  soft(I[118], "Transparency", 1)
  pcall(function() I[118].DoubleSided = true end)
  I[118].Anchored = true; I[118].CanCollide = false; I[118].CanQuery = false; I[118].CanTouch = false; I[118].CastShadow = false
  I[118].Parent = folder
  I[119] = Instance.new("SurfaceAppearance"); I[119].Name = "Look"
  I[119]:SetAttribute("SimPath", "ScarChip0.Look")
  soft(I[119], "Color", Color3.new(0.5397, 0.462, 0.4165))
  I[119].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[119], tex(assets, "sim:stone_cel__em"))
  soft(I[119], "EmissiveStrength", 0.25)
  soft(I[119], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[119].Parent = I[118]
  I[120] = Instance.new("ParticleEmitter"); I[120].Name = "Tail"
  I[120]:SetAttribute("SimPath", "ScarChip0.Tail")
  soft(I[120], "Brightness", 8)
  soft(I[120], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[120], "Enabled", true)
  soft(I[120], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[120], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[120], "FlipbookBlendFrames", false)
  soft(I[120], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[120], "LightEmission", 0.3)
  soft(I[120], "LightInfluence", 0)
  soft(I[120], "Rate", 0)
  soft(I[120], "Rotation", NumberRange.new(0, 360))
  soft(I[120], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4083, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[120], "Speed", NumberRange.new(0, 0))
  I[120].Texture = tex(assets, "sim:fire_cel_4x4")
  I[120].Rate = 0
  I[120].Parent = I[118]
  I[121] = meshPart(assets, "sim:rock_0"); I[121].Name = "ScarChip1"
  I[121]:SetAttribute("SimPath", "ScarChip1")
  soft(I[121], "CFrame", CFrame.new(0.3605, 0.9161, -13.2282, -0.1135, 0, -0.9935, 0.7112, -0.6983, -0.0813, -0.6938, -0.7158, 0.0793))
  soft(I[121], "Size", Vector3.new(3.2569, 2.5762, 3.0549))
  soft(I[121], "Color", Color3.new(1, 1, 1))
  soft(I[121], "Material", Enum.Material.SmoothPlastic)
  soft(I[121], "Transparency", 1)
  pcall(function() I[121].DoubleSided = true end)
  I[121].Anchored = true; I[121].CanCollide = false; I[121].CanQuery = false; I[121].CanTouch = false; I[121].CastShadow = false
  I[121].Parent = folder
  I[122] = Instance.new("SurfaceAppearance"); I[122].Name = "Look"
  I[122]:SetAttribute("SimPath", "ScarChip1.Look")
  soft(I[122], "Color", Color3.new(0.5318, 0.4708, 0.3487))
  I[122].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[122], tex(assets, "sim:stone_cel__em"))
  soft(I[122], "EmissiveStrength", 0.25)
  soft(I[122], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[122].Parent = I[121]
  I[123] = meshPart(assets, "sim:rock_1"); I[123].Name = "ScarChip2"
  I[123]:SetAttribute("SimPath", "ScarChip2")
  soft(I[123], "CFrame", CFrame.new(-0.2397, 1.3453, -12.9132, 0.5778, 0, -0.8162, 0.55, 0.7389, 0.3894, 0.603, -0.6739, 0.4269))
  soft(I[123], "Size", Vector3.new(3.0437, 1.4751, 1.8644))
  soft(I[123], "Color", Color3.new(1, 1, 1))
  soft(I[123], "Material", Enum.Material.SmoothPlastic)
  soft(I[123], "Transparency", 1)
  pcall(function() I[123].DoubleSided = true end)
  I[123].Anchored = true; I[123].CanCollide = false; I[123].CanQuery = false; I[123].CanTouch = false; I[123].CastShadow = false
  I[123].Parent = folder
  I[124] = Instance.new("SurfaceAppearance"); I[124].Name = "Look"
  I[124]:SetAttribute("SimPath", "ScarChip2.Look")
  soft(I[124], "Color", Color3.new(0.4885, 0.4195, 0.3999))
  I[124].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[124], tex(assets, "sim:stone_cel__em"))
  soft(I[124], "EmissiveStrength", 0.25)
  soft(I[124], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[124].Parent = I[123]
  I[125] = Instance.new("ParticleEmitter"); I[125].Name = "Tail"
  I[125]:SetAttribute("SimPath", "ScarChip2.Tail")
  soft(I[125], "Brightness", 8)
  soft(I[125], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[125], "Enabled", true)
  soft(I[125], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[125], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[125], "FlipbookBlendFrames", false)
  soft(I[125], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[125], "LightEmission", 0.3)
  soft(I[125], "LightInfluence", 0)
  soft(I[125], "Rate", 0)
  soft(I[125], "Rotation", NumberRange.new(0, 360))
  soft(I[125], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4083, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[125], "Speed", NumberRange.new(0, 0))
  I[125].Texture = tex(assets, "sim:fire_cel_4x4")
  I[125].Rate = 0
  I[125].Parent = I[123]
  I[126] = meshPart(assets, "sim:rock_2"); I[126].Name = "ScarChip3"
  I[126]:SetAttribute("SimPath", "ScarChip3")
  soft(I[126], "CFrame", CFrame.new(-0.0345, 1.0057, -12.4033, -0.8536, 0, 0.5209, 0.4908, 0.3353, 0.8042, -0.1747, 0.9421, -0.2863))
  soft(I[126], "Size", Vector3.new(1.9799, 2.5433, 2.7978))
  soft(I[126], "Color", Color3.new(1, 1, 1))
  soft(I[126], "Material", Enum.Material.SmoothPlastic)
  soft(I[126], "Transparency", 1)
  pcall(function() I[126].DoubleSided = true end)
  I[126].Anchored = true; I[126].CanCollide = false; I[126].CanQuery = false; I[126].CanTouch = false; I[126].CastShadow = false
  I[126].Parent = folder
  I[127] = Instance.new("SurfaceAppearance"); I[127].Name = "Look"
  I[127]:SetAttribute("SimPath", "ScarChip3.Look")
  soft(I[127], "Color", Color3.new(0.4503, 0.4436, 0.3676))
  I[127].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[127], tex(assets, "sim:stone_cel__em"))
  soft(I[127], "EmissiveStrength", 0.25)
  soft(I[127], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[127].Parent = I[126]
  I[128] = meshPart(assets, "sim:rock_3"); I[128].Name = "ScarChip4"
  I[128]:SetAttribute("SimPath", "ScarChip4")
  soft(I[128], "CFrame", CFrame.new(0.1385, 0.9425, -13.2027, -0.967, 0, 0.2547, 0.2287, 0.4397, 0.8685, -0.112, 0.8981, -0.4252))
  soft(I[128], "Size", Vector3.new(4.0725, 1.383, 3.7145))
  soft(I[128], "Color", Color3.new(1, 1, 1))
  soft(I[128], "Material", Enum.Material.SmoothPlastic)
  soft(I[128], "Transparency", 1)
  pcall(function() I[128].DoubleSided = true end)
  I[128].Anchored = true; I[128].CanCollide = false; I[128].CanQuery = false; I[128].CanTouch = false; I[128].CastShadow = false
  I[128].Parent = folder
  I[129] = Instance.new("SurfaceAppearance"); I[129].Name = "Look"
  I[129]:SetAttribute("SimPath", "ScarChip4.Look")
  soft(I[129], "Color", Color3.new(0.4304, 0.4507, 0.4296))
  I[129].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[129], tex(assets, "sim:stone_cel__em"))
  soft(I[129], "EmissiveStrength", 0.25)
  soft(I[129], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[129].Parent = I[128]
  I[130] = Instance.new("ParticleEmitter"); I[130].Name = "Tail"
  I[130]:SetAttribute("SimPath", "ScarChip4.Tail")
  soft(I[130], "Brightness", 8)
  soft(I[130], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[130], "Enabled", true)
  soft(I[130], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[130], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[130], "FlipbookBlendFrames", false)
  soft(I[130], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[130], "LightEmission", 0.3)
  soft(I[130], "LightInfluence", 0)
  soft(I[130], "Rate", 0)
  soft(I[130], "Rotation", NumberRange.new(0, 360))
  soft(I[130], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4083, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[130], "Speed", NumberRange.new(0, 0))
  I[130].Texture = tex(assets, "sim:fire_cel_4x4")
  I[130].Rate = 0
  I[130].Parent = I[128]
  I[131] = meshPart(assets, "sim:rock_4"); I[131].Name = "ScarChip5"
  I[131]:SetAttribute("SimPath", "ScarChip5")
  soft(I[131], "CFrame", CFrame.new(0.1446, 1.2908, -13.2479, -0.939, 0, 0.3438, 0.3208, 0.3598, 0.8761, -0.1237, 0.933, -0.3379))
  soft(I[131], "Size", Vector3.new(2.9857, 2.5767, 2.4582))
  soft(I[131], "Color", Color3.new(1, 1, 1))
  soft(I[131], "Material", Enum.Material.SmoothPlastic)
  soft(I[131], "Transparency", 1)
  pcall(function() I[131].DoubleSided = true end)
  I[131].Anchored = true; I[131].CanCollide = false; I[131].CanQuery = false; I[131].CanTouch = false; I[131].CastShadow = false
  I[131].Parent = folder
  I[132] = Instance.new("SurfaceAppearance"); I[132].Name = "Look"
  I[132]:SetAttribute("SimPath", "ScarChip5.Look")
  soft(I[132], "Color", Color3.new(0.4421, 0.416, 0.4362))
  I[132].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[132], tex(assets, "sim:stone_cel__em"))
  soft(I[132], "EmissiveStrength", 0.25)
  soft(I[132], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[132].Parent = I[131]
  I[133] = meshPart(assets, "sim:rock_0"); I[133].Name = "ScarChip6"
  I[133]:SetAttribute("SimPath", "ScarChip6")
  soft(I[133], "CFrame", CFrame.new(-0.0913, 0.9248, -13.5288, 0.4891, 0, 0.8723, 0.2969, 0.9403, -0.1664, -0.8202, 0.3403, 0.4599))
  soft(I[133], "Size", Vector3.new(3.6672, 2.9007, 3.4397))
  soft(I[133], "Color", Color3.new(1, 1, 1))
  soft(I[133], "Material", Enum.Material.SmoothPlastic)
  soft(I[133], "Transparency", 1)
  pcall(function() I[133].DoubleSided = true end)
  I[133].Anchored = true; I[133].CanCollide = false; I[133].CanQuery = false; I[133].CanTouch = false; I[133].CastShadow = false
  I[133].Parent = folder
  I[134] = Instance.new("SurfaceAppearance"); I[134].Name = "Look"
  I[134]:SetAttribute("SimPath", "ScarChip6.Look")
  soft(I[134], "Color", Color3.new(0.5096, 0.3905, 0.3441))
  I[134].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[134], tex(assets, "sim:stone_cel__em"))
  soft(I[134], "EmissiveStrength", 0.25)
  soft(I[134], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[134].Parent = I[133]
  I[135] = Instance.new("ParticleEmitter"); I[135].Name = "Tail"
  I[135]:SetAttribute("SimPath", "ScarChip6.Tail")
  soft(I[135], "Brightness", 8)
  soft(I[135], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[135], "Enabled", true)
  soft(I[135], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[135], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[135], "FlipbookBlendFrames", false)
  soft(I[135], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[135], "LightEmission", 0.3)
  soft(I[135], "LightInfluence", 0)
  soft(I[135], "Rate", 0)
  soft(I[135], "Rotation", NumberRange.new(0, 360))
  soft(I[135], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4083, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[135], "Speed", NumberRange.new(0, 0))
  I[135].Texture = tex(assets, "sim:fire_cel_4x4")
  I[135].Rate = 0
  I[135].Parent = I[133]
  I[136] = meshPart(assets, "sim:rock_1"); I[136].Name = "ScarChip7"
  I[136]:SetAttribute("SimPath", "ScarChip7")
  soft(I[136], "CFrame", CFrame.new(-0.3098, 1.0464, -13.5558, 0.0089, 0, 1, 0.475, -0.88, -0.0042, 0.8799, 0.475, -0.0078))
  soft(I[136], "Size", Vector3.new(2.8557, 1.384, 1.7492))
  soft(I[136], "Color", Color3.new(1, 1, 1))
  soft(I[136], "Material", Enum.Material.SmoothPlastic)
  soft(I[136], "Transparency", 1)
  pcall(function() I[136].DoubleSided = true end)
  I[136].Anchored = true; I[136].CanCollide = false; I[136].CanQuery = false; I[136].CanTouch = false; I[136].CastShadow = false
  I[136].Parent = folder
  I[137] = Instance.new("SurfaceAppearance"); I[137].Name = "Look"
  I[137]:SetAttribute("SimPath", "ScarChip7.Look")
  soft(I[137], "Color", Color3.new(0.5362, 0.4654, 0.3899))
  I[137].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[137], tex(assets, "sim:stone_cel__em"))
  soft(I[137], "EmissiveStrength", 0.25)
  soft(I[137], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[137].Parent = I[136]
  I[138] = meshPart(assets, "sim:rock_2"); I[138].Name = "ScarChip8"
  I[138]:SetAttribute("SimPath", "ScarChip8")
  soft(I[138], "CFrame", CFrame.new(0.0784, 1.3943, -13.1164, -0.5674, 0, -0.8234, 0.48, 0.8125, -0.3308, 0.6691, -0.5829, -0.461))
  soft(I[138], "Size", Vector3.new(2.6766, 3.4384, 3.7824))
  soft(I[138], "Color", Color3.new(1, 1, 1))
  soft(I[138], "Material", Enum.Material.SmoothPlastic)
  soft(I[138], "Transparency", 1)
  pcall(function() I[138].DoubleSided = true end)
  I[138].Anchored = true; I[138].CanCollide = false; I[138].CanQuery = false; I[138].CanTouch = false; I[138].CastShadow = false
  I[138].Parent = folder
  I[139] = Instance.new("SurfaceAppearance"); I[139].Name = "Look"
  I[139]:SetAttribute("SimPath", "ScarChip8.Look")
  soft(I[139], "Color", Color3.new(0.5239, 0.4559, 0.3894))
  I[139].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[139], tex(assets, "sim:stone_cel__em"))
  soft(I[139], "EmissiveStrength", 0.25)
  soft(I[139], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[139].Parent = I[138]
  I[140] = Instance.new("ParticleEmitter"); I[140].Name = "Tail"
  I[140]:SetAttribute("SimPath", "ScarChip8.Tail")
  soft(I[140], "Brightness", 8)
  soft(I[140], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[140], "Enabled", true)
  soft(I[140], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[140], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[140], "FlipbookBlendFrames", false)
  soft(I[140], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[140], "LightEmission", 0.3)
  soft(I[140], "LightInfluence", 0)
  soft(I[140], "Rate", 0)
  soft(I[140], "Rotation", NumberRange.new(0, 360))
  soft(I[140], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4083, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[140], "Speed", NumberRange.new(0, 0))
  I[140].Texture = tex(assets, "sim:fire_cel_4x4")
  I[140].Rate = 0
  I[140].Parent = I[138]
  I[141] = meshPart(assets, "sim:rock_3"); I[141].Name = "ScarChip9"
  I[141]:SetAttribute("SimPath", "ScarChip9")
  soft(I[141], "CFrame", CFrame.new(0.3778, 1.1168, -12.8143, -0.1147, 0, 0.9934, -0.9141, -0.3916, -0.1056, 0.389, -0.9201, 0.0449))
  soft(I[141], "Size", Vector3.new(3.702, 1.2572, 3.3766))
  soft(I[141], "Color", Color3.new(1, 1, 1))
  soft(I[141], "Material", Enum.Material.SmoothPlastic)
  soft(I[141], "Transparency", 1)
  pcall(function() I[141].DoubleSided = true end)
  I[141].Anchored = true; I[141].CanCollide = false; I[141].CanQuery = false; I[141].CanTouch = false; I[141].CastShadow = false
  I[141].Parent = folder
  I[142] = Instance.new("SurfaceAppearance"); I[142].Name = "Look"
  I[142]:SetAttribute("SimPath", "ScarChip9.Look")
  soft(I[142], "Color", Color3.new(0.5403, 0.4792, 0.3474))
  I[142].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[142], tex(assets, "sim:stone_cel__em"))
  soft(I[142], "EmissiveStrength", 0.25)
  soft(I[142], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[142].Parent = I[141]
  I[143] = meshPart(assets, "sim:rock_4"); I[143].Name = "ScarChip10"
  I[143]:SetAttribute("SimPath", "ScarChip10")
  soft(I[143], "CFrame", CFrame.new(-0.3993, 1.1811, -12.917, 0.898, 0, -0.44, 0.4399, -0.022, 0.8978, -0.0097, -0.9998, -0.0198))
  soft(I[143], "Size", Vector3.new(1.2591, 1.0866, 1.0367))
  soft(I[143], "Color", Color3.new(1, 1, 1))
  soft(I[143], "Material", Enum.Material.SmoothPlastic)
  soft(I[143], "Transparency", 1)
  pcall(function() I[143].DoubleSided = true end)
  I[143].Anchored = true; I[143].CanCollide = false; I[143].CanQuery = false; I[143].CanTouch = false; I[143].CastShadow = false
  I[143].Parent = folder
  I[144] = Instance.new("SurfaceAppearance"); I[144].Name = "Look"
  I[144]:SetAttribute("SimPath", "ScarChip10.Look")
  soft(I[144], "Color", Color3.new(0.4523, 0.3744, 0.4322))
  I[144].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[144], tex(assets, "sim:stone_cel__em"))
  soft(I[144], "EmissiveStrength", 0.25)
  soft(I[144], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[144].Parent = I[143]
  I[145] = Instance.new("ParticleEmitter"); I[145].Name = "Tail"
  I[145]:SetAttribute("SimPath", "ScarChip10.Tail")
  soft(I[145], "Brightness", 8)
  soft(I[145], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[145], "Enabled", true)
  soft(I[145], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[145], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[145], "FlipbookBlendFrames", false)
  soft(I[145], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[145], "LightEmission", 0.3)
  soft(I[145], "LightInfluence", 0)
  soft(I[145], "Rate", 0)
  soft(I[145], "Rotation", NumberRange.new(0, 360))
  soft(I[145], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4083, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[145], "Speed", NumberRange.new(0, 0))
  I[145].Texture = tex(assets, "sim:fire_cel_4x4")
  I[145].Rate = 0
  I[145].Parent = I[143]
  I[146] = meshPart(assets, "sim:rock_0"); I[146].Name = "ScarChip11"
  I[146]:SetAttribute("SimPath", "ScarChip11")
  soft(I[146], "CFrame", CFrame.new(0.2058, 0.9984, -12.5299, -0.984, 0, 0.1781, -0.1761, 0.1476, -0.9732, -0.0263, -0.9891, -0.1452))
  soft(I[146], "Size", Vector3.new(1.8394, 1.4549, 1.7253))
  soft(I[146], "Color", Color3.new(1, 1, 1))
  soft(I[146], "Material", Enum.Material.SmoothPlastic)
  soft(I[146], "Transparency", 1)
  pcall(function() I[146].DoubleSided = true end)
  I[146].Anchored = true; I[146].CanCollide = false; I[146].CanQuery = false; I[146].CanTouch = false; I[146].CastShadow = false
  I[146].Parent = folder
  I[147] = Instance.new("SurfaceAppearance"); I[147].Name = "Look"
  I[147]:SetAttribute("SimPath", "ScarChip11.Look")
  soft(I[147], "Color", Color3.new(0.4908, 0.3769, 0.3434))
  I[147].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[147], tex(assets, "sim:stone_cel__em"))
  soft(I[147], "EmissiveStrength", 0.25)
  soft(I[147], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[147].Parent = I[146]
  I[148] = meshPart(assets, "sim:rock_1"); I[148].Name = "ScarChip12"
  I[148]:SetAttribute("SimPath", "ScarChip12")
  soft(I[148], "CFrame", CFrame.new(0.4052, 1.2965, -13.4978, -0.7339, 0, 0.6792, -0.1828, -0.9631, -0.1976, 0.6542, -0.2692, 0.7068))
  soft(I[148], "Size", Vector3.new(1.5983, 0.7746, 0.979))
  soft(I[148], "Color", Color3.new(1, 1, 1))
  soft(I[148], "Material", Enum.Material.SmoothPlastic)
  soft(I[148], "Transparency", 1)
  pcall(function() I[148].DoubleSided = true end)
  I[148].Anchored = true; I[148].CanCollide = false; I[148].CanQuery = false; I[148].CanTouch = false; I[148].CastShadow = false
  I[148].Parent = folder
  I[149] = Instance.new("SurfaceAppearance"); I[149].Name = "Look"
  I[149]:SetAttribute("SimPath", "ScarChip12.Look")
  soft(I[149], "Color", Color3.new(0.5234, 0.4082, 0.3634))
  I[149].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[149], tex(assets, "sim:stone_cel__em"))
  soft(I[149], "EmissiveStrength", 0.25)
  soft(I[149], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[149].Parent = I[148]
  I[150] = Instance.new("ParticleEmitter"); I[150].Name = "Tail"
  I[150]:SetAttribute("SimPath", "ScarChip12.Tail")
  soft(I[150], "Brightness", 8)
  soft(I[150], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[150], "Enabled", true)
  soft(I[150], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[150], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[150], "FlipbookBlendFrames", false)
  soft(I[150], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[150], "LightEmission", 0.3)
  soft(I[150], "LightInfluence", 0)
  soft(I[150], "Rate", 0)
  soft(I[150], "Rotation", NumberRange.new(0, 360))
  soft(I[150], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4083, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[150], "Speed", NumberRange.new(0, 0))
  I[150].Texture = tex(assets, "sim:fire_cel_4x4")
  I[150].Rate = 0
  I[150].Parent = I[148]
  I[151] = meshPart(assets, "sim:rock_2"); I[151].Name = "ScarChip13"
  I[151]:SetAttribute("SimPath", "ScarChip13")
  soft(I[151], "CFrame", CFrame.new(0.3319, 0.8402, -12.5424, -0.3228, 0, 0.9465, 0.8922, 0.3337, 0.3043, -0.3158, 0.9427, -0.1077))
  soft(I[151], "Size", Vector3.new(2.5523, 3.2787, 3.6067))
  soft(I[151], "Color", Color3.new(1, 1, 1))
  soft(I[151], "Material", Enum.Material.SmoothPlastic)
  soft(I[151], "Transparency", 1)
  pcall(function() I[151].DoubleSided = true end)
  I[151].Anchored = true; I[151].CanCollide = false; I[151].CanQuery = false; I[151].CanTouch = false; I[151].CastShadow = false
  I[151].Parent = folder
  I[152] = Instance.new("SurfaceAppearance"); I[152].Name = "Look"
  I[152]:SetAttribute("SimPath", "ScarChip13.Look")
  soft(I[152], "Color", Color3.new(0.5296, 0.4205, 0.4198))
  I[152].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[152], tex(assets, "sim:stone_cel__em"))
  soft(I[152], "EmissiveStrength", 0.25)
  soft(I[152], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[152].Parent = I[151]
  I[153] = meshPart(assets, "sim:rock_3"); I[153].Name = "ScarChip14"
  I[153]:SetAttribute("SimPath", "ScarChip14")
  soft(I[153], "CFrame", CFrame.new(-0.5933, 0.9871, -12.9461, -0.2145, 0, -0.9767, -0.0827, -0.9964, 0.0182, -0.9732, 0.0847, 0.2138))
  soft(I[153], "Size", Vector3.new(3.9075, 1.3269, 3.564))
  soft(I[153], "Color", Color3.new(1, 1, 1))
  soft(I[153], "Material", Enum.Material.SmoothPlastic)
  soft(I[153], "Transparency", 1)
  pcall(function() I[153].DoubleSided = true end)
  I[153].Anchored = true; I[153].CanCollide = false; I[153].CanQuery = false; I[153].CanTouch = false; I[153].CastShadow = false
  I[153].Parent = folder
  I[154] = Instance.new("SurfaceAppearance"); I[154].Name = "Look"
  I[154]:SetAttribute("SimPath", "ScarChip14.Look")
  soft(I[154], "Color", Color3.new(0.4855, 0.3823, 0.3645))
  I[154].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[154], tex(assets, "sim:stone_cel__em"))
  soft(I[154], "EmissiveStrength", 0.25)
  soft(I[154], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[154].Parent = I[153]
  I[155] = Instance.new("ParticleEmitter"); I[155].Name = "Tail"
  I[155]:SetAttribute("SimPath", "ScarChip14.Tail")
  soft(I[155], "Brightness", 8)
  soft(I[155], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[155], "Enabled", true)
  soft(I[155], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[155], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[155], "FlipbookBlendFrames", false)
  soft(I[155], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[155], "LightEmission", 0.3)
  soft(I[155], "LightInfluence", 0)
  soft(I[155], "Rate", 0)
  soft(I[155], "Rotation", NumberRange.new(0, 360))
  soft(I[155], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4083, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[155], "Speed", NumberRange.new(0, 0))
  I[155].Texture = tex(assets, "sim:fire_cel_4x4")
  I[155].Rate = 0
  I[155].Parent = I[153]
  I[156] = meshPart(assets, "sim:rock_4"); I[156].Name = "ScarChip15"
  I[156]:SetAttribute("SimPath", "ScarChip15")
  soft(I[156], "CFrame", CFrame.new(-0.0396, 1.3468, -13.2332, 0.2295, 0, -0.9733, 0.7198, 0.6731, 0.1697, 0.6552, -0.7395, 0.1545))
  soft(I[156], "Size", Vector3.new(2.926, 2.5251, 2.409))
  soft(I[156], "Color", Color3.new(1, 1, 1))
  soft(I[156], "Material", Enum.Material.SmoothPlastic)
  soft(I[156], "Transparency", 1)
  pcall(function() I[156].DoubleSided = true end)
  I[156].Anchored = true; I[156].CanCollide = false; I[156].CanQuery = false; I[156].CanTouch = false; I[156].CastShadow = false
  I[156].Parent = folder
  I[157] = Instance.new("SurfaceAppearance"); I[157].Name = "Look"
  I[157]:SetAttribute("SimPath", "ScarChip15.Look")
  soft(I[157], "Color", Color3.new(0.5016, 0.4226, 0.3541))
  I[157].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[157], tex(assets, "sim:stone_cel__em"))
  soft(I[157], "EmissiveStrength", 0.25)
  soft(I[157], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[157].Parent = I[156]
  I[158] = meshPart(assets, "sim:rock_0"); I[158].Name = "ScarChip16"
  I[158]:SetAttribute("SimPath", "ScarChip16")
  soft(I[158], "CFrame", CFrame.new(-0.1536, 1.1456, -13.1795, 0.8325, 0, 0.5541, -0.3814, -0.7254, 0.573, 0.4019, -0.6883, -0.6039))
  soft(I[158], "Size", Vector3.new(3.4801, 2.7528, 3.2642))
  soft(I[158], "Color", Color3.new(1, 1, 1))
  soft(I[158], "Material", Enum.Material.SmoothPlastic)
  soft(I[158], "Transparency", 1)
  pcall(function() I[158].DoubleSided = true end)
  I[158].Anchored = true; I[158].CanCollide = false; I[158].CanQuery = false; I[158].CanTouch = false; I[158].CastShadow = false
  I[158].Parent = folder
  I[159] = Instance.new("SurfaceAppearance"); I[159].Name = "Look"
  I[159]:SetAttribute("SimPath", "ScarChip16.Look")
  soft(I[159], "Color", Color3.new(0.4753, 0.477, 0.358))
  I[159].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[159], tex(assets, "sim:stone_cel__em"))
  soft(I[159], "EmissiveStrength", 0.25)
  soft(I[159], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[159].Parent = I[158]
  I[160] = Instance.new("ParticleEmitter"); I[160].Name = "Tail"
  I[160]:SetAttribute("SimPath", "ScarChip16.Tail")
  soft(I[160], "Brightness", 8)
  soft(I[160], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[160], "Enabled", true)
  soft(I[160], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[160], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[160], "FlipbookBlendFrames", false)
  soft(I[160], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[160], "LightEmission", 0.3)
  soft(I[160], "LightInfluence", 0)
  soft(I[160], "Rate", 0)
  soft(I[160], "Rotation", NumberRange.new(0, 360))
  soft(I[160], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4083, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[160], "Speed", NumberRange.new(0, 0))
  I[160].Texture = tex(assets, "sim:fire_cel_4x4")
  I[160].Rate = 0
  I[160].Parent = I[158]
  I[161] = meshPart(assets, "sim:rock_1"); I[161].Name = "ScarChip17"
  I[161]:SetAttribute("SimPath", "ScarChip17")
  soft(I[161], "CFrame", CFrame.new(0.544, 0.8951, -12.899, -0.8942, 0, -0.4476, -0.0134, -0.9996, 0.0267, -0.4474, 0.0299, 0.8938))
  soft(I[161], "Size", Vector3.new(3.7424, 1.8137, 2.2924))
  soft(I[161], "Color", Color3.new(1, 1, 1))
  soft(I[161], "Material", Enum.Material.SmoothPlastic)
  soft(I[161], "Transparency", 1)
  pcall(function() I[161].DoubleSided = true end)
  I[161].Anchored = true; I[161].CanCollide = false; I[161].CanQuery = false; I[161].CanTouch = false; I[161].CastShadow = false
  I[161].Parent = folder
  I[162] = Instance.new("SurfaceAppearance"); I[162].Name = "Look"
  I[162]:SetAttribute("SimPath", "ScarChip17.Look")
  soft(I[162], "Color", Color3.new(0.5422, 0.4576, 0.4368))
  I[162].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[162], tex(assets, "sim:stone_cel__em"))
  soft(I[162], "EmissiveStrength", 0.25)
  soft(I[162], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[162].Parent = I[161]
  I[163] = meshPart(assets, "sim:rock_2"); I[163].Name = "ScarChip18"
  I[163]:SetAttribute("SimPath", "ScarChip18")
  soft(I[163], "CFrame", CFrame.new(0.1188, 1.3381, -12.7557, 0.123, 0, 0.9924, 0.9235, -0.3662, -0.1145, 0.3635, 0.9305, -0.0451))
  soft(I[163], "Size", Vector3.new(1.7523, 2.251, 2.4762))
  soft(I[163], "Color", Color3.new(1, 1, 1))
  soft(I[163], "Material", Enum.Material.SmoothPlastic)
  soft(I[163], "Transparency", 1)
  pcall(function() I[163].DoubleSided = true end)
  I[163].Anchored = true; I[163].CanCollide = false; I[163].CanQuery = false; I[163].CanTouch = false; I[163].CastShadow = false
  I[163].Parent = folder
  I[164] = Instance.new("SurfaceAppearance"); I[164].Name = "Look"
  I[164]:SetAttribute("SimPath", "ScarChip18.Look")
  soft(I[164], "Color", Color3.new(0.4658, 0.4429, 0.4396))
  I[164].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[164], tex(assets, "sim:stone_cel__em"))
  soft(I[164], "EmissiveStrength", 0.25)
  soft(I[164], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[164].Parent = I[163]
  I[165] = Instance.new("ParticleEmitter"); I[165].Name = "Tail"
  I[165]:SetAttribute("SimPath", "ScarChip18.Tail")
  soft(I[165], "Brightness", 8)
  soft(I[165], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[165], "Enabled", true)
  soft(I[165], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[165], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[165], "FlipbookBlendFrames", false)
  soft(I[165], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[165], "LightEmission", 0.3)
  soft(I[165], "LightInfluence", 0)
  soft(I[165], "Rate", 0)
  soft(I[165], "Rotation", NumberRange.new(0, 360))
  soft(I[165], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4083, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[165], "Speed", NumberRange.new(0, 0))
  I[165].Texture = tex(assets, "sim:fire_cel_4x4")
  I[165].Rate = 0
  I[165].Parent = I[163]
  I[166] = meshPart(assets, "sim:rock_3"); I[166].Name = "ScarChip19"
  I[166]:SetAttribute("SimPath", "ScarChip19")
  soft(I[166], "CFrame", CFrame.new(0.2319, 1.1689, -13.1628, -0.7149, 0, -0.6992, 0.2116, 0.9531, -0.2164, 0.6664, -0.3026, -0.6814))
  soft(I[166], "Size", Vector3.new(3.3931, 1.1523, 3.0948))
  soft(I[166], "Color", Color3.new(1, 1, 1))
  soft(I[166], "Material", Enum.Material.SmoothPlastic)
  soft(I[166], "Transparency", 1)
  pcall(function() I[166].DoubleSided = true end)
  I[166].Anchored = true; I[166].CanCollide = false; I[166].CanQuery = false; I[166].CanTouch = false; I[166].CastShadow = false
  I[166].Parent = folder
  I[167] = Instance.new("SurfaceAppearance"); I[167].Name = "Look"
  I[167]:SetAttribute("SimPath", "ScarChip19.Look")
  soft(I[167], "Color", Color3.new(0.4445, 0.3814, 0.4374))
  I[167].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[167], tex(assets, "sim:stone_cel__em"))
  soft(I[167], "EmissiveStrength", 0.25)
  soft(I[167], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[167].Parent = I[166]
  I[168] = meshPart(assets, "sim:rock_4"); I[168].Name = "ScarChip20"
  I[168]:SetAttribute("SimPath", "ScarChip20")
  soft(I[168], "CFrame", CFrame.new(0.3335, 0.8892, -13.314, 0.947, 0, -0.3214, -0.3061, -0.3043, -0.902, -0.0978, 0.9526, -0.2882))
  soft(I[168], "Size", Vector3.new(2.8864, 2.491, 2.3765))
  soft(I[168], "Color", Color3.new(1, 1, 1))
  soft(I[168], "Material", Enum.Material.SmoothPlastic)
  soft(I[168], "Transparency", 1)
  pcall(function() I[168].DoubleSided = true end)
  I[168].Anchored = true; I[168].CanCollide = false; I[168].CanQuery = false; I[168].CanTouch = false; I[168].CastShadow = false
  I[168].Parent = folder
  I[169] = Instance.new("SurfaceAppearance"); I[169].Name = "Look"
  I[169]:SetAttribute("SimPath", "ScarChip20.Look")
  soft(I[169], "Color", Color3.new(0.4454, 0.4609, 0.4081))
  I[169].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[169], tex(assets, "sim:stone_cel__em"))
  soft(I[169], "EmissiveStrength", 0.25)
  soft(I[169], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[169].Parent = I[168]
  I[170] = Instance.new("ParticleEmitter"); I[170].Name = "Tail"
  I[170]:SetAttribute("SimPath", "ScarChip20.Tail")
  soft(I[170], "Brightness", 8)
  soft(I[170], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[170], "Enabled", true)
  soft(I[170], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[170], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[170], "FlipbookBlendFrames", false)
  soft(I[170], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[170], "LightEmission", 0.3)
  soft(I[170], "LightInfluence", 0)
  soft(I[170], "Rate", 0)
  soft(I[170], "Rotation", NumberRange.new(0, 360))
  soft(I[170], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4083, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[170], "Speed", NumberRange.new(0, 0))
  I[170].Texture = tex(assets, "sim:fire_cel_4x4")
  I[170].Rate = 0
  I[170].Parent = I[168]
  I[171] = meshPart(assets, "sim:rock_0"); I[171].Name = "ScarChip21"
  I[171]:SetAttribute("SimPath", "ScarChip21")
  soft(I[171], "CFrame", CFrame.new(-0.5265, 1.3955, -13.2531, -0.2971, 0, -0.9548, 0.6076, 0.7714, -0.1891, 0.7366, -0.6363, -0.2292))
  soft(I[171], "Size", Vector3.new(1.6521, 1.3068, 1.5497))
  soft(I[171], "Color", Color3.new(1, 1, 1))
  soft(I[171], "Material", Enum.Material.SmoothPlastic)
  soft(I[171], "Transparency", 1)
  pcall(function() I[171].DoubleSided = true end)
  I[171].Anchored = true; I[171].CanCollide = false; I[171].CanQuery = false; I[171].CanTouch = false; I[171].CastShadow = false
  I[171].Parent = folder
  I[172] = Instance.new("SurfaceAppearance"); I[172].Name = "Look"
  I[172]:SetAttribute("SimPath", "ScarChip21.Look")
  soft(I[172], "Color", Color3.new(0.5164, 0.4461, 0.4353))
  I[172].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[172], tex(assets, "sim:stone_cel__em"))
  soft(I[172], "EmissiveStrength", 0.25)
  soft(I[172], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[172].Parent = I[171]
  I[173] = meshPart(assets, "sim:rock_1"); I[173].Name = "ScarChip22"
  I[173]:SetAttribute("SimPath", "ScarChip22")
  soft(I[173], "CFrame", CFrame.new(-0.019, 0.8407, -13.3984, -0.0381, 0, 0.9993, -0.7076, 0.7061, -0.027, -0.7056, -0.7081, -0.0269))
  soft(I[173], "Size", Vector3.new(3.8422, 1.8621, 2.3536))
  soft(I[173], "Color", Color3.new(1, 1, 1))
  soft(I[173], "Material", Enum.Material.SmoothPlastic)
  soft(I[173], "Transparency", 1)
  pcall(function() I[173].DoubleSided = true end)
  I[173].Anchored = true; I[173].CanCollide = false; I[173].CanQuery = false; I[173].CanTouch = false; I[173].CastShadow = false
  I[173].Parent = folder
  I[174] = Instance.new("SurfaceAppearance"); I[174].Name = "Look"
  I[174]:SetAttribute("SimPath", "ScarChip22.Look")
  soft(I[174], "Color", Color3.new(0.4739, 0.449, 0.4262))
  I[174].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[174], tex(assets, "sim:stone_cel__em"))
  soft(I[174], "EmissiveStrength", 0.25)
  soft(I[174], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[174].Parent = I[173]
  I[175] = Instance.new("ParticleEmitter"); I[175].Name = "Tail"
  I[175]:SetAttribute("SimPath", "ScarChip22.Tail")
  soft(I[175], "Brightness", 8)
  soft(I[175], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[175], "Enabled", true)
  soft(I[175], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[175], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[175], "FlipbookBlendFrames", false)
  soft(I[175], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[175], "LightEmission", 0.3)
  soft(I[175], "LightInfluence", 0)
  soft(I[175], "Rate", 0)
  soft(I[175], "Rotation", NumberRange.new(0, 360))
  soft(I[175], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4083, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[175], "Speed", NumberRange.new(0, 0))
  I[175].Texture = tex(assets, "sim:fire_cel_4x4")
  I[175].Rate = 0
  I[175].Parent = I[173]
  I[176] = meshPart(assets, "sim:rock_2"); I[176].Name = "ScarChip23"
  I[176]:SetAttribute("SimPath", "ScarChip23")
  soft(I[176], "CFrame", CFrame.new(0.4183, 1.294, -13.3216, -0.9893, 0, 0.1459, -0.0481, -0.944, -0.3265, 0.1377, -0.33, 0.9339))
  soft(I[176], "Size", Vector3.new(1.3105, 1.6835, 1.852))
  soft(I[176], "Color", Color3.new(1, 1, 1))
  soft(I[176], "Material", Enum.Material.SmoothPlastic)
  soft(I[176], "Transparency", 1)
  pcall(function() I[176].DoubleSided = true end)
  I[176].Anchored = true; I[176].CanCollide = false; I[176].CanQuery = false; I[176].CanTouch = false; I[176].CastShadow = false
  I[176].Parent = folder
  I[177] = Instance.new("SurfaceAppearance"); I[177].Name = "Look"
  I[177]:SetAttribute("SimPath", "ScarChip23.Look")
  soft(I[177], "Color", Color3.new(0.5148, 0.3944, 0.4225))
  I[177].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[177], tex(assets, "sim:stone_cel__em"))
  soft(I[177], "EmissiveStrength", 0.25)
  soft(I[177], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[177].Parent = I[176]
  I[178] = meshPart(assets, "sim:rock_3"); I[178].Name = "ScarChip24"
  I[178]:SetAttribute("SimPath", "ScarChip24")
  soft(I[178], "CFrame", CFrame.new(0.1431, 1.347, -13.2338, 0.7984, 0, -0.6021, 0.48, -0.6037, 0.6365, -0.3635, -0.7972, -0.482))
  soft(I[178], "Size", Vector3.new(2.0853, 0.7082, 1.902))
  soft(I[178], "Color", Color3.new(1, 1, 1))
  soft(I[178], "Material", Enum.Material.SmoothPlastic)
  soft(I[178], "Transparency", 1)
  pcall(function() I[178].DoubleSided = true end)
  I[178].Anchored = true; I[178].CanCollide = false; I[178].CanQuery = false; I[178].CanTouch = false; I[178].CastShadow = false
  I[178].Parent = folder
  I[179] = Instance.new("SurfaceAppearance"); I[179].Name = "Look"
  I[179]:SetAttribute("SimPath", "ScarChip24.Look")
  soft(I[179], "Color", Color3.new(0.5, 0.3781, 0.4032))
  I[179].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[179], tex(assets, "sim:stone_cel__em"))
  soft(I[179], "EmissiveStrength", 0.25)
  soft(I[179], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[179].Parent = I[178]
  I[180] = Instance.new("ParticleEmitter"); I[180].Name = "Tail"
  I[180]:SetAttribute("SimPath", "ScarChip24.Tail")
  soft(I[180], "Brightness", 8)
  soft(I[180], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[180], "Enabled", true)
  soft(I[180], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[180], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[180], "FlipbookBlendFrames", false)
  soft(I[180], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[180], "LightEmission", 0.3)
  soft(I[180], "LightInfluence", 0)
  soft(I[180], "Rate", 0)
  soft(I[180], "Rotation", NumberRange.new(0, 360))
  soft(I[180], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4083, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[180], "Speed", NumberRange.new(0, 0))
  I[180].Texture = tex(assets, "sim:fire_cel_4x4")
  I[180].Rate = 0
  I[180].Parent = I[178]
  I[181] = meshPart(assets, "sim:rock_4"); I[181].Name = "ScarChip25"
  I[181]:SetAttribute("SimPath", "ScarChip25")
  soft(I[181], "CFrame", CFrame.new(0.4718, 1.33, -12.81, -0.7914, 0, -0.6113, 0.5799, -0.3166, -0.7507, -0.1935, -0.9486, 0.2505))
  soft(I[181], "Size", Vector3.new(2.8846, 2.4894, 2.3749))
  soft(I[181], "Color", Color3.new(1, 1, 1))
  soft(I[181], "Material", Enum.Material.SmoothPlastic)
  soft(I[181], "Transparency", 1)
  pcall(function() I[181].DoubleSided = true end)
  I[181].Anchored = true; I[181].CanCollide = false; I[181].CanQuery = false; I[181].CanTouch = false; I[181].CastShadow = false
  I[181].Parent = folder
  I[182] = Instance.new("SurfaceAppearance"); I[182].Name = "Look"
  I[182]:SetAttribute("SimPath", "ScarChip25.Look")
  soft(I[182], "Color", Color3.new(0.4909, 0.4826, 0.3753))
  I[182].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[182], tex(assets, "sim:stone_cel__em"))
  soft(I[182], "EmissiveStrength", 0.25)
  soft(I[182], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[182].Parent = I[181]
  I[183] = Instance.new("Part"); I[183].Name = "ScarFlame0"
  I[183]:SetAttribute("SimPath", "ScarFlame0")
  soft(I[183], "CFrame", CFrame.new(0, 3.575, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[183], "Size", Vector3.new(15.6, 0.3, 15.6))
  soft(I[183], "Transparency", 1)
  I[183].Anchored = true; I[183].CanCollide = false; I[183].CanQuery = false; I[183].CanTouch = false; I[183].CastShadow = false
  I[183].Parent = folder
  I[184] = Instance.new("ParticleEmitter"); I[184].Name = "Fire"
  I[184]:SetAttribute("SimPath", "ScarFlame0.Fire")
  soft(I[184], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[184], "Brightness", 5)
  soft(I[184], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[184], "Enabled", true)
  soft(I[184], "Lifetime", NumberRange.new(0.33, 0.72))
  soft(I[184], "LightEmission", 0.3)
  soft(I[184], "LightInfluence", 0)
  soft(I[184], "Orientation", Enum.ParticleOrientation.FacingCameraWorldUp)
  soft(I[184], "Rate", 0)
  soft(I[184], "Rotation", NumberRange.new(-14, 14))
  soft(I[184], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[184], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[184], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.975, 0), NumberSequenceKeypoint.new(0.3, 3.25, 0.8125), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[184], "Speed", NumberRange.new(0.1476, 0.7378))
  soft(I[184], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.7, 0)}))
  I[184].Texture = tex(assets, "sim:flame_tongue")
  soft(I[184], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.6, 0.25, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[184], "ZOffset", 1)
  I[184].Rate = 0
  I[184].Parent = I[183]
  I[185] = Instance.new("Part"); I[185].Name = "ScarFlame1"
  I[185]:SetAttribute("SimPath", "ScarFlame1")
  soft(I[185], "CFrame", CFrame.new(0, 2.145, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[185], "Size", Vector3.new(10.4, 0.3, 10.4))
  soft(I[185], "Transparency", 1)
  I[185].Anchored = true; I[185].CanCollide = false; I[185].CanQuery = false; I[185].CanTouch = false; I[185].CastShadow = false
  I[185].Parent = folder
  I[186] = Instance.new("ParticleEmitter"); I[186].Name = "Fire"
  I[186]:SetAttribute("SimPath", "ScarFlame1.Fire")
  soft(I[186], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[186], "Brightness", 5)
  soft(I[186], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[186], "Enabled", true)
  soft(I[186], "Lifetime", NumberRange.new(0.33, 0.72))
  soft(I[186], "LightEmission", 0.3)
  soft(I[186], "LightInfluence", 0)
  soft(I[186], "Orientation", Enum.ParticleOrientation.FacingCameraWorldUp)
  soft(I[186], "Rate", 0)
  soft(I[186], "Rotation", NumberRange.new(-14, 14))
  soft(I[186], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[186], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[186], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.585, 0), NumberSequenceKeypoint.new(0.3, 1.95, 0.4875), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[186], "Speed", NumberRange.new(0.1476, 0.7378))
  soft(I[186], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.7, 0)}))
  I[186].Texture = tex(assets, "sim:flame_tongue")
  soft(I[186], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.6, 0.25, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[186], "ZOffset", 1)
  I[186].Rate = 0
  I[186].Parent = I[185]
  I[187] = Instance.new("Part"); I[187].Name = "ScarEmbers"
  I[187]:SetAttribute("SimPath", "ScarEmbers")
  soft(I[187], "CFrame", CFrame.new(0, 0.5, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[187], "Size", Vector3.new(20.8, 0.4, 20.8))
  soft(I[187], "Transparency", 1)
  I[187].Anchored = true; I[187].CanCollide = false; I[187].CanQuery = false; I[187].CanTouch = false; I[187].CastShadow = false
  I[187].Parent = folder
  I[188] = Instance.new("ParticleEmitter"); I[188].Name = "Up"
  I[188]:SetAttribute("SimPath", "ScarEmbers.Up")
  soft(I[188], "Acceleration", Vector3.new(0, 2.091, 0))
  soft(I[188], "Brightness", 8)
  soft(I[188], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[188], "Drag", 0.738)
  soft(I[188], "Enabled", true)
  soft(I[188], "Lifetime", NumberRange.new(0.9, 1.95))
  soft(I[188], "LightEmission", 1)
  soft(I[188], "LightInfluence", 0)
  soft(I[188], "Rate", 0)
  soft(I[188], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[188], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.225, 0.09), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[188], "Speed", NumberRange.new(2.2134, 6.6401))
  I[188].Texture = tex(assets, "sim:glow_soft")
  I[188].Rate = 0
  I[188].Parent = I[187]
  I[189] = Instance.new("Part"); I[189].Name = "Pillar0"
  I[189]:SetAttribute("SimPath", "Pillar0")
  soft(I[189], "CFrame", CFrame.new(0, 0.2, -13, 0, -1, 0, 1, 0, 0, 0, 0, 1))
  soft(I[189], "Size", Vector3.new(1, 1, 1))
  soft(I[189], "Transparency", 1)
  I[189].Anchored = true; I[189].CanCollide = false; I[189].CanQuery = false; I[189].CanTouch = false; I[189].CastShadow = false
  I[189].Parent = folder
  I[190] = Instance.new("Attachment"); I[190].Name = "A"
  I[190]:SetAttribute("SimPath", "Pillar0.A")
  soft(I[190], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[190].Parent = I[189]
  I[191] = Instance.new("Part"); I[191].Name = "Pillar1"
  I[191]:SetAttribute("SimPath", "Pillar1")
  soft(I[191], "CFrame", CFrame.new(0, 46.2, -13, 0, -1, 0, 1, 0, 0, 0, 0, 1))
  soft(I[191], "Size", Vector3.new(1, 1, 1))
  soft(I[191], "Transparency", 1)
  I[191].Anchored = true; I[191].CanCollide = false; I[191].CanQuery = false; I[191].CanTouch = false; I[191].CastShadow = false
  I[191].Parent = folder
  I[192] = Instance.new("Attachment"); I[192].Name = "A"
  I[192]:SetAttribute("SimPath", "Pillar1.A")
  soft(I[192], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[192].Parent = I[191]
  I[193] = Instance.new("Beam"); I[193].Name = "PillarOut"
  I[193]:SetAttribute("SimPath", "PillarOut")
  soft(I[193], "Brightness", 4)
  soft(I[193], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[193], "Enabled", false)
  soft(I[193], "FaceCamera", true)
  soft(I[193], "LightEmission", 0.2)
  soft(I[193], "LightInfluence", 0)
  soft(I[193], "Segments", 24)
  I[193].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[193], "TextureLength", 9)
  soft(I[193], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[193], "TextureSpeed", 5)
  soft(I[193], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[193], "Width0", 5.4)
  soft(I[193], "Width1", 0.1)
  I[193].Parent = folder
  I[194] = Instance.new("Beam"); I[194].Name = "PillarMid"
  I[194]:SetAttribute("SimPath", "PillarMid")
  soft(I[194], "Brightness", 4)
  soft(I[194], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[194], "Enabled", false)
  soft(I[194], "FaceCamera", true)
  soft(I[194], "LightEmission", 0.3)
  soft(I[194], "LightInfluence", 0)
  soft(I[194], "Segments", 24)
  I[194].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[194], "TextureLength", 9)
  soft(I[194], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[194], "TextureSpeed", 5)
  soft(I[194], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[194], "Width0", 3.024)
  soft(I[194], "Width1", 0.1)
  I[194].Parent = folder
  I[195] = Instance.new("Beam"); I[195].Name = "PillarCore"
  I[195]:SetAttribute("SimPath", "PillarCore")
  soft(I[195], "Brightness", 4)
  soft(I[195], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[195], "Enabled", false)
  soft(I[195], "FaceCamera", true)
  soft(I[195], "LightEmission", 1)
  soft(I[195], "LightInfluence", 0)
  soft(I[195], "Segments", 24)
  I[195].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[195], "TextureLength", 9)
  soft(I[195], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[195], "TextureSpeed", 5)
  soft(I[195], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[195], "Width0", 1.08)
  soft(I[195], "Width1", 0.1)
  I[195].Parent = folder
  I[196] = Instance.new("Part"); I[196].Name = "Bell"
  I[196]:SetAttribute("SimPath", "Bell")
  soft(I[196], "CFrame", CFrame.new(0, 6.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[196], "Size", Vector3.new(1, 1, 1))
  soft(I[196], "Transparency", 1)
  I[196].Anchored = true; I[196].CanCollide = false; I[196].CanQuery = false; I[196].CanTouch = false; I[196].CastShadow = false
  I[196].Parent = folder
  I[197] = Instance.new("Attachment"); I[197].Name = "A"
  I[197]:SetAttribute("SimPath", "Bell.A")
  soft(I[197], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[197].Parent = I[196]
  I[198] = Instance.new("ParticleEmitter"); I[198].Name = "Ring0"
  I[198]:SetAttribute("SimPath", "Bell.A.Ring0")
  soft(I[198], "Brightness", 5)
  soft(I[198], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[198], "EmissionDirection", Enum.NormalId.Front)
  soft(I[198], "Enabled", true)
  soft(I[198], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[198], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[198], "FlipbookBlendFrames", false)
  soft(I[198], "Lifetime", NumberRange.new(0.6, 0.6))
  soft(I[198], "LightEmission", 0.2)
  soft(I[198], "LightInfluence", 0)
  soft(I[198], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[198], "Rate", 0)
  soft(I[198], "Rotation", NumberRange.new(0, 360))
  soft(I[198], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.6, 0), NumberSequenceKeypoint.new(0.5, 11.05, 0), NumberSequenceKeypoint.new(1, 13, 0)}))
  soft(I[198], "Speed", NumberRange.new(0.0074, 0.0074))
  I[198].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[198], "ZOffset", 0.5)
  I[198].Rate = 0
  I[198].Parent = I[197]
  I[199] = Instance.new("ParticleEmitter"); I[199].Name = "Ring1"
  I[199]:SetAttribute("SimPath", "Bell.A.Ring1")
  soft(I[199], "Brightness", 5)
  soft(I[199], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[199], "EmissionDirection", Enum.NormalId.Front)
  soft(I[199], "Enabled", true)
  soft(I[199], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[199], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[199], "FlipbookBlendFrames", false)
  soft(I[199], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[199], "LightEmission", 0.2)
  soft(I[199], "LightInfluence", 0)
  soft(I[199], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[199], "Rate", 0)
  soft(I[199], "Rotation", NumberRange.new(0, 360))
  soft(I[199], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.6, 0), NumberSequenceKeypoint.new(0.5, 15.3, 0), NumberSequenceKeypoint.new(1, 18, 0)}))
  soft(I[199], "Speed", NumberRange.new(0.0074, 0.0074))
  I[199].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[199], "ZOffset", 0.5)
  I[199].Rate = 0
  I[199].Parent = I[197]
  I[200] = Instance.new("ParticleEmitter"); I[200].Name = "Ring2"
  I[200]:SetAttribute("SimPath", "Bell.A.Ring2")
  soft(I[200], "Brightness", 2.5)
  soft(I[200], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.8, 0.72))}))
  soft(I[200], "EmissionDirection", Enum.NormalId.Front)
  soft(I[200], "Enabled", true)
  soft(I[200], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[200], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[200], "FlipbookBlendFrames", false)
  soft(I[200], "Lifetime", NumberRange.new(0.75, 0.75))
  soft(I[200], "LightEmission", 0.2)
  soft(I[200], "LightInfluence", 0)
  soft(I[200], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[200], "Rate", 0)
  soft(I[200], "Rotation", NumberRange.new(0, 360))
  soft(I[200], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.6, 0), NumberSequenceKeypoint.new(0.5, 19.55, 0), NumberSequenceKeypoint.new(1, 23, 0)}))
  soft(I[200], "Speed", NumberRange.new(0.0074, 0.0074))
  I[200].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[200], "ZOffset", 0.5)
  I[200].Rate = 0
  I[200].Parent = I[197]
  I[201] = Instance.new("Part"); I[201].Name = "Twist0"
  I[201]:SetAttribute("SimPath", "Twist0")
  soft(I[201], "CFrame", CFrame.new(11, 0.6, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[201], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[201], "Transparency", 1)
  I[201].Anchored = true; I[201].CanCollide = false; I[201].CanQuery = false; I[201].CanTouch = false; I[201].CastShadow = false
  I[201].Parent = folder
  I[202] = Instance.new("Attachment"); I[202].Name = "T0"
  I[202]:SetAttribute("SimPath", "Twist0.T0")
  soft(I[202], "CFrame", CFrame.new(0, 1.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[202].Parent = I[201]
  I[203] = Instance.new("Attachment"); I[203].Name = "T1"
  I[203]:SetAttribute("SimPath", "Twist0.T1")
  soft(I[203], "CFrame", CFrame.new(0, -1.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[203].Parent = I[201]
  I[204] = Instance.new("Trail"); I[204].Name = "Trail"
  I[204]:SetAttribute("SimPath", "Twist0.Trail")
  soft(I[204], "Brightness", 4)
  soft(I[204], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[204], "Enabled", true)
  soft(I[204], "FaceCamera", true)
  soft(I[204], "Lifetime", 0.465)
  soft(I[204], "LightEmission", 0.3)
  soft(I[204], "LightInfluence", 0)
  soft(I[204], "MinLength", 0.05)
  I[204].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[204], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[204], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[204].Parent = I[201]
  I[205] = Instance.new("Part"); I[205].Name = "Twist1"
  I[205]:SetAttribute("SimPath", "Twist1")
  soft(I[205], "CFrame", CFrame.new(5.5, 0.6, -3.474, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[205], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[205], "Transparency", 1)
  I[205].Anchored = true; I[205].CanCollide = false; I[205].CanQuery = false; I[205].CanTouch = false; I[205].CastShadow = false
  I[205].Parent = folder
  I[206] = Instance.new("Attachment"); I[206].Name = "T0"
  I[206]:SetAttribute("SimPath", "Twist1.T0")
  soft(I[206], "CFrame", CFrame.new(0, 1.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[206].Parent = I[205]
  I[207] = Instance.new("Attachment"); I[207].Name = "T1"
  I[207]:SetAttribute("SimPath", "Twist1.T1")
  soft(I[207], "CFrame", CFrame.new(0, -1.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[207].Parent = I[205]
  I[208] = Instance.new("Trail"); I[208].Name = "Trail"
  I[208]:SetAttribute("SimPath", "Twist1.Trail")
  soft(I[208], "Brightness", 4)
  soft(I[208], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[208], "Enabled", true)
  soft(I[208], "FaceCamera", true)
  soft(I[208], "Lifetime", 0.465)
  soft(I[208], "LightEmission", 0.3)
  soft(I[208], "LightInfluence", 0)
  soft(I[208], "MinLength", 0.05)
  I[208].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[208], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[208], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[208].Parent = I[205]
  I[209] = Instance.new("Part"); I[209].Name = "Twist2"
  I[209]:SetAttribute("SimPath", "Twist2")
  soft(I[209], "CFrame", CFrame.new(-5.5, 0.6, -3.474, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[209], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[209], "Transparency", 1)
  I[209].Anchored = true; I[209].CanCollide = false; I[209].CanQuery = false; I[209].CanTouch = false; I[209].CastShadow = false
  I[209].Parent = folder
  I[210] = Instance.new("Attachment"); I[210].Name = "T0"
  I[210]:SetAttribute("SimPath", "Twist2.T0")
  soft(I[210], "CFrame", CFrame.new(0, 1.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[210].Parent = I[209]
  I[211] = Instance.new("Attachment"); I[211].Name = "T1"
  I[211]:SetAttribute("SimPath", "Twist2.T1")
  soft(I[211], "CFrame", CFrame.new(0, -1.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[211].Parent = I[209]
  I[212] = Instance.new("Trail"); I[212].Name = "Trail"
  I[212]:SetAttribute("SimPath", "Twist2.Trail")
  soft(I[212], "Brightness", 4)
  soft(I[212], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[212], "Enabled", true)
  soft(I[212], "FaceCamera", true)
  soft(I[212], "Lifetime", 0.465)
  soft(I[212], "LightEmission", 0.3)
  soft(I[212], "LightInfluence", 0)
  soft(I[212], "MinLength", 0.05)
  I[212].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[212], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[212], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[212].Parent = I[209]
  I[213] = Instance.new("Part"); I[213].Name = "Twist3"
  I[213]:SetAttribute("SimPath", "Twist3")
  soft(I[213], "CFrame", CFrame.new(-11, 0.6, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[213], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[213], "Transparency", 1)
  I[213].Anchored = true; I[213].CanCollide = false; I[213].CanQuery = false; I[213].CanTouch = false; I[213].CastShadow = false
  I[213].Parent = folder
  I[214] = Instance.new("Attachment"); I[214].Name = "T0"
  I[214]:SetAttribute("SimPath", "Twist3.T0")
  soft(I[214], "CFrame", CFrame.new(0, 1.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[214].Parent = I[213]
  I[215] = Instance.new("Attachment"); I[215].Name = "T1"
  I[215]:SetAttribute("SimPath", "Twist3.T1")
  soft(I[215], "CFrame", CFrame.new(0, -1.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[215].Parent = I[213]
  I[216] = Instance.new("Trail"); I[216].Name = "Trail"
  I[216]:SetAttribute("SimPath", "Twist3.Trail")
  soft(I[216], "Brightness", 4)
  soft(I[216], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[216], "Enabled", true)
  soft(I[216], "FaceCamera", true)
  soft(I[216], "Lifetime", 0.465)
  soft(I[216], "LightEmission", 0.3)
  soft(I[216], "LightInfluence", 0)
  soft(I[216], "MinLength", 0.05)
  I[216].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[216], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[216], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[216].Parent = I[213]
  I[217] = Instance.new("Part"); I[217].Name = "Twist4"
  I[217]:SetAttribute("SimPath", "Twist4")
  soft(I[217], "CFrame", CFrame.new(-5.5, 0.6, -22.526, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[217], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[217], "Transparency", 1)
  I[217].Anchored = true; I[217].CanCollide = false; I[217].CanQuery = false; I[217].CanTouch = false; I[217].CastShadow = false
  I[217].Parent = folder
  I[218] = Instance.new("Attachment"); I[218].Name = "T0"
  I[218]:SetAttribute("SimPath", "Twist4.T0")
  soft(I[218], "CFrame", CFrame.new(0, 1.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[218].Parent = I[217]
  I[219] = Instance.new("Attachment"); I[219].Name = "T1"
  I[219]:SetAttribute("SimPath", "Twist4.T1")
  soft(I[219], "CFrame", CFrame.new(0, -1.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[219].Parent = I[217]
  I[220] = Instance.new("Trail"); I[220].Name = "Trail"
  I[220]:SetAttribute("SimPath", "Twist4.Trail")
  soft(I[220], "Brightness", 4)
  soft(I[220], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[220], "Enabled", true)
  soft(I[220], "FaceCamera", true)
  soft(I[220], "Lifetime", 0.465)
  soft(I[220], "LightEmission", 0.3)
  soft(I[220], "LightInfluence", 0)
  soft(I[220], "MinLength", 0.05)
  I[220].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[220], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[220], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[220].Parent = I[217]
  I[221] = Instance.new("Part"); I[221].Name = "Twist5"
  I[221]:SetAttribute("SimPath", "Twist5")
  soft(I[221], "CFrame", CFrame.new(5.5, 0.6, -22.526, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[221], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[221], "Transparency", 1)
  I[221].Anchored = true; I[221].CanCollide = false; I[221].CanQuery = false; I[221].CanTouch = false; I[221].CastShadow = false
  I[221].Parent = folder
  I[222] = Instance.new("Attachment"); I[222].Name = "T0"
  I[222]:SetAttribute("SimPath", "Twist5.T0")
  soft(I[222], "CFrame", CFrame.new(0, 1.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[222].Parent = I[221]
  I[223] = Instance.new("Attachment"); I[223].Name = "T1"
  I[223]:SetAttribute("SimPath", "Twist5.T1")
  soft(I[223], "CFrame", CFrame.new(0, -1.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[223].Parent = I[221]
  I[224] = Instance.new("Trail"); I[224].Name = "Trail"
  I[224]:SetAttribute("SimPath", "Twist5.Trail")
  soft(I[224], "Brightness", 4)
  soft(I[224], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[224], "Enabled", true)
  soft(I[224], "FaceCamera", true)
  soft(I[224], "Lifetime", 0.465)
  soft(I[224], "LightEmission", 0.3)
  soft(I[224], "LightInfluence", 0)
  soft(I[224], "MinLength", 0.05)
  I[224].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[224], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[224], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[224].Parent = I[221]
  I[225] = Instance.new("Part"); I[225].Name = "Quake0"
  I[225]:SetAttribute("SimPath", "Quake0")
  soft(I[225], "CFrame", CFrame.new(8.2272, 1.6, -8.25, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[225], "Size", Vector3.new(1.36, 1.36, 1.36))
  soft(I[225], "Transparency", 1)
  soft(I[225], "Shape", Enum.PartType.Ball)
  I[225].Anchored = true; I[225].CanCollide = false; I[225].CanQuery = false; I[225].CanTouch = false; I[225].CastShadow = false
  I[225].Parent = folder
  I[226] = Instance.new("Attachment"); I[226].Name = "A"
  I[226]:SetAttribute("SimPath", "Quake0.A")
  soft(I[226], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[226].Parent = I[225]
  I[227] = Instance.new("ParticleEmitter"); I[227].Name = "Flash"
  I[227]:SetAttribute("SimPath", "Quake0.A.Flash")
  soft(I[227], "Brightness", 4)
  soft(I[227], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[227], "Enabled", true)
  soft(I[227], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[227], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[227], "FlipbookStartRandom", true)
  soft(I[227], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[227], "LightEmission", 1)
  soft(I[227], "LightInfluence", 0)
  soft(I[227], "Rate", 0)
  soft(I[227], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.125, 0), NumberSequenceKeypoint.new(1, 3.825, 0)}))
  soft(I[227], "Speed", NumberRange.new(0, 0))
  I[227].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[227], "ZOffset", 6)
  I[227].Rate = 0
  I[227].Parent = I[226]
  I[228] = Instance.new("ParticleEmitter"); I[228].Name = "Burst"
  I[228]:SetAttribute("SimPath", "Quake0.A.Burst")
  soft(I[228], "Brightness", 8)
  soft(I[228], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[228], "Enabled", true)
  soft(I[228], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[228], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[228], "FlipbookBlendFrames", false)
  soft(I[228], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[228], "LightInfluence", 0)
  soft(I[228], "Rate", 0)
  soft(I[228], "Rotation", NumberRange.new(0, 360))
  soft(I[228], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.55, 0), NumberSequenceKeypoint.new(1, 6.375, 0)}))
  soft(I[228], "Speed", NumberRange.new(0, 0))
  I[228].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[228], "ZOffset", 3)
  I[228].Rate = 0
  I[228].Parent = I[226]
  I[229] = Instance.new("ParticleEmitter"); I[229].Name = "Dark"
  I[229]:SetAttribute("SimPath", "Quake0.A.Dark")
  soft(I[229], "Brightness", 3)
  soft(I[229], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[229], "Enabled", true)
  soft(I[229], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[229], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[229], "FlipbookBlendFrames", false)
  soft(I[229], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[229], "LightInfluence", 0)
  soft(I[229], "Rate", 0)
  soft(I[229], "Rotation", NumberRange.new(0, 360))
  soft(I[229], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.4, 0), NumberSequenceKeypoint.new(1, 7.225, 0)}))
  soft(I[229], "Speed", NumberRange.new(0, 0))
  I[229].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[229], "ZOffset", 0.5)
  I[229].Rate = 0
  I[229].Parent = I[226]
  I[230] = Instance.new("ParticleEmitter"); I[230].Name = "Bolt"
  I[230]:SetAttribute("SimPath", "Quake0.A.Bolt")
  soft(I[230], "Brightness", 6)
  soft(I[230], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[230], "Enabled", true)
  soft(I[230], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[230], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[230], "FlipbookStartRandom", true)
  soft(I[230], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[230], "LightEmission", 1)
  soft(I[230], "LightInfluence", 0)
  soft(I[230], "Rate", 0)
  soft(I[230], "Rotation", NumberRange.new(0, 360))
  soft(I[230], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.975, 0.85), NumberSequenceKeypoint.new(1, 5.1, 1.275)}))
  soft(I[230], "Speed", NumberRange.new(0, 0))
  I[230].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[230], "ZOffset", 4)
  I[230].Rate = 0
  I[230].Parent = I[226]
  I[231] = Instance.new("ParticleEmitter"); I[231].Name = "Needles"
  I[231]:SetAttribute("SimPath", "Quake0.Needles")
  soft(I[231], "Brightness", 4.5)
  soft(I[231], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[231], "Drag", 3.689)
  soft(I[231], "Enabled", true)
  soft(I[231], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[231], "LightEmission", 0.5)
  soft(I[231], "LightInfluence", 0)
  soft(I[231], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[231], "Rate", 0)
  soft(I[231], "Rotation", NumberRange.new(90, 90))
  soft(I[231], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[231], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.0625, 0.3825), NumberSequenceKeypoint.new(0.6, 0.7225, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[231], "Speed", NumberRange.new(26.339, 51.4238))
  soft(I[231], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[231].Texture = tex(assets, "sim:spark_needle")
  soft(I[231], "ZOffset", 2)
  I[231].Rate = 0
  I[231].Parent = I[225]
  I[232] = Instance.new("ParticleEmitter"); I[232].Name = "Fire"
  I[232]:SetAttribute("SimPath", "Quake0.Fire")
  soft(I[232], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[232], "Brightness", 7)
  soft(I[232], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[232], "Drag", 2.951)
  soft(I[232], "Enabled", true)
  soft(I[232], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[232], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[232], "FlipbookBlendFrames", false)
  soft(I[232], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[232], "LightInfluence", 0)
  soft(I[232], "Rate", 0)
  soft(I[232], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[232], "Rotation", NumberRange.new(0, 360))
  soft(I[232], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[232], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.68, 0), NumberSequenceKeypoint.new(0.3, 2.125, 0.595), NumberSequenceKeypoint.new(1, 0.51, 0)}))
  soft(I[232], "Speed", NumberRange.new(5.6441, 15.0509))
  I[232].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[232], "ZOffset", 1.5)
  I[232].Rate = 0
  I[232].Parent = I[225]
  I[233] = Instance.new("ParticleEmitter"); I[233].Name = "Smoke"
  I[233]:SetAttribute("SimPath", "Quake0.Smoke")
  soft(I[233], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[233], "Brightness", 3)
  soft(I[233], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[233], "Drag", 2.213)
  soft(I[233], "Enabled", true)
  soft(I[233], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[233], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[233], "FlipbookBlendFrames", false)
  soft(I[233], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[233], "LightInfluence", 0.1)
  soft(I[233], "Rate", 0)
  soft(I[233], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[233], "Rotation", NumberRange.new(0, 360))
  soft(I[233], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[233], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.85, 0), NumberSequenceKeypoint.new(1, 2.7625, 0.6375)}))
  soft(I[233], "Speed", NumberRange.new(3.7627, 9.4068))
  I[233].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[233], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[233], "ZOffset", -1)
  I[233].Rate = 0
  I[233].Parent = I[225]
  I[234] = Instance.new("Part"); I[234].Name = "Quake0Sky"
  I[234]:SetAttribute("SimPath", "Quake0Sky")
  soft(I[234], "CFrame", CFrame.new(8.2272, 1.6, -8.25, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[234], "Size", Vector3.new(1, 1, 1))
  soft(I[234], "Transparency", 1)
  I[234].Anchored = true; I[234].CanCollide = false; I[234].CanQuery = false; I[234].CanTouch = false; I[234].CastShadow = false
  I[234].Parent = folder
  I[235] = Instance.new("Attachment"); I[235].Name = "A"
  I[235]:SetAttribute("SimPath", "Quake0Sky.A")
  soft(I[235], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[235].Parent = I[234]
  I[236] = Instance.new("ParticleEmitter"); I[236].Name = "Up"
  I[236]:SetAttribute("SimPath", "Quake0Sky.A.Up")
  soft(I[236], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[236], "Brightness", 4)
  soft(I[236], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[236], "Drag", 1.623)
  soft(I[236], "Enabled", true)
  soft(I[236], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[236], "LightEmission", 1)
  soft(I[236], "LightInfluence", 0)
  soft(I[236], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[236], "Rate", 0)
  soft(I[236], "Rotation", NumberRange.new(90, 90))
  soft(I[236], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.02, 0.4), NumberSequenceKeypoint.new(0.4, 0.6375, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[236], "Speed", NumberRange.new(21.3221, 46.4069))
  soft(I[236], "SpreadAngle", Vector2.new(40, 40))
  soft(I[236], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[236].Texture = tex(assets, "sim:spark_needle")
  soft(I[236], "ZOffset", 1)
  I[236].Rate = 0
  I[236].Parent = I[235]
  I[237] = Instance.new("ParticleEmitter"); I[237].Name = "Drops"
  I[237]:SetAttribute("SimPath", "Quake0Sky.A.Drops")
  soft(I[237], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[237], "Brightness", 9)
  soft(I[237], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[237], "Drag", 0.738)
  soft(I[237], "Enabled", true)
  soft(I[237], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[237], "LightEmission", 1)
  soft(I[237], "LightInfluence", 0)
  soft(I[237], "Rate", 0)
  soft(I[237], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[237], "Speed", NumberRange.new(10.0339, 28.8475))
  soft(I[237], "SpreadAngle", Vector2.new(65, 65))
  I[237].Texture = tex(assets, "sim:glow_soft")
  I[237].Rate = 0
  I[237].Parent = I[235]
  I[238] = Instance.new("Part"); I[238].Name = "Quake0F"
  I[238]:SetAttribute("SimPath", "Quake0F")
  soft(I[238], "CFrame", CFrame.new(8.2272, 0.45, -8.25, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[238], "Size", Vector3.new(1.8, 0.1, 1.8))
  soft(I[238], "Transparency", 1)
  I[238].Anchored = true; I[238].CanCollide = false; I[238].CanQuery = false; I[238].CanTouch = false; I[238].CastShadow = false
  I[238].Parent = folder
  I[239] = Instance.new("Attachment"); I[239].Name = "A"
  I[239]:SetAttribute("SimPath", "Quake0F.A")
  soft(I[239], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[239].Parent = I[238]
  I[240] = Instance.new("ParticleEmitter"); I[240].Name = "Ring0"
  I[240]:SetAttribute("SimPath", "Quake0F.A.Ring0")
  soft(I[240], "Brightness", 5)
  soft(I[240], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[240], "Enabled", true)
  soft(I[240], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[240], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[240], "FlipbookBlendFrames", false)
  soft(I[240], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[240], "LightEmission", 0.2)
  soft(I[240], "LightInfluence", 0)
  soft(I[240], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[240], "Rate", 0)
  soft(I[240], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 7.5, 0)}))
  soft(I[240], "Speed", NumberRange.new(0.0074, 0.0074))
  I[240].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[240], "ZOffset", 0.3)
  I[240].Rate = 0
  I[240].Parent = I[239]
  I[241] = Instance.new("ParticleEmitter"); I[241].Name = "Race"
  I[241]:SetAttribute("SimPath", "Quake0F.Race")
  soft(I[241], "Brightness", 4)
  soft(I[241], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[241], "Drag", 3.689)
  soft(I[241], "Enabled", true)
  soft(I[241], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[241], "LightEmission", 0.6)
  soft(I[241], "LightInfluence", 0)
  soft(I[241], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[241], "Rate", 0)
  soft(I[241], "Rotation", NumberRange.new(90, 90))
  soft(I[241], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[241], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[241], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.96, 0.36), NumberSequenceKeypoint.new(0.5, 0.72, 0.24), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[241], "Speed", NumberRange.new(13.2802, 29.2164))
  soft(I[241], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[241].Texture = tex(assets, "sim:spark_needle")
  I[241].Rate = 0
  I[241].Parent = I[238]
  I[242] = Instance.new("Part"); I[242].Name = "Quake0FDust"
  I[242]:SetAttribute("SimPath", "Quake0FDust")
  soft(I[242], "CFrame", CFrame.new(8.2272, 2.1, -8.25, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[242], "Size", Vector3.new(2.4, 0.5, 2.4))
  soft(I[242], "Transparency", 1)
  I[242].Anchored = true; I[242].CanCollide = false; I[242].CanQuery = false; I[242].CanTouch = false; I[242].CastShadow = false
  I[242].Parent = folder
  I[243] = Instance.new("ParticleEmitter"); I[243].Name = "Puffs"
  I[243]:SetAttribute("SimPath", "Quake0FDust.Puffs")
  soft(I[243], "Brightness", 4)
  soft(I[243], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[243], "Drag", 2.213)
  soft(I[243], "Enabled", true)
  soft(I[243], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[243], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[243], "FlipbookBlendFrames", false)
  soft(I[243], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[243], "LightInfluence", 0.2)
  soft(I[243], "Rate", 0)
  soft(I[243], "Rotation", NumberRange.new(0, 360))
  soft(I[243], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[243], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[243], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.42, 0.12), NumberSequenceKeypoint.new(1, 1.14, 0.24)}))
  soft(I[243], "Speed", NumberRange.new(6.1974, 12.3948))
  I[243].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[243], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[243].Rate = 0
  I[243].Parent = I[242]
  I[244] = Instance.new("Part"); I[244].Name = "Quake1"
  I[244]:SetAttribute("SimPath", "Quake1")
  soft(I[244], "CFrame", CFrame.new(-8.2272, 1.6, -8.25, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[244], "Size", Vector3.new(1.36, 1.36, 1.36))
  soft(I[244], "Transparency", 1)
  soft(I[244], "Shape", Enum.PartType.Ball)
  I[244].Anchored = true; I[244].CanCollide = false; I[244].CanQuery = false; I[244].CanTouch = false; I[244].CastShadow = false
  I[244].Parent = folder
  I[245] = Instance.new("Attachment"); I[245].Name = "A"
  I[245]:SetAttribute("SimPath", "Quake1.A")
  soft(I[245], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[245].Parent = I[244]
  I[246] = Instance.new("ParticleEmitter"); I[246].Name = "Flash"
  I[246]:SetAttribute("SimPath", "Quake1.A.Flash")
  soft(I[246], "Brightness", 4)
  soft(I[246], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[246], "Enabled", true)
  soft(I[246], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[246], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[246], "FlipbookStartRandom", true)
  soft(I[246], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[246], "LightEmission", 1)
  soft(I[246], "LightInfluence", 0)
  soft(I[246], "Rate", 0)
  soft(I[246], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.125, 0), NumberSequenceKeypoint.new(1, 3.825, 0)}))
  soft(I[246], "Speed", NumberRange.new(0, 0))
  I[246].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[246], "ZOffset", 6)
  I[246].Rate = 0
  I[246].Parent = I[245]
  I[247] = Instance.new("ParticleEmitter"); I[247].Name = "Burst"
  I[247]:SetAttribute("SimPath", "Quake1.A.Burst")
  soft(I[247], "Brightness", 8)
  soft(I[247], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[247], "Enabled", true)
  soft(I[247], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[247], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[247], "FlipbookBlendFrames", false)
  soft(I[247], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[247], "LightInfluence", 0)
  soft(I[247], "Rate", 0)
  soft(I[247], "Rotation", NumberRange.new(0, 360))
  soft(I[247], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.55, 0), NumberSequenceKeypoint.new(1, 6.375, 0)}))
  soft(I[247], "Speed", NumberRange.new(0, 0))
  I[247].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[247], "ZOffset", 3)
  I[247].Rate = 0
  I[247].Parent = I[245]
  I[248] = Instance.new("ParticleEmitter"); I[248].Name = "Dark"
  I[248]:SetAttribute("SimPath", "Quake1.A.Dark")
  soft(I[248], "Brightness", 3)
  soft(I[248], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[248], "Enabled", true)
  soft(I[248], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[248], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[248], "FlipbookBlendFrames", false)
  soft(I[248], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[248], "LightInfluence", 0)
  soft(I[248], "Rate", 0)
  soft(I[248], "Rotation", NumberRange.new(0, 360))
  soft(I[248], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.4, 0), NumberSequenceKeypoint.new(1, 7.225, 0)}))
  soft(I[248], "Speed", NumberRange.new(0, 0))
  I[248].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[248], "ZOffset", 0.5)
  I[248].Rate = 0
  I[248].Parent = I[245]
  I[249] = Instance.new("ParticleEmitter"); I[249].Name = "Bolt"
  I[249]:SetAttribute("SimPath", "Quake1.A.Bolt")
  soft(I[249], "Brightness", 6)
  soft(I[249], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[249], "Enabled", true)
  soft(I[249], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[249], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[249], "FlipbookStartRandom", true)
  soft(I[249], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[249], "LightEmission", 1)
  soft(I[249], "LightInfluence", 0)
  soft(I[249], "Rate", 0)
  soft(I[249], "Rotation", NumberRange.new(0, 360))
  soft(I[249], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.975, 0.85), NumberSequenceKeypoint.new(1, 5.1, 1.275)}))
  soft(I[249], "Speed", NumberRange.new(0, 0))
  I[249].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[249], "ZOffset", 4)
  I[249].Rate = 0
  I[249].Parent = I[245]
  I[250] = Instance.new("ParticleEmitter"); I[250].Name = "Needles"
  I[250]:SetAttribute("SimPath", "Quake1.Needles")
  soft(I[250], "Brightness", 4.5)
  soft(I[250], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[250], "Drag", 3.689)
  soft(I[250], "Enabled", true)
  soft(I[250], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[250], "LightEmission", 0.5)
  soft(I[250], "LightInfluence", 0)
  soft(I[250], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[250], "Rate", 0)
  soft(I[250], "Rotation", NumberRange.new(90, 90))
  soft(I[250], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[250], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.0625, 0.3825), NumberSequenceKeypoint.new(0.6, 0.7225, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[250], "Speed", NumberRange.new(26.339, 51.4238))
  soft(I[250], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[250].Texture = tex(assets, "sim:spark_needle")
  soft(I[250], "ZOffset", 2)
  I[250].Rate = 0
  I[250].Parent = I[244]
  I[251] = Instance.new("ParticleEmitter"); I[251].Name = "Fire"
  I[251]:SetAttribute("SimPath", "Quake1.Fire")
  soft(I[251], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[251], "Brightness", 7)
  soft(I[251], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[251], "Drag", 2.951)
  soft(I[251], "Enabled", true)
  soft(I[251], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[251], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[251], "FlipbookBlendFrames", false)
  soft(I[251], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[251], "LightInfluence", 0)
  soft(I[251], "Rate", 0)
  soft(I[251], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[251], "Rotation", NumberRange.new(0, 360))
  soft(I[251], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[251], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.68, 0), NumberSequenceKeypoint.new(0.3, 2.125, 0.595), NumberSequenceKeypoint.new(1, 0.51, 0)}))
  soft(I[251], "Speed", NumberRange.new(5.6441, 15.0509))
  I[251].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[251], "ZOffset", 1.5)
  I[251].Rate = 0
  I[251].Parent = I[244]
  I[252] = Instance.new("ParticleEmitter"); I[252].Name = "Smoke"
  I[252]:SetAttribute("SimPath", "Quake1.Smoke")
  soft(I[252], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[252], "Brightness", 3)
  soft(I[252], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[252], "Drag", 2.213)
  soft(I[252], "Enabled", true)
  soft(I[252], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[252], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[252], "FlipbookBlendFrames", false)
  soft(I[252], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[252], "LightInfluence", 0.1)
  soft(I[252], "Rate", 0)
  soft(I[252], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[252], "Rotation", NumberRange.new(0, 360))
  soft(I[252], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[252], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.85, 0), NumberSequenceKeypoint.new(1, 2.7625, 0.6375)}))
  soft(I[252], "Speed", NumberRange.new(3.7627, 9.4068))
  I[252].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[252], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[252], "ZOffset", -1)
  I[252].Rate = 0
  I[252].Parent = I[244]
  I[253] = Instance.new("Part"); I[253].Name = "Quake1Sky"
  I[253]:SetAttribute("SimPath", "Quake1Sky")
  soft(I[253], "CFrame", CFrame.new(-8.2272, 1.6, -8.25, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[253], "Size", Vector3.new(1, 1, 1))
  soft(I[253], "Transparency", 1)
  I[253].Anchored = true; I[253].CanCollide = false; I[253].CanQuery = false; I[253].CanTouch = false; I[253].CastShadow = false
  I[253].Parent = folder
  I[254] = Instance.new("Attachment"); I[254].Name = "A"
  I[254]:SetAttribute("SimPath", "Quake1Sky.A")
  soft(I[254], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[254].Parent = I[253]
  I[255] = Instance.new("ParticleEmitter"); I[255].Name = "Up"
  I[255]:SetAttribute("SimPath", "Quake1Sky.A.Up")
  soft(I[255], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[255], "Brightness", 4)
  soft(I[255], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[255], "Drag", 1.623)
  soft(I[255], "Enabled", true)
  soft(I[255], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[255], "LightEmission", 1)
  soft(I[255], "LightInfluence", 0)
  soft(I[255], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[255], "Rate", 0)
  soft(I[255], "Rotation", NumberRange.new(90, 90))
  soft(I[255], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.02, 0.4), NumberSequenceKeypoint.new(0.4, 0.6375, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[255], "Speed", NumberRange.new(21.3221, 46.4069))
  soft(I[255], "SpreadAngle", Vector2.new(40, 40))
  soft(I[255], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[255].Texture = tex(assets, "sim:spark_needle")
  soft(I[255], "ZOffset", 1)
  I[255].Rate = 0
  I[255].Parent = I[254]
  I[256] = Instance.new("ParticleEmitter"); I[256].Name = "Drops"
  I[256]:SetAttribute("SimPath", "Quake1Sky.A.Drops")
  soft(I[256], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[256], "Brightness", 9)
  soft(I[256], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[256], "Drag", 0.738)
  soft(I[256], "Enabled", true)
  soft(I[256], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[256], "LightEmission", 1)
  soft(I[256], "LightInfluence", 0)
  soft(I[256], "Rate", 0)
  soft(I[256], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[256], "Speed", NumberRange.new(10.0339, 28.8475))
  soft(I[256], "SpreadAngle", Vector2.new(65, 65))
  I[256].Texture = tex(assets, "sim:glow_soft")
  I[256].Rate = 0
  I[256].Parent = I[254]
  I[257] = Instance.new("Part"); I[257].Name = "Quake1F"
  I[257]:SetAttribute("SimPath", "Quake1F")
  soft(I[257], "CFrame", CFrame.new(-8.2272, 0.45, -8.25, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[257], "Size", Vector3.new(1.8, 0.1, 1.8))
  soft(I[257], "Transparency", 1)
  I[257].Anchored = true; I[257].CanCollide = false; I[257].CanQuery = false; I[257].CanTouch = false; I[257].CastShadow = false
  I[257].Parent = folder
  I[258] = Instance.new("Attachment"); I[258].Name = "A"
  I[258]:SetAttribute("SimPath", "Quake1F.A")
  soft(I[258], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[258].Parent = I[257]
  I[259] = Instance.new("ParticleEmitter"); I[259].Name = "Ring0"
  I[259]:SetAttribute("SimPath", "Quake1F.A.Ring0")
  soft(I[259], "Brightness", 5)
  soft(I[259], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[259], "Enabled", true)
  soft(I[259], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[259], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[259], "FlipbookBlendFrames", false)
  soft(I[259], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[259], "LightEmission", 0.2)
  soft(I[259], "LightInfluence", 0)
  soft(I[259], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[259], "Rate", 0)
  soft(I[259], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 7.5, 0)}))
  soft(I[259], "Speed", NumberRange.new(0.0074, 0.0074))
  I[259].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[259], "ZOffset", 0.3)
  I[259].Rate = 0
  I[259].Parent = I[258]
  I[260] = Instance.new("ParticleEmitter"); I[260].Name = "Race"
  I[260]:SetAttribute("SimPath", "Quake1F.Race")
  soft(I[260], "Brightness", 4)
  soft(I[260], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[260], "Drag", 3.689)
  soft(I[260], "Enabled", true)
  soft(I[260], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[260], "LightEmission", 0.6)
  soft(I[260], "LightInfluence", 0)
  soft(I[260], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[260], "Rate", 0)
  soft(I[260], "Rotation", NumberRange.new(90, 90))
  soft(I[260], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[260], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[260], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.96, 0.36), NumberSequenceKeypoint.new(0.5, 0.72, 0.24), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[260], "Speed", NumberRange.new(13.2802, 29.2164))
  soft(I[260], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[260].Texture = tex(assets, "sim:spark_needle")
  I[260].Rate = 0
  I[260].Parent = I[257]
  I[261] = Instance.new("Part"); I[261].Name = "Quake1FDust"
  I[261]:SetAttribute("SimPath", "Quake1FDust")
  soft(I[261], "CFrame", CFrame.new(-8.2272, 2.1, -8.25, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[261], "Size", Vector3.new(2.4, 0.5, 2.4))
  soft(I[261], "Transparency", 1)
  I[261].Anchored = true; I[261].CanCollide = false; I[261].CanQuery = false; I[261].CanTouch = false; I[261].CastShadow = false
  I[261].Parent = folder
  I[262] = Instance.new("ParticleEmitter"); I[262].Name = "Puffs"
  I[262]:SetAttribute("SimPath", "Quake1FDust.Puffs")
  soft(I[262], "Brightness", 4)
  soft(I[262], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[262], "Drag", 2.213)
  soft(I[262], "Enabled", true)
  soft(I[262], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[262], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[262], "FlipbookBlendFrames", false)
  soft(I[262], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[262], "LightInfluence", 0.2)
  soft(I[262], "Rate", 0)
  soft(I[262], "Rotation", NumberRange.new(0, 360))
  soft(I[262], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[262], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[262], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.42, 0.12), NumberSequenceKeypoint.new(1, 1.14, 0.24)}))
  soft(I[262], "Speed", NumberRange.new(6.1974, 12.3948))
  I[262].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[262], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[262].Rate = 0
  I[262].Parent = I[261]
  I[263] = Instance.new("Part"); I[263].Name = "Quake2"
  I[263]:SetAttribute("SimPath", "Quake2")
  soft(I[263], "CFrame", CFrame.new(0, 1.6, -22.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[263], "Size", Vector3.new(1.36, 1.36, 1.36))
  soft(I[263], "Transparency", 1)
  soft(I[263], "Shape", Enum.PartType.Ball)
  I[263].Anchored = true; I[263].CanCollide = false; I[263].CanQuery = false; I[263].CanTouch = false; I[263].CastShadow = false
  I[263].Parent = folder
  I[264] = Instance.new("Attachment"); I[264].Name = "A"
  I[264]:SetAttribute("SimPath", "Quake2.A")
  soft(I[264], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[264].Parent = I[263]
  I[265] = Instance.new("ParticleEmitter"); I[265].Name = "Flash"
  I[265]:SetAttribute("SimPath", "Quake2.A.Flash")
  soft(I[265], "Brightness", 4)
  soft(I[265], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[265], "Enabled", true)
  soft(I[265], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[265], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[265], "FlipbookStartRandom", true)
  soft(I[265], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[265], "LightEmission", 1)
  soft(I[265], "LightInfluence", 0)
  soft(I[265], "Rate", 0)
  soft(I[265], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.125, 0), NumberSequenceKeypoint.new(1, 3.825, 0)}))
  soft(I[265], "Speed", NumberRange.new(0, 0))
  I[265].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[265], "ZOffset", 6)
  I[265].Rate = 0
  I[265].Parent = I[264]
  I[266] = Instance.new("ParticleEmitter"); I[266].Name = "Burst"
  I[266]:SetAttribute("SimPath", "Quake2.A.Burst")
  soft(I[266], "Brightness", 8)
  soft(I[266], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[266], "Enabled", true)
  soft(I[266], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[266], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[266], "FlipbookBlendFrames", false)
  soft(I[266], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[266], "LightInfluence", 0)
  soft(I[266], "Rate", 0)
  soft(I[266], "Rotation", NumberRange.new(0, 360))
  soft(I[266], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.55, 0), NumberSequenceKeypoint.new(1, 6.375, 0)}))
  soft(I[266], "Speed", NumberRange.new(0, 0))
  I[266].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[266], "ZOffset", 3)
  I[266].Rate = 0
  I[266].Parent = I[264]
  I[267] = Instance.new("ParticleEmitter"); I[267].Name = "Dark"
  I[267]:SetAttribute("SimPath", "Quake2.A.Dark")
  soft(I[267], "Brightness", 3)
  soft(I[267], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[267], "Enabled", true)
  soft(I[267], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[267], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[267], "FlipbookBlendFrames", false)
  soft(I[267], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[267], "LightInfluence", 0)
  soft(I[267], "Rate", 0)
  soft(I[267], "Rotation", NumberRange.new(0, 360))
  soft(I[267], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.4, 0), NumberSequenceKeypoint.new(1, 7.225, 0)}))
  soft(I[267], "Speed", NumberRange.new(0, 0))
  I[267].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[267], "ZOffset", 0.5)
  I[267].Rate = 0
  I[267].Parent = I[264]
  I[268] = Instance.new("ParticleEmitter"); I[268].Name = "Bolt"
  I[268]:SetAttribute("SimPath", "Quake2.A.Bolt")
  soft(I[268], "Brightness", 6)
  soft(I[268], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[268], "Enabled", true)
  soft(I[268], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[268], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[268], "FlipbookStartRandom", true)
  soft(I[268], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[268], "LightEmission", 1)
  soft(I[268], "LightInfluence", 0)
  soft(I[268], "Rate", 0)
  soft(I[268], "Rotation", NumberRange.new(0, 360))
  soft(I[268], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.975, 0.85), NumberSequenceKeypoint.new(1, 5.1, 1.275)}))
  soft(I[268], "Speed", NumberRange.new(0, 0))
  I[268].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[268], "ZOffset", 4)
  I[268].Rate = 0
  I[268].Parent = I[264]
  I[269] = Instance.new("ParticleEmitter"); I[269].Name = "Needles"
  I[269]:SetAttribute("SimPath", "Quake2.Needles")
  soft(I[269], "Brightness", 4.5)
  soft(I[269], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[269], "Drag", 3.689)
  soft(I[269], "Enabled", true)
  soft(I[269], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[269], "LightEmission", 0.5)
  soft(I[269], "LightInfluence", 0)
  soft(I[269], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[269], "Rate", 0)
  soft(I[269], "Rotation", NumberRange.new(90, 90))
  soft(I[269], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[269], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.0625, 0.3825), NumberSequenceKeypoint.new(0.6, 0.7225, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[269], "Speed", NumberRange.new(26.339, 51.4238))
  soft(I[269], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[269].Texture = tex(assets, "sim:spark_needle")
  soft(I[269], "ZOffset", 2)
  I[269].Rate = 0
  I[269].Parent = I[263]
  I[270] = Instance.new("ParticleEmitter"); I[270].Name = "Fire"
  I[270]:SetAttribute("SimPath", "Quake2.Fire")
  soft(I[270], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[270], "Brightness", 7)
  soft(I[270], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[270], "Drag", 2.951)
  soft(I[270], "Enabled", true)
  soft(I[270], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[270], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[270], "FlipbookBlendFrames", false)
  soft(I[270], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[270], "LightInfluence", 0)
  soft(I[270], "Rate", 0)
  soft(I[270], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[270], "Rotation", NumberRange.new(0, 360))
  soft(I[270], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[270], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.68, 0), NumberSequenceKeypoint.new(0.3, 2.125, 0.595), NumberSequenceKeypoint.new(1, 0.51, 0)}))
  soft(I[270], "Speed", NumberRange.new(5.6441, 15.0509))
  I[270].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[270], "ZOffset", 1.5)
  I[270].Rate = 0
  I[270].Parent = I[263]
  I[271] = Instance.new("ParticleEmitter"); I[271].Name = "Smoke"
  I[271]:SetAttribute("SimPath", "Quake2.Smoke")
  soft(I[271], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[271], "Brightness", 3)
  soft(I[271], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[271], "Drag", 2.213)
  soft(I[271], "Enabled", true)
  soft(I[271], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[271], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[271], "FlipbookBlendFrames", false)
  soft(I[271], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[271], "LightInfluence", 0.1)
  soft(I[271], "Rate", 0)
  soft(I[271], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[271], "Rotation", NumberRange.new(0, 360))
  soft(I[271], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[271], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.85, 0), NumberSequenceKeypoint.new(1, 2.7625, 0.6375)}))
  soft(I[271], "Speed", NumberRange.new(3.7627, 9.4068))
  I[271].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[271], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[271], "ZOffset", -1)
  I[271].Rate = 0
  I[271].Parent = I[263]
  I[272] = Instance.new("Part"); I[272].Name = "Quake2Sky"
  I[272]:SetAttribute("SimPath", "Quake2Sky")
  soft(I[272], "CFrame", CFrame.new(0, 1.6, -22.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[272], "Size", Vector3.new(1, 1, 1))
  soft(I[272], "Transparency", 1)
  I[272].Anchored = true; I[272].CanCollide = false; I[272].CanQuery = false; I[272].CanTouch = false; I[272].CastShadow = false
  I[272].Parent = folder
  I[273] = Instance.new("Attachment"); I[273].Name = "A"
  I[273]:SetAttribute("SimPath", "Quake2Sky.A")
  soft(I[273], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[273].Parent = I[272]
  I[274] = Instance.new("ParticleEmitter"); I[274].Name = "Up"
  I[274]:SetAttribute("SimPath", "Quake2Sky.A.Up")
  soft(I[274], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[274], "Brightness", 4)
  soft(I[274], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[274], "Drag", 1.623)
  soft(I[274], "Enabled", true)
  soft(I[274], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[274], "LightEmission", 1)
  soft(I[274], "LightInfluence", 0)
  soft(I[274], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[274], "Rate", 0)
  soft(I[274], "Rotation", NumberRange.new(90, 90))
  soft(I[274], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.02, 0.4), NumberSequenceKeypoint.new(0.4, 0.6375, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[274], "Speed", NumberRange.new(21.3221, 46.4069))
  soft(I[274], "SpreadAngle", Vector2.new(40, 40))
  soft(I[274], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[274].Texture = tex(assets, "sim:spark_needle")
  soft(I[274], "ZOffset", 1)
  I[274].Rate = 0
  I[274].Parent = I[273]
  I[275] = Instance.new("ParticleEmitter"); I[275].Name = "Drops"
  I[275]:SetAttribute("SimPath", "Quake2Sky.A.Drops")
  soft(I[275], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[275], "Brightness", 9)
  soft(I[275], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[275], "Drag", 0.738)
  soft(I[275], "Enabled", true)
  soft(I[275], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[275], "LightEmission", 1)
  soft(I[275], "LightInfluence", 0)
  soft(I[275], "Rate", 0)
  soft(I[275], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[275], "Speed", NumberRange.new(10.0339, 28.8475))
  soft(I[275], "SpreadAngle", Vector2.new(65, 65))
  I[275].Texture = tex(assets, "sim:glow_soft")
  I[275].Rate = 0
  I[275].Parent = I[273]
  I[276] = Instance.new("Part"); I[276].Name = "Quake2F"
  I[276]:SetAttribute("SimPath", "Quake2F")
  soft(I[276], "CFrame", CFrame.new(0, 0.45, -22.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[276], "Size", Vector3.new(1.8, 0.1, 1.8))
  soft(I[276], "Transparency", 1)
  I[276].Anchored = true; I[276].CanCollide = false; I[276].CanQuery = false; I[276].CanTouch = false; I[276].CastShadow = false
  I[276].Parent = folder
  I[277] = Instance.new("Attachment"); I[277].Name = "A"
  I[277]:SetAttribute("SimPath", "Quake2F.A")
  soft(I[277], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[277].Parent = I[276]
  I[278] = Instance.new("ParticleEmitter"); I[278].Name = "Ring0"
  I[278]:SetAttribute("SimPath", "Quake2F.A.Ring0")
  soft(I[278], "Brightness", 5)
  soft(I[278], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[278], "Enabled", true)
  soft(I[278], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[278], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[278], "FlipbookBlendFrames", false)
  soft(I[278], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[278], "LightEmission", 0.2)
  soft(I[278], "LightInfluence", 0)
  soft(I[278], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[278], "Rate", 0)
  soft(I[278], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 7.5, 0)}))
  soft(I[278], "Speed", NumberRange.new(0.0074, 0.0074))
  I[278].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[278], "ZOffset", 0.3)
  I[278].Rate = 0
  I[278].Parent = I[277]
  I[279] = Instance.new("ParticleEmitter"); I[279].Name = "Race"
  I[279]:SetAttribute("SimPath", "Quake2F.Race")
  soft(I[279], "Brightness", 4)
  soft(I[279], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[279], "Drag", 3.689)
  soft(I[279], "Enabled", true)
  soft(I[279], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[279], "LightEmission", 0.6)
  soft(I[279], "LightInfluence", 0)
  soft(I[279], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[279], "Rate", 0)
  soft(I[279], "Rotation", NumberRange.new(90, 90))
  soft(I[279], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[279], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[279], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.96, 0.36), NumberSequenceKeypoint.new(0.5, 0.72, 0.24), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[279], "Speed", NumberRange.new(13.2802, 29.2164))
  soft(I[279], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[279].Texture = tex(assets, "sim:spark_needle")
  I[279].Rate = 0
  I[279].Parent = I[276]
  I[280] = Instance.new("Part"); I[280].Name = "Quake2FDust"
  I[280]:SetAttribute("SimPath", "Quake2FDust")
  soft(I[280], "CFrame", CFrame.new(0, 2.1, -22.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[280], "Size", Vector3.new(2.4, 0.5, 2.4))
  soft(I[280], "Transparency", 1)
  I[280].Anchored = true; I[280].CanCollide = false; I[280].CanQuery = false; I[280].CanTouch = false; I[280].CastShadow = false
  I[280].Parent = folder
  I[281] = Instance.new("ParticleEmitter"); I[281].Name = "Puffs"
  I[281]:SetAttribute("SimPath", "Quake2FDust.Puffs")
  soft(I[281], "Brightness", 4)
  soft(I[281], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[281], "Drag", 2.213)
  soft(I[281], "Enabled", true)
  soft(I[281], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[281], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[281], "FlipbookBlendFrames", false)
  soft(I[281], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[281], "LightInfluence", 0.2)
  soft(I[281], "Rate", 0)
  soft(I[281], "Rotation", NumberRange.new(0, 360))
  soft(I[281], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[281], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[281], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.42, 0.12), NumberSequenceKeypoint.new(1, 1.14, 0.24)}))
  soft(I[281], "Speed", NumberRange.new(6.1974, 12.3948))
  I[281].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[281], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[281].Rate = 0
  I[281].Parent = I[280]
  I[282] = Instance.new("Part"); I[282].Name = "Quake3"
  I[282]:SetAttribute("SimPath", "Quake3")
  soft(I[282], "CFrame", CFrame.new(-8.2272, 1.6, -17.75, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[282], "Size", Vector3.new(1.36, 1.36, 1.36))
  soft(I[282], "Transparency", 1)
  soft(I[282], "Shape", Enum.PartType.Ball)
  I[282].Anchored = true; I[282].CanCollide = false; I[282].CanQuery = false; I[282].CanTouch = false; I[282].CastShadow = false
  I[282].Parent = folder
  I[283] = Instance.new("Attachment"); I[283].Name = "A"
  I[283]:SetAttribute("SimPath", "Quake3.A")
  soft(I[283], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[283].Parent = I[282]
  I[284] = Instance.new("ParticleEmitter"); I[284].Name = "Flash"
  I[284]:SetAttribute("SimPath", "Quake3.A.Flash")
  soft(I[284], "Brightness", 4)
  soft(I[284], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[284], "Enabled", true)
  soft(I[284], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[284], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[284], "FlipbookStartRandom", true)
  soft(I[284], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[284], "LightEmission", 1)
  soft(I[284], "LightInfluence", 0)
  soft(I[284], "Rate", 0)
  soft(I[284], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.125, 0), NumberSequenceKeypoint.new(1, 3.825, 0)}))
  soft(I[284], "Speed", NumberRange.new(0, 0))
  I[284].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[284], "ZOffset", 6)
  I[284].Rate = 0
  I[284].Parent = I[283]
  I[285] = Instance.new("ParticleEmitter"); I[285].Name = "Burst"
  I[285]:SetAttribute("SimPath", "Quake3.A.Burst")
  soft(I[285], "Brightness", 8)
  soft(I[285], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[285], "Enabled", true)
  soft(I[285], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[285], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[285], "FlipbookBlendFrames", false)
  soft(I[285], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[285], "LightInfluence", 0)
  soft(I[285], "Rate", 0)
  soft(I[285], "Rotation", NumberRange.new(0, 360))
  soft(I[285], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.55, 0), NumberSequenceKeypoint.new(1, 6.375, 0)}))
  soft(I[285], "Speed", NumberRange.new(0, 0))
  I[285].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[285], "ZOffset", 3)
  I[285].Rate = 0
  I[285].Parent = I[283]
  I[286] = Instance.new("ParticleEmitter"); I[286].Name = "Dark"
  I[286]:SetAttribute("SimPath", "Quake3.A.Dark")
  soft(I[286], "Brightness", 3)
  soft(I[286], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[286], "Enabled", true)
  soft(I[286], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[286], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[286], "FlipbookBlendFrames", false)
  soft(I[286], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[286], "LightInfluence", 0)
  soft(I[286], "Rate", 0)
  soft(I[286], "Rotation", NumberRange.new(0, 360))
  soft(I[286], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.4, 0), NumberSequenceKeypoint.new(1, 7.225, 0)}))
  soft(I[286], "Speed", NumberRange.new(0, 0))
  I[286].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[286], "ZOffset", 0.5)
  I[286].Rate = 0
  I[286].Parent = I[283]
  I[287] = Instance.new("ParticleEmitter"); I[287].Name = "Bolt"
  I[287]:SetAttribute("SimPath", "Quake3.A.Bolt")
  soft(I[287], "Brightness", 6)
  soft(I[287], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[287], "Enabled", true)
  soft(I[287], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[287], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[287], "FlipbookStartRandom", true)
  soft(I[287], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[287], "LightEmission", 1)
  soft(I[287], "LightInfluence", 0)
  soft(I[287], "Rate", 0)
  soft(I[287], "Rotation", NumberRange.new(0, 360))
  soft(I[287], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.975, 0.85), NumberSequenceKeypoint.new(1, 5.1, 1.275)}))
  soft(I[287], "Speed", NumberRange.new(0, 0))
  I[287].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[287], "ZOffset", 4)
  I[287].Rate = 0
  I[287].Parent = I[283]
  I[288] = Instance.new("ParticleEmitter"); I[288].Name = "Needles"
  I[288]:SetAttribute("SimPath", "Quake3.Needles")
  soft(I[288], "Brightness", 4.5)
  soft(I[288], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[288], "Drag", 3.689)
  soft(I[288], "Enabled", true)
  soft(I[288], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[288], "LightEmission", 0.5)
  soft(I[288], "LightInfluence", 0)
  soft(I[288], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[288], "Rate", 0)
  soft(I[288], "Rotation", NumberRange.new(90, 90))
  soft(I[288], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[288], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.0625, 0.3825), NumberSequenceKeypoint.new(0.6, 0.7225, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[288], "Speed", NumberRange.new(26.339, 51.4238))
  soft(I[288], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[288].Texture = tex(assets, "sim:spark_needle")
  soft(I[288], "ZOffset", 2)
  I[288].Rate = 0
  I[288].Parent = I[282]
  I[289] = Instance.new("ParticleEmitter"); I[289].Name = "Fire"
  I[289]:SetAttribute("SimPath", "Quake3.Fire")
  soft(I[289], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[289], "Brightness", 7)
  soft(I[289], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[289], "Drag", 2.951)
  soft(I[289], "Enabled", true)
  soft(I[289], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[289], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[289], "FlipbookBlendFrames", false)
  soft(I[289], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[289], "LightInfluence", 0)
  soft(I[289], "Rate", 0)
  soft(I[289], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[289], "Rotation", NumberRange.new(0, 360))
  soft(I[289], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[289], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.68, 0), NumberSequenceKeypoint.new(0.3, 2.125, 0.595), NumberSequenceKeypoint.new(1, 0.51, 0)}))
  soft(I[289], "Speed", NumberRange.new(5.6441, 15.0509))
  I[289].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[289], "ZOffset", 1.5)
  I[289].Rate = 0
  I[289].Parent = I[282]
  I[290] = Instance.new("ParticleEmitter"); I[290].Name = "Smoke"
  I[290]:SetAttribute("SimPath", "Quake3.Smoke")
  soft(I[290], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[290], "Brightness", 3)
  soft(I[290], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[290], "Drag", 2.213)
  soft(I[290], "Enabled", true)
  soft(I[290], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[290], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[290], "FlipbookBlendFrames", false)
  soft(I[290], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[290], "LightInfluence", 0.1)
  soft(I[290], "Rate", 0)
  soft(I[290], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[290], "Rotation", NumberRange.new(0, 360))
  soft(I[290], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[290], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.85, 0), NumberSequenceKeypoint.new(1, 2.7625, 0.6375)}))
  soft(I[290], "Speed", NumberRange.new(3.7627, 9.4068))
  I[290].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[290], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[290], "ZOffset", -1)
  I[290].Rate = 0
  I[290].Parent = I[282]
  I[291] = Instance.new("Part"); I[291].Name = "Quake3Sky"
  I[291]:SetAttribute("SimPath", "Quake3Sky")
  soft(I[291], "CFrame", CFrame.new(-8.2272, 1.6, -17.75, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[291], "Size", Vector3.new(1, 1, 1))
  soft(I[291], "Transparency", 1)
  I[291].Anchored = true; I[291].CanCollide = false; I[291].CanQuery = false; I[291].CanTouch = false; I[291].CastShadow = false
  I[291].Parent = folder
  I[292] = Instance.new("Attachment"); I[292].Name = "A"
  I[292]:SetAttribute("SimPath", "Quake3Sky.A")
  soft(I[292], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[292].Parent = I[291]
  I[293] = Instance.new("ParticleEmitter"); I[293].Name = "Up"
  I[293]:SetAttribute("SimPath", "Quake3Sky.A.Up")
  soft(I[293], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[293], "Brightness", 4)
  soft(I[293], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[293], "Drag", 1.623)
  soft(I[293], "Enabled", true)
  soft(I[293], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[293], "LightEmission", 1)
  soft(I[293], "LightInfluence", 0)
  soft(I[293], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[293], "Rate", 0)
  soft(I[293], "Rotation", NumberRange.new(90, 90))
  soft(I[293], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.02, 0.4), NumberSequenceKeypoint.new(0.4, 0.6375, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[293], "Speed", NumberRange.new(21.3221, 46.4069))
  soft(I[293], "SpreadAngle", Vector2.new(40, 40))
  soft(I[293], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[293].Texture = tex(assets, "sim:spark_needle")
  soft(I[293], "ZOffset", 1)
  I[293].Rate = 0
  I[293].Parent = I[292]
  I[294] = Instance.new("ParticleEmitter"); I[294].Name = "Drops"
  I[294]:SetAttribute("SimPath", "Quake3Sky.A.Drops")
  soft(I[294], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[294], "Brightness", 9)
  soft(I[294], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[294], "Drag", 0.738)
  soft(I[294], "Enabled", true)
  soft(I[294], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[294], "LightEmission", 1)
  soft(I[294], "LightInfluence", 0)
  soft(I[294], "Rate", 0)
  soft(I[294], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[294], "Speed", NumberRange.new(10.0339, 28.8475))
  soft(I[294], "SpreadAngle", Vector2.new(65, 65))
  I[294].Texture = tex(assets, "sim:glow_soft")
  I[294].Rate = 0
  I[294].Parent = I[292]
  I[295] = Instance.new("Part"); I[295].Name = "Quake3F"
  I[295]:SetAttribute("SimPath", "Quake3F")
  soft(I[295], "CFrame", CFrame.new(-8.2272, 0.45, -17.75, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[295], "Size", Vector3.new(1.8, 0.1, 1.8))
  soft(I[295], "Transparency", 1)
  I[295].Anchored = true; I[295].CanCollide = false; I[295].CanQuery = false; I[295].CanTouch = false; I[295].CastShadow = false
  I[295].Parent = folder
  I[296] = Instance.new("Attachment"); I[296].Name = "A"
  I[296]:SetAttribute("SimPath", "Quake3F.A")
  soft(I[296], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[296].Parent = I[295]
  I[297] = Instance.new("ParticleEmitter"); I[297].Name = "Ring0"
  I[297]:SetAttribute("SimPath", "Quake3F.A.Ring0")
  soft(I[297], "Brightness", 5)
  soft(I[297], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[297], "Enabled", true)
  soft(I[297], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[297], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[297], "FlipbookBlendFrames", false)
  soft(I[297], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[297], "LightEmission", 0.2)
  soft(I[297], "LightInfluence", 0)
  soft(I[297], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[297], "Rate", 0)
  soft(I[297], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 7.5, 0)}))
  soft(I[297], "Speed", NumberRange.new(0.0074, 0.0074))
  I[297].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[297], "ZOffset", 0.3)
  I[297].Rate = 0
  I[297].Parent = I[296]
  I[298] = Instance.new("ParticleEmitter"); I[298].Name = "Race"
  I[298]:SetAttribute("SimPath", "Quake3F.Race")
  soft(I[298], "Brightness", 4)
  soft(I[298], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[298], "Drag", 3.689)
  soft(I[298], "Enabled", true)
  soft(I[298], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[298], "LightEmission", 0.6)
  soft(I[298], "LightInfluence", 0)
  soft(I[298], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[298], "Rate", 0)
  soft(I[298], "Rotation", NumberRange.new(90, 90))
  soft(I[298], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[298], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[298], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.96, 0.36), NumberSequenceKeypoint.new(0.5, 0.72, 0.24), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[298], "Speed", NumberRange.new(13.2802, 29.2164))
  soft(I[298], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[298].Texture = tex(assets, "sim:spark_needle")
  I[298].Rate = 0
  I[298].Parent = I[295]
  I[299] = Instance.new("Part"); I[299].Name = "Quake3FDust"
  I[299]:SetAttribute("SimPath", "Quake3FDust")
  soft(I[299], "CFrame", CFrame.new(-8.2272, 2.1, -17.75, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[299], "Size", Vector3.new(2.4, 0.5, 2.4))
  soft(I[299], "Transparency", 1)
  I[299].Anchored = true; I[299].CanCollide = false; I[299].CanQuery = false; I[299].CanTouch = false; I[299].CastShadow = false
  I[299].Parent = folder
  I[300] = Instance.new("ParticleEmitter"); I[300].Name = "Puffs"
  I[300]:SetAttribute("SimPath", "Quake3FDust.Puffs")
  soft(I[300], "Brightness", 4)
  soft(I[300], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[300], "Drag", 2.213)
  soft(I[300], "Enabled", true)
  soft(I[300], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[300], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[300], "FlipbookBlendFrames", false)
  soft(I[300], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[300], "LightInfluence", 0.2)
  soft(I[300], "Rate", 0)
  soft(I[300], "Rotation", NumberRange.new(0, 360))
  soft(I[300], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[300], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[300], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.42, 0.12), NumberSequenceKeypoint.new(1, 1.14, 0.24)}))
  soft(I[300], "Speed", NumberRange.new(6.1974, 12.3948))
  I[300].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[300], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[300].Rate = 0
  I[300].Parent = I[299]
  I[301] = Instance.new("Part"); I[301].Name = "Quake4"
  I[301]:SetAttribute("SimPath", "Quake4")
  soft(I[301], "CFrame", CFrame.new(8.2272, 1.6, -17.75, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[301], "Size", Vector3.new(1.36, 1.36, 1.36))
  soft(I[301], "Transparency", 1)
  soft(I[301], "Shape", Enum.PartType.Ball)
  I[301].Anchored = true; I[301].CanCollide = false; I[301].CanQuery = false; I[301].CanTouch = false; I[301].CastShadow = false
  I[301].Parent = folder
  I[302] = Instance.new("Attachment"); I[302].Name = "A"
  I[302]:SetAttribute("SimPath", "Quake4.A")
  soft(I[302], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[302].Parent = I[301]
  I[303] = Instance.new("ParticleEmitter"); I[303].Name = "Flash"
  I[303]:SetAttribute("SimPath", "Quake4.A.Flash")
  soft(I[303], "Brightness", 4)
  soft(I[303], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[303], "Enabled", true)
  soft(I[303], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[303], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[303], "FlipbookStartRandom", true)
  soft(I[303], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[303], "LightEmission", 1)
  soft(I[303], "LightInfluence", 0)
  soft(I[303], "Rate", 0)
  soft(I[303], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.125, 0), NumberSequenceKeypoint.new(1, 3.825, 0)}))
  soft(I[303], "Speed", NumberRange.new(0, 0))
  I[303].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[303], "ZOffset", 6)
  I[303].Rate = 0
  I[303].Parent = I[302]
  I[304] = Instance.new("ParticleEmitter"); I[304].Name = "Burst"
  I[304]:SetAttribute("SimPath", "Quake4.A.Burst")
  soft(I[304], "Brightness", 8)
  soft(I[304], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[304], "Enabled", true)
  soft(I[304], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[304], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[304], "FlipbookBlendFrames", false)
  soft(I[304], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[304], "LightInfluence", 0)
  soft(I[304], "Rate", 0)
  soft(I[304], "Rotation", NumberRange.new(0, 360))
  soft(I[304], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.55, 0), NumberSequenceKeypoint.new(1, 6.375, 0)}))
  soft(I[304], "Speed", NumberRange.new(0, 0))
  I[304].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[304], "ZOffset", 3)
  I[304].Rate = 0
  I[304].Parent = I[302]
  I[305] = Instance.new("ParticleEmitter"); I[305].Name = "Dark"
  I[305]:SetAttribute("SimPath", "Quake4.A.Dark")
  soft(I[305], "Brightness", 3)
  soft(I[305], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[305], "Enabled", true)
  soft(I[305], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[305], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[305], "FlipbookBlendFrames", false)
  soft(I[305], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[305], "LightInfluence", 0)
  soft(I[305], "Rate", 0)
  soft(I[305], "Rotation", NumberRange.new(0, 360))
  soft(I[305], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.4, 0), NumberSequenceKeypoint.new(1, 7.225, 0)}))
  soft(I[305], "Speed", NumberRange.new(0, 0))
  I[305].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[305], "ZOffset", 0.5)
  I[305].Rate = 0
  I[305].Parent = I[302]
  I[306] = Instance.new("ParticleEmitter"); I[306].Name = "Bolt"
  I[306]:SetAttribute("SimPath", "Quake4.A.Bolt")
  soft(I[306], "Brightness", 6)
  soft(I[306], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[306], "Enabled", true)
  soft(I[306], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[306], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[306], "FlipbookStartRandom", true)
  soft(I[306], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[306], "LightEmission", 1)
  soft(I[306], "LightInfluence", 0)
  soft(I[306], "Rate", 0)
  soft(I[306], "Rotation", NumberRange.new(0, 360))
  soft(I[306], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.975, 0.85), NumberSequenceKeypoint.new(1, 5.1, 1.275)}))
  soft(I[306], "Speed", NumberRange.new(0, 0))
  I[306].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[306], "ZOffset", 4)
  I[306].Rate = 0
  I[306].Parent = I[302]
  I[307] = Instance.new("ParticleEmitter"); I[307].Name = "Needles"
  I[307]:SetAttribute("SimPath", "Quake4.Needles")
  soft(I[307], "Brightness", 4.5)
  soft(I[307], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[307], "Drag", 3.689)
  soft(I[307], "Enabled", true)
  soft(I[307], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[307], "LightEmission", 0.5)
  soft(I[307], "LightInfluence", 0)
  soft(I[307], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[307], "Rate", 0)
  soft(I[307], "Rotation", NumberRange.new(90, 90))
  soft(I[307], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[307], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.0625, 0.3825), NumberSequenceKeypoint.new(0.6, 0.7225, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[307], "Speed", NumberRange.new(26.339, 51.4238))
  soft(I[307], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[307].Texture = tex(assets, "sim:spark_needle")
  soft(I[307], "ZOffset", 2)
  I[307].Rate = 0
  I[307].Parent = I[301]
  I[308] = Instance.new("ParticleEmitter"); I[308].Name = "Fire"
  I[308]:SetAttribute("SimPath", "Quake4.Fire")
  soft(I[308], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[308], "Brightness", 7)
  soft(I[308], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[308], "Drag", 2.951)
  soft(I[308], "Enabled", true)
  soft(I[308], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[308], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[308], "FlipbookBlendFrames", false)
  soft(I[308], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[308], "LightInfluence", 0)
  soft(I[308], "Rate", 0)
  soft(I[308], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[308], "Rotation", NumberRange.new(0, 360))
  soft(I[308], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[308], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.68, 0), NumberSequenceKeypoint.new(0.3, 2.125, 0.595), NumberSequenceKeypoint.new(1, 0.51, 0)}))
  soft(I[308], "Speed", NumberRange.new(5.6441, 15.0509))
  I[308].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[308], "ZOffset", 1.5)
  I[308].Rate = 0
  I[308].Parent = I[301]
  I[309] = Instance.new("ParticleEmitter"); I[309].Name = "Smoke"
  I[309]:SetAttribute("SimPath", "Quake4.Smoke")
  soft(I[309], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[309], "Brightness", 3)
  soft(I[309], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[309], "Drag", 2.213)
  soft(I[309], "Enabled", true)
  soft(I[309], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[309], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[309], "FlipbookBlendFrames", false)
  soft(I[309], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[309], "LightInfluence", 0.1)
  soft(I[309], "Rate", 0)
  soft(I[309], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[309], "Rotation", NumberRange.new(0, 360))
  soft(I[309], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[309], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.85, 0), NumberSequenceKeypoint.new(1, 2.7625, 0.6375)}))
  soft(I[309], "Speed", NumberRange.new(3.7627, 9.4068))
  I[309].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[309], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[309], "ZOffset", -1)
  I[309].Rate = 0
  I[309].Parent = I[301]
  I[310] = Instance.new("Part"); I[310].Name = "Quake4Sky"
  I[310]:SetAttribute("SimPath", "Quake4Sky")
  soft(I[310], "CFrame", CFrame.new(8.2272, 1.6, -17.75, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[310], "Size", Vector3.new(1, 1, 1))
  soft(I[310], "Transparency", 1)
  I[310].Anchored = true; I[310].CanCollide = false; I[310].CanQuery = false; I[310].CanTouch = false; I[310].CastShadow = false
  I[310].Parent = folder
  I[311] = Instance.new("Attachment"); I[311].Name = "A"
  I[311]:SetAttribute("SimPath", "Quake4Sky.A")
  soft(I[311], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[311].Parent = I[310]
  I[312] = Instance.new("ParticleEmitter"); I[312].Name = "Up"
  I[312]:SetAttribute("SimPath", "Quake4Sky.A.Up")
  soft(I[312], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[312], "Brightness", 4)
  soft(I[312], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[312], "Drag", 1.623)
  soft(I[312], "Enabled", true)
  soft(I[312], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[312], "LightEmission", 1)
  soft(I[312], "LightInfluence", 0)
  soft(I[312], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[312], "Rate", 0)
  soft(I[312], "Rotation", NumberRange.new(90, 90))
  soft(I[312], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.02, 0.4), NumberSequenceKeypoint.new(0.4, 0.6375, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[312], "Speed", NumberRange.new(21.3221, 46.4069))
  soft(I[312], "SpreadAngle", Vector2.new(40, 40))
  soft(I[312], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[312].Texture = tex(assets, "sim:spark_needle")
  soft(I[312], "ZOffset", 1)
  I[312].Rate = 0
  I[312].Parent = I[311]
  I[313] = Instance.new("ParticleEmitter"); I[313].Name = "Drops"
  I[313]:SetAttribute("SimPath", "Quake4Sky.A.Drops")
  soft(I[313], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[313], "Brightness", 9)
  soft(I[313], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[313], "Drag", 0.738)
  soft(I[313], "Enabled", true)
  soft(I[313], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[313], "LightEmission", 1)
  soft(I[313], "LightInfluence", 0)
  soft(I[313], "Rate", 0)
  soft(I[313], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[313], "Speed", NumberRange.new(10.0339, 28.8475))
  soft(I[313], "SpreadAngle", Vector2.new(65, 65))
  I[313].Texture = tex(assets, "sim:glow_soft")
  I[313].Rate = 0
  I[313].Parent = I[311]
  I[314] = Instance.new("Part"); I[314].Name = "Quake4F"
  I[314]:SetAttribute("SimPath", "Quake4F")
  soft(I[314], "CFrame", CFrame.new(8.2272, 0.45, -17.75, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[314], "Size", Vector3.new(1.8, 0.1, 1.8))
  soft(I[314], "Transparency", 1)
  I[314].Anchored = true; I[314].CanCollide = false; I[314].CanQuery = false; I[314].CanTouch = false; I[314].CastShadow = false
  I[314].Parent = folder
  I[315] = Instance.new("Attachment"); I[315].Name = "A"
  I[315]:SetAttribute("SimPath", "Quake4F.A")
  soft(I[315], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[315].Parent = I[314]
  I[316] = Instance.new("ParticleEmitter"); I[316].Name = "Ring0"
  I[316]:SetAttribute("SimPath", "Quake4F.A.Ring0")
  soft(I[316], "Brightness", 5)
  soft(I[316], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[316], "Enabled", true)
  soft(I[316], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[316], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[316], "FlipbookBlendFrames", false)
  soft(I[316], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[316], "LightEmission", 0.2)
  soft(I[316], "LightInfluence", 0)
  soft(I[316], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[316], "Rate", 0)
  soft(I[316], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 7.5, 0)}))
  soft(I[316], "Speed", NumberRange.new(0.0074, 0.0074))
  I[316].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[316], "ZOffset", 0.3)
  I[316].Rate = 0
  I[316].Parent = I[315]
  I[317] = Instance.new("ParticleEmitter"); I[317].Name = "Race"
  I[317]:SetAttribute("SimPath", "Quake4F.Race")
  soft(I[317], "Brightness", 4)
  soft(I[317], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[317], "Drag", 3.689)
  soft(I[317], "Enabled", true)
  soft(I[317], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[317], "LightEmission", 0.6)
  soft(I[317], "LightInfluence", 0)
  soft(I[317], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[317], "Rate", 0)
  soft(I[317], "Rotation", NumberRange.new(90, 90))
  soft(I[317], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[317], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[317], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.96, 0.36), NumberSequenceKeypoint.new(0.5, 0.72, 0.24), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[317], "Speed", NumberRange.new(13.2802, 29.2164))
  soft(I[317], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[317].Texture = tex(assets, "sim:spark_needle")
  I[317].Rate = 0
  I[317].Parent = I[314]
  I[318] = Instance.new("Part"); I[318].Name = "Quake4FDust"
  I[318]:SetAttribute("SimPath", "Quake4FDust")
  soft(I[318], "CFrame", CFrame.new(8.2272, 2.1, -17.75, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[318], "Size", Vector3.new(2.4, 0.5, 2.4))
  soft(I[318], "Transparency", 1)
  I[318].Anchored = true; I[318].CanCollide = false; I[318].CanQuery = false; I[318].CanTouch = false; I[318].CastShadow = false
  I[318].Parent = folder
  I[319] = Instance.new("ParticleEmitter"); I[319].Name = "Puffs"
  I[319]:SetAttribute("SimPath", "Quake4FDust.Puffs")
  soft(I[319], "Brightness", 4)
  soft(I[319], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[319], "Drag", 2.213)
  soft(I[319], "Enabled", true)
  soft(I[319], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[319], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[319], "FlipbookBlendFrames", false)
  soft(I[319], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[319], "LightInfluence", 0.2)
  soft(I[319], "Rate", 0)
  soft(I[319], "Rotation", NumberRange.new(0, 360))
  soft(I[319], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[319], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[319], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.42, 0.12), NumberSequenceKeypoint.new(1, 1.14, 0.24)}))
  soft(I[319], "Speed", NumberRange.new(6.1974, 12.3948))
  I[319].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[319], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[319].Rate = 0
  I[319].Parent = I[318]
  I[320] = meshPart(assets, "sim:of_gear_a"); I[320].Name = "Gear0"
  I[320]:SetAttribute("SimPath", "Gear0")
  soft(I[320], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[320], "Size", Vector3.new(2.9899, 0.4943, 2.9591))
  soft(I[320], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[320], "Material", Enum.Material.SmoothPlastic)
  soft(I[320], "Transparency", 1)
  pcall(function() I[320].DoubleSided = true end)
  I[320].Anchored = true; I[320].CanCollide = false; I[320].CanQuery = false; I[320].CanTouch = false; I[320].CastShadow = false
  I[320].Parent = folder
  I[321] = Instance.new("ParticleEmitter"); I[321].Name = "Tail"
  I[321]:SetAttribute("SimPath", "Gear0.Tail")
  soft(I[321], "Brightness", 3)
  soft(I[321], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[321], "Enabled", true)
  soft(I[321], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[321], "LightEmission", 1)
  soft(I[321], "LightInfluence", 0)
  soft(I[321], "Rate", 0)
  soft(I[321], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5992, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[321], "Speed", NumberRange.new(0, 0))
  I[321].Texture = tex(assets, "sim:glow_soft")
  I[321].Rate = 0
  I[321].Parent = I[320]
  I[322] = meshPart(assets, "sim:of_gear_a"); I[322].Name = "Gear0Glow"
  I[322]:SetAttribute("SimPath", "Gear0Glow")
  soft(I[322], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[322], "Size", Vector3.new(3.1394, 0.519, 3.107))
  soft(I[322], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[322], "Material", Enum.Material.Neon)
  soft(I[322], "Transparency", 1)
  pcall(function() I[322].DoubleSided = true end)
  I[322].Anchored = true; I[322].CanCollide = false; I[322].CanQuery = false; I[322].CanTouch = false; I[322].CastShadow = false
  I[322].Parent = folder
  I[323] = meshPart(assets, "sim:of_gear_b"); I[323].Name = "Gear1"
  I[323]:SetAttribute("SimPath", "Gear1")
  soft(I[323], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[323], "Size", Vector3.new(3.4514, 0.5187, 3.4514))
  soft(I[323], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[323], "Material", Enum.Material.SmoothPlastic)
  soft(I[323], "Transparency", 1)
  pcall(function() I[323].DoubleSided = true end)
  I[323].Anchored = true; I[323].CanCollide = false; I[323].CanQuery = false; I[323].CanTouch = false; I[323].CastShadow = false
  I[323].Parent = folder
  I[324] = Instance.new("ParticleEmitter"); I[324].Name = "Tail"
  I[324]:SetAttribute("SimPath", "Gear1.Tail")
  soft(I[324], "Brightness", 3)
  soft(I[324], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[324], "Enabled", true)
  soft(I[324], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[324], "LightEmission", 1)
  soft(I[324], "LightInfluence", 0)
  soft(I[324], "Rate", 0)
  soft(I[324], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6916, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[324], "Speed", NumberRange.new(0, 0))
  I[324].Texture = tex(assets, "sim:glow_soft")
  I[324].Rate = 0
  I[324].Parent = I[323]
  I[325] = meshPart(assets, "sim:of_gear_b"); I[325].Name = "Gear1Glow"
  I[325]:SetAttribute("SimPath", "Gear1Glow")
  soft(I[325], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[325], "Size", Vector3.new(3.624, 0.5447, 3.624))
  soft(I[325], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[325], "Material", Enum.Material.Neon)
  soft(I[325], "Transparency", 1)
  pcall(function() I[325].DoubleSided = true end)
  I[325].Anchored = true; I[325].CanCollide = false; I[325].CanQuery = false; I[325].CanTouch = false; I[325].CastShadow = false
  I[325].Parent = folder
  I[326] = meshPart(assets, "sim:of_gear_a"); I[326].Name = "Gear2"
  I[326]:SetAttribute("SimPath", "Gear2")
  soft(I[326], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[326], "Size", Vector3.new(2.7258, 0.4506, 2.6977))
  soft(I[326], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[326], "Material", Enum.Material.SmoothPlastic)
  soft(I[326], "Transparency", 1)
  pcall(function() I[326].DoubleSided = true end)
  I[326].Anchored = true; I[326].CanCollide = false; I[326].CanQuery = false; I[326].CanTouch = false; I[326].CastShadow = false
  I[326].Parent = folder
  I[327] = Instance.new("ParticleEmitter"); I[327].Name = "Tail"
  I[327]:SetAttribute("SimPath", "Gear2.Tail")
  soft(I[327], "Brightness", 3)
  soft(I[327], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[327], "Enabled", true)
  soft(I[327], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[327], "LightEmission", 1)
  soft(I[327], "LightInfluence", 0)
  soft(I[327], "Rate", 0)
  soft(I[327], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5462, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[327], "Speed", NumberRange.new(0, 0))
  I[327].Texture = tex(assets, "sim:glow_soft")
  I[327].Rate = 0
  I[327].Parent = I[326]
  I[328] = meshPart(assets, "sim:of_gear_a"); I[328].Name = "Gear2Glow"
  I[328]:SetAttribute("SimPath", "Gear2Glow")
  soft(I[328], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[328], "Size", Vector3.new(2.8621, 0.4732, 2.8325))
  soft(I[328], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[328], "Material", Enum.Material.Neon)
  soft(I[328], "Transparency", 1)
  pcall(function() I[328].DoubleSided = true end)
  I[328].Anchored = true; I[328].CanCollide = false; I[328].CanQuery = false; I[328].CanTouch = false; I[328].CastShadow = false
  I[328].Parent = folder
  I[329] = meshPart(assets, "sim:of_gear_b"); I[329].Name = "Gear3"
  I[329]:SetAttribute("SimPath", "Gear3")
  soft(I[329], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[329], "Size", Vector3.new(2.0941, 0.3147, 2.0941))
  soft(I[329], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[329], "Material", Enum.Material.SmoothPlastic)
  soft(I[329], "Transparency", 1)
  pcall(function() I[329].DoubleSided = true end)
  I[329].Anchored = true; I[329].CanCollide = false; I[329].CanQuery = false; I[329].CanTouch = false; I[329].CastShadow = false
  I[329].Parent = folder
  I[330] = Instance.new("ParticleEmitter"); I[330].Name = "Tail"
  I[330]:SetAttribute("SimPath", "Gear3.Tail")
  soft(I[330], "Brightness", 3)
  soft(I[330], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[330], "Enabled", true)
  soft(I[330], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[330], "LightEmission", 1)
  soft(I[330], "LightInfluence", 0)
  soft(I[330], "Rate", 0)
  soft(I[330], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4196, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[330], "Speed", NumberRange.new(0, 0))
  I[330].Texture = tex(assets, "sim:glow_soft")
  I[330].Rate = 0
  I[330].Parent = I[329]
  I[331] = meshPart(assets, "sim:of_gear_b"); I[331].Name = "Gear3Glow"
  I[331]:SetAttribute("SimPath", "Gear3Glow")
  soft(I[331], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[331], "Size", Vector3.new(2.1988, 0.3305, 2.1988))
  soft(I[331], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[331], "Material", Enum.Material.Neon)
  soft(I[331], "Transparency", 1)
  pcall(function() I[331].DoubleSided = true end)
  I[331].Anchored = true; I[331].CanCollide = false; I[331].CanQuery = false; I[331].CanTouch = false; I[331].CastShadow = false
  I[331].Parent = folder
  I[332] = meshPart(assets, "sim:of_gear_a"); I[332].Name = "Gear4"
  I[332]:SetAttribute("SimPath", "Gear4")
  soft(I[332], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[332], "Size", Vector3.new(3.2613, 0.5392, 3.2276))
  soft(I[332], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[332], "Material", Enum.Material.SmoothPlastic)
  soft(I[332], "Transparency", 1)
  pcall(function() I[332].DoubleSided = true end)
  I[332].Anchored = true; I[332].CanCollide = false; I[332].CanQuery = false; I[332].CanTouch = false; I[332].CastShadow = false
  I[332].Parent = folder
  I[333] = Instance.new("ParticleEmitter"); I[333].Name = "Tail"
  I[333]:SetAttribute("SimPath", "Gear4.Tail")
  soft(I[333], "Brightness", 3)
  soft(I[333], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[333], "Enabled", true)
  soft(I[333], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[333], "LightEmission", 1)
  soft(I[333], "LightInfluence", 0)
  soft(I[333], "Rate", 0)
  soft(I[333], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6535, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[333], "Speed", NumberRange.new(0, 0))
  I[333].Texture = tex(assets, "sim:glow_soft")
  I[333].Rate = 0
  I[333].Parent = I[332]
  I[334] = meshPart(assets, "sim:of_gear_a"); I[334].Name = "Gear4Glow"
  I[334]:SetAttribute("SimPath", "Gear4Glow")
  soft(I[334], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[334], "Size", Vector3.new(3.4244, 0.5661, 3.389))
  soft(I[334], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[334], "Material", Enum.Material.Neon)
  soft(I[334], "Transparency", 1)
  pcall(function() I[334].DoubleSided = true end)
  I[334].Anchored = true; I[334].CanCollide = false; I[334].CanQuery = false; I[334].CanTouch = false; I[334].CastShadow = false
  I[334].Parent = folder
  I[335] = meshPart(assets, "sim:of_gear_b"); I[335].Name = "Gear5"
  I[335]:SetAttribute("SimPath", "Gear5")
  soft(I[335], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[335], "Size", Vector3.new(2.9646, 0.4456, 2.9646))
  soft(I[335], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[335], "Material", Enum.Material.SmoothPlastic)
  soft(I[335], "Transparency", 1)
  pcall(function() I[335].DoubleSided = true end)
  I[335].Anchored = true; I[335].CanCollide = false; I[335].CanQuery = false; I[335].CanTouch = false; I[335].CastShadow = false
  I[335].Parent = folder
  I[336] = Instance.new("ParticleEmitter"); I[336].Name = "Tail"
  I[336]:SetAttribute("SimPath", "Gear5.Tail")
  soft(I[336], "Brightness", 3)
  soft(I[336], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[336], "Enabled", true)
  soft(I[336], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[336], "LightEmission", 1)
  soft(I[336], "LightInfluence", 0)
  soft(I[336], "Rate", 0)
  soft(I[336], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5941, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[336], "Speed", NumberRange.new(0, 0))
  I[336].Texture = tex(assets, "sim:glow_soft")
  I[336].Rate = 0
  I[336].Parent = I[335]
  I[337] = meshPart(assets, "sim:of_gear_b"); I[337].Name = "Gear5Glow"
  I[337]:SetAttribute("SimPath", "Gear5Glow")
  soft(I[337], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[337], "Size", Vector3.new(3.1128, 0.4678, 3.1128))
  soft(I[337], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[337], "Material", Enum.Material.Neon)
  soft(I[337], "Transparency", 1)
  pcall(function() I[337].DoubleSided = true end)
  I[337].Anchored = true; I[337].CanCollide = false; I[337].CanQuery = false; I[337].CanTouch = false; I[337].CastShadow = false
  I[337].Parent = folder
  I[338] = meshPart(assets, "sim:of_gear_a"); I[338].Name = "Gear6"
  I[338]:SetAttribute("SimPath", "Gear6")
  soft(I[338], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[338], "Size", Vector3.new(2.7307, 0.4514, 2.7025))
  soft(I[338], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[338], "Material", Enum.Material.SmoothPlastic)
  soft(I[338], "Transparency", 1)
  pcall(function() I[338].DoubleSided = true end)
  I[338].Anchored = true; I[338].CanCollide = false; I[338].CanQuery = false; I[338].CanTouch = false; I[338].CastShadow = false
  I[338].Parent = folder
  I[339] = Instance.new("ParticleEmitter"); I[339].Name = "Tail"
  I[339]:SetAttribute("SimPath", "Gear6.Tail")
  soft(I[339], "Brightness", 3)
  soft(I[339], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[339], "Enabled", true)
  soft(I[339], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[339], "LightEmission", 1)
  soft(I[339], "LightInfluence", 0)
  soft(I[339], "Rate", 0)
  soft(I[339], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5472, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[339], "Speed", NumberRange.new(0, 0))
  I[339].Texture = tex(assets, "sim:glow_soft")
  I[339].Rate = 0
  I[339].Parent = I[338]
  I[340] = meshPart(assets, "sim:of_gear_a"); I[340].Name = "Gear6Glow"
  I[340]:SetAttribute("SimPath", "Gear6Glow")
  soft(I[340], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[340], "Size", Vector3.new(2.8672, 0.474, 2.8377))
  soft(I[340], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[340], "Material", Enum.Material.Neon)
  soft(I[340], "Transparency", 1)
  pcall(function() I[340].DoubleSided = true end)
  I[340].Anchored = true; I[340].CanCollide = false; I[340].CanQuery = false; I[340].CanTouch = false; I[340].CastShadow = false
  I[340].Parent = folder
  I[341] = meshPart(assets, "sim:of_gear_b"); I[341].Name = "Gear7"
  I[341]:SetAttribute("SimPath", "Gear7")
  soft(I[341], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[341], "Size", Vector3.new(3.6167, 0.5436, 3.6167))
  soft(I[341], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[341], "Material", Enum.Material.SmoothPlastic)
  soft(I[341], "Transparency", 1)
  pcall(function() I[341].DoubleSided = true end)
  I[341].Anchored = true; I[341].CanCollide = false; I[341].CanQuery = false; I[341].CanTouch = false; I[341].CastShadow = false
  I[341].Parent = folder
  I[342] = Instance.new("ParticleEmitter"); I[342].Name = "Tail"
  I[342]:SetAttribute("SimPath", "Gear7.Tail")
  soft(I[342], "Brightness", 3)
  soft(I[342], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[342], "Enabled", true)
  soft(I[342], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[342], "LightEmission", 1)
  soft(I[342], "LightInfluence", 0)
  soft(I[342], "Rate", 0)
  soft(I[342], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7248, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[342], "Speed", NumberRange.new(0, 0))
  I[342].Texture = tex(assets, "sim:glow_soft")
  I[342].Rate = 0
  I[342].Parent = I[341]
  I[343] = meshPart(assets, "sim:of_gear_b"); I[343].Name = "Gear7Glow"
  I[343]:SetAttribute("SimPath", "Gear7Glow")
  soft(I[343], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[343], "Size", Vector3.new(3.7975, 0.5707, 3.7975))
  soft(I[343], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[343], "Material", Enum.Material.Neon)
  soft(I[343], "Transparency", 1)
  pcall(function() I[343].DoubleSided = true end)
  I[343].Anchored = true; I[343].CanCollide = false; I[343].CanQuery = false; I[343].CanTouch = false; I[343].CastShadow = false
  I[343].Parent = folder
  I[344] = meshPart(assets, "sim:of_gear_a"); I[344].Name = "Gear8"
  I[344]:SetAttribute("SimPath", "Gear8")
  soft(I[344], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[344], "Size", Vector3.new(3.6453, 0.6027, 3.6077))
  soft(I[344], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[344], "Material", Enum.Material.SmoothPlastic)
  soft(I[344], "Transparency", 1)
  pcall(function() I[344].DoubleSided = true end)
  I[344].Anchored = true; I[344].CanCollide = false; I[344].CanQuery = false; I[344].CanTouch = false; I[344].CastShadow = false
  I[344].Parent = folder
  I[345] = Instance.new("ParticleEmitter"); I[345].Name = "Tail"
  I[345]:SetAttribute("SimPath", "Gear8.Tail")
  soft(I[345], "Brightness", 3)
  soft(I[345], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[345], "Enabled", true)
  soft(I[345], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[345], "LightEmission", 1)
  soft(I[345], "LightInfluence", 0)
  soft(I[345], "Rate", 0)
  soft(I[345], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7305, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[345], "Speed", NumberRange.new(0, 0))
  I[345].Texture = tex(assets, "sim:glow_soft")
  I[345].Rate = 0
  I[345].Parent = I[344]
  I[346] = meshPart(assets, "sim:of_gear_a"); I[346].Name = "Gear8Glow"
  I[346]:SetAttribute("SimPath", "Gear8Glow")
  soft(I[346], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[346], "Size", Vector3.new(3.8276, 0.6328, 3.7881))
  soft(I[346], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[346], "Material", Enum.Material.Neon)
  soft(I[346], "Transparency", 1)
  pcall(function() I[346].DoubleSided = true end)
  I[346].Anchored = true; I[346].CanCollide = false; I[346].CanQuery = false; I[346].CanTouch = false; I[346].CastShadow = false
  I[346].Parent = folder
  I[347] = meshPart(assets, "sim:of_gear_b"); I[347].Name = "Gear9"
  I[347]:SetAttribute("SimPath", "Gear9")
  soft(I[347], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[347], "Size", Vector3.new(2.2253, 0.3344, 2.2253))
  soft(I[347], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[347], "Material", Enum.Material.SmoothPlastic)
  soft(I[347], "Transparency", 1)
  pcall(function() I[347].DoubleSided = true end)
  I[347].Anchored = true; I[347].CanCollide = false; I[347].CanQuery = false; I[347].CanTouch = false; I[347].CastShadow = false
  I[347].Parent = folder
  I[348] = Instance.new("ParticleEmitter"); I[348].Name = "Tail"
  I[348]:SetAttribute("SimPath", "Gear9.Tail")
  soft(I[348], "Brightness", 3)
  soft(I[348], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[348], "Enabled", true)
  soft(I[348], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[348], "LightEmission", 1)
  soft(I[348], "LightInfluence", 0)
  soft(I[348], "Rate", 0)
  soft(I[348], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4459, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[348], "Speed", NumberRange.new(0, 0))
  I[348].Texture = tex(assets, "sim:glow_soft")
  I[348].Rate = 0
  I[348].Parent = I[347]
  I[349] = meshPart(assets, "sim:of_gear_b"); I[349].Name = "Gear9Glow"
  I[349]:SetAttribute("SimPath", "Gear9Glow")
  soft(I[349], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[349], "Size", Vector3.new(2.3366, 0.3512, 2.3366))
  soft(I[349], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[349], "Material", Enum.Material.Neon)
  soft(I[349], "Transparency", 1)
  pcall(function() I[349].DoubleSided = true end)
  I[349].Anchored = true; I[349].CanCollide = false; I[349].CanQuery = false; I[349].CanTouch = false; I[349].CastShadow = false
  I[349].Parent = folder
  I[350] = meshPart(assets, "sim:of_gear_a"); I[350].Name = "Gear10"
  I[350]:SetAttribute("SimPath", "Gear10")
  soft(I[350], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[350], "Size", Vector3.new(2.3914, 0.3953, 2.3667))
  soft(I[350], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[350], "Material", Enum.Material.SmoothPlastic)
  soft(I[350], "Transparency", 1)
  pcall(function() I[350].DoubleSided = true end)
  I[350].Anchored = true; I[350].CanCollide = false; I[350].CanQuery = false; I[350].CanTouch = false; I[350].CastShadow = false
  I[350].Parent = folder
  I[351] = Instance.new("ParticleEmitter"); I[351].Name = "Tail"
  I[351]:SetAttribute("SimPath", "Gear10.Tail")
  soft(I[351], "Brightness", 3)
  soft(I[351], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[351], "Enabled", true)
  soft(I[351], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[351], "LightEmission", 1)
  soft(I[351], "LightInfluence", 0)
  soft(I[351], "Rate", 0)
  soft(I[351], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4792, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[351], "Speed", NumberRange.new(0, 0))
  I[351].Texture = tex(assets, "sim:glow_soft")
  I[351].Rate = 0
  I[351].Parent = I[350]
  I[352] = meshPart(assets, "sim:of_gear_a"); I[352].Name = "Gear10Glow"
  I[352]:SetAttribute("SimPath", "Gear10Glow")
  soft(I[352], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[352], "Size", Vector3.new(2.5109, 0.4151, 2.485))
  soft(I[352], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[352], "Material", Enum.Material.Neon)
  soft(I[352], "Transparency", 1)
  pcall(function() I[352].DoubleSided = true end)
  I[352].Anchored = true; I[352].CanCollide = false; I[352].CanQuery = false; I[352].CanTouch = false; I[352].CastShadow = false
  I[352].Parent = folder
  I[353] = meshPart(assets, "sim:of_gear_b"); I[353].Name = "Gear11"
  I[353]:SetAttribute("SimPath", "Gear11")
  soft(I[353], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[353], "Size", Vector3.new(2.9527, 0.4438, 2.9527))
  soft(I[353], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[353], "Material", Enum.Material.SmoothPlastic)
  soft(I[353], "Transparency", 1)
  pcall(function() I[353].DoubleSided = true end)
  I[353].Anchored = true; I[353].CanCollide = false; I[353].CanQuery = false; I[353].CanTouch = false; I[353].CastShadow = false
  I[353].Parent = folder
  I[354] = Instance.new("ParticleEmitter"); I[354].Name = "Tail"
  I[354]:SetAttribute("SimPath", "Gear11.Tail")
  soft(I[354], "Brightness", 3)
  soft(I[354], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[354], "Enabled", true)
  soft(I[354], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[354], "LightEmission", 1)
  soft(I[354], "LightInfluence", 0)
  soft(I[354], "Rate", 0)
  soft(I[354], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5917, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[354], "Speed", NumberRange.new(0, 0))
  I[354].Texture = tex(assets, "sim:glow_soft")
  I[354].Rate = 0
  I[354].Parent = I[353]
  I[355] = meshPart(assets, "sim:of_gear_b"); I[355].Name = "Gear11Glow"
  I[355]:SetAttribute("SimPath", "Gear11Glow")
  soft(I[355], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[355], "Size", Vector3.new(3.1003, 0.466, 3.1003))
  soft(I[355], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[355], "Material", Enum.Material.Neon)
  soft(I[355], "Transparency", 1)
  pcall(function() I[355].DoubleSided = true end)
  I[355].Anchored = true; I[355].CanCollide = false; I[355].CanQuery = false; I[355].CanTouch = false; I[355].CastShadow = false
  I[355].Parent = folder
  I[356] = meshPart(assets, "sim:of_gear_a"); I[356].Name = "Gear12"
  I[356]:SetAttribute("SimPath", "Gear12")
  soft(I[356], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[356], "Size", Vector3.new(3.6322, 0.6005, 3.5947))
  soft(I[356], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[356], "Material", Enum.Material.SmoothPlastic)
  soft(I[356], "Transparency", 1)
  pcall(function() I[356].DoubleSided = true end)
  I[356].Anchored = true; I[356].CanCollide = false; I[356].CanQuery = false; I[356].CanTouch = false; I[356].CastShadow = false
  I[356].Parent = folder
  I[357] = Instance.new("ParticleEmitter"); I[357].Name = "Tail"
  I[357]:SetAttribute("SimPath", "Gear12.Tail")
  soft(I[357], "Brightness", 3)
  soft(I[357], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[357], "Enabled", true)
  soft(I[357], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[357], "LightEmission", 1)
  soft(I[357], "LightInfluence", 0)
  soft(I[357], "Rate", 0)
  soft(I[357], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7279, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[357], "Speed", NumberRange.new(0, 0))
  I[357].Texture = tex(assets, "sim:glow_soft")
  I[357].Rate = 0
  I[357].Parent = I[356]
  I[358] = meshPart(assets, "sim:of_gear_a"); I[358].Name = "Gear12Glow"
  I[358]:SetAttribute("SimPath", "Gear12Glow")
  soft(I[358], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[358], "Size", Vector3.new(3.8138, 0.6305, 3.7745))
  soft(I[358], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[358], "Material", Enum.Material.Neon)
  soft(I[358], "Transparency", 1)
  pcall(function() I[358].DoubleSided = true end)
  I[358].Anchored = true; I[358].CanCollide = false; I[358].CanQuery = false; I[358].CanTouch = false; I[358].CastShadow = false
  I[358].Parent = folder
  I[359] = meshPart(assets, "sim:of_gear_b"); I[359].Name = "Gear13"
  I[359]:SetAttribute("SimPath", "Gear13")
  soft(I[359], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[359], "Size", Vector3.new(2.1188, 0.3184, 2.1188))
  soft(I[359], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[359], "Material", Enum.Material.SmoothPlastic)
  soft(I[359], "Transparency", 1)
  pcall(function() I[359].DoubleSided = true end)
  I[359].Anchored = true; I[359].CanCollide = false; I[359].CanQuery = false; I[359].CanTouch = false; I[359].CastShadow = false
  I[359].Parent = folder
  I[360] = Instance.new("ParticleEmitter"); I[360].Name = "Tail"
  I[360]:SetAttribute("SimPath", "Gear13.Tail")
  soft(I[360], "Brightness", 3)
  soft(I[360], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[360], "Enabled", true)
  soft(I[360], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[360], "LightEmission", 1)
  soft(I[360], "LightInfluence", 0)
  soft(I[360], "Rate", 0)
  soft(I[360], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4246, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[360], "Speed", NumberRange.new(0, 0))
  I[360].Texture = tex(assets, "sim:glow_soft")
  I[360].Rate = 0
  I[360].Parent = I[359]
  I[361] = meshPart(assets, "sim:of_gear_b"); I[361].Name = "Gear13Glow"
  I[361]:SetAttribute("SimPath", "Gear13Glow")
  soft(I[361], "CFrame", CFrame.new(0, 4.425, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[361], "Size", Vector3.new(2.2247, 0.3344, 2.2247))
  soft(I[361], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[361], "Material", Enum.Material.Neon)
  soft(I[361], "Transparency", 1)
  pcall(function() I[361].DoubleSided = true end)
  I[361].Anchored = true; I[361].CanCollide = false; I[361].CanQuery = false; I[361].CanTouch = false; I[361].CastShadow = false
  I[361].Parent = folder
  I[362] = meshPart(assets, "sim:of_bolt"); I[362].Name = "GearBolt0"
  I[362]:SetAttribute("SimPath", "GearBolt0")
  soft(I[362], "CFrame", CFrame.new(0.0531, 4.647, -12.8753, 0.9164, 0, 0.4002, -0.2843, -0.7039, 0.6509, 0.2817, -0.7103, -0.6451))
  soft(I[362], "Size", Vector3.new(0.5418, 0.8259, 0.6257))
  soft(I[362], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[362], "Material", Enum.Material.SmoothPlastic)
  soft(I[362], "Transparency", 1)
  pcall(function() I[362].DoubleSided = true end)
  I[362].Anchored = true; I[362].CanCollide = false; I[362].CanQuery = false; I[362].CanTouch = false; I[362].CastShadow = false
  I[362].Parent = folder
  I[363] = meshPart(assets, "sim:of_bolt"); I[363].Name = "GearBolt1"
  I[363]:SetAttribute("SimPath", "GearBolt1")
  soft(I[363], "CFrame", CFrame.new(0.0278, 4.8698, -12.7943, 0.0517, 0, -0.9987, -0.391, 0.9202, -0.0202, 0.9189, 0.3916, 0.0476))
  soft(I[363], "Size", Vector3.new(0.7383, 1.1253, 0.8525))
  soft(I[363], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[363], "Material", Enum.Material.SmoothPlastic)
  soft(I[363], "Transparency", 1)
  pcall(function() I[363].DoubleSided = true end)
  I[363].Anchored = true; I[363].CanCollide = false; I[363].CanQuery = false; I[363].CanTouch = false; I[363].CastShadow = false
  I[363].Parent = folder
  I[364] = meshPart(assets, "sim:of_bolt"); I[364].Name = "GearBolt2"
  I[364]:SetAttribute("SimPath", "GearBolt2")
  soft(I[364], "CFrame", CFrame.new(0.5227, 4.9523, -13.4831, 0.2059, 0, 0.9786, 0.738, 0.6567, -0.1553, -0.6427, 0.7541, 0.1352))
  soft(I[364], "Size", Vector3.new(0.6063, 0.9241, 0.7001))
  soft(I[364], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[364], "Material", Enum.Material.SmoothPlastic)
  soft(I[364], "Transparency", 1)
  pcall(function() I[364].DoubleSided = true end)
  I[364].Anchored = true; I[364].CanCollide = false; I[364].CanQuery = false; I[364].CanTouch = false; I[364].CastShadow = false
  I[364].Parent = folder
  I[365] = meshPart(assets, "sim:of_bolt"); I[365].Name = "GearBolt3"
  I[365]:SetAttribute("SimPath", "GearBolt3")
  soft(I[365], "CFrame", CFrame.new(0.4277, 5.0196, -12.7945, 0.6405, 0, -0.768, -0.6563, 0.5193, -0.5474, 0.3988, 0.8546, 0.3326))
  soft(I[365], "Size", Vector3.new(0.7572, 1.1542, 0.8744))
  soft(I[365], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[365], "Material", Enum.Material.SmoothPlastic)
  soft(I[365], "Transparency", 1)
  pcall(function() I[365].DoubleSided = true end)
  I[365].Anchored = true; I[365].CanCollide = false; I[365].CanQuery = false; I[365].CanTouch = false; I[365].CastShadow = false
  I[365].Parent = folder
  I[366] = meshPart(assets, "sim:of_bolt"); I[366].Name = "GearBolt4"
  I[366]:SetAttribute("SimPath", "GearBolt4")
  soft(I[366], "CFrame", CFrame.new(0.3607, 4.6713, -13.4191, 0.1178, 0, -0.993, -0.9555, -0.2723, -0.1133, -0.2704, 0.9622, -0.0321))
  soft(I[366], "Size", Vector3.new(0.4952, 0.7549, 0.5719))
  soft(I[366], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[366], "Material", Enum.Material.SmoothPlastic)
  soft(I[366], "Transparency", 1)
  pcall(function() I[366].DoubleSided = true end)
  I[366].Anchored = true; I[366].CanCollide = false; I[366].CanQuery = false; I[366].CanTouch = false; I[366].CastShadow = false
  I[366].Parent = folder
  I[367] = meshPart(assets, "sim:of_bolt"); I[367].Name = "GearBolt5"
  I[367]:SetAttribute("SimPath", "GearBolt5")
  soft(I[367], "CFrame", CFrame.new(0.1197, 4.4438, -13.3631, -0.7686, 0, -0.6397, -0.3497, -0.8373, 0.4202, -0.5356, 0.5467, 0.6436))
  soft(I[367], "Size", Vector3.new(0.4916, 0.7494, 0.5677))
  soft(I[367], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[367], "Material", Enum.Material.SmoothPlastic)
  soft(I[367], "Transparency", 1)
  pcall(function() I[367].DoubleSided = true end)
  I[367].Anchored = true; I[367].CanCollide = false; I[367].CanQuery = false; I[367].CanTouch = false; I[367].CastShadow = false
  I[367].Parent = folder
  I[368] = meshPart(assets, "sim:of_bolt"); I[368].Name = "GearBolt6"
  I[368]:SetAttribute("SimPath", "GearBolt6")
  soft(I[368], "CFrame", CFrame.new(0.1442, 4.9894, -12.9916, -0.1855, 0, -0.9827, -0.4117, -0.908, 0.0777, -0.8922, 0.419, 0.1684))
  soft(I[368], "Size", Vector3.new(0.642, 0.9786, 0.7413))
  soft(I[368], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[368], "Material", Enum.Material.SmoothPlastic)
  soft(I[368], "Transparency", 1)
  pcall(function() I[368].DoubleSided = true end)
  I[368].Anchored = true; I[368].CanCollide = false; I[368].CanQuery = false; I[368].CanTouch = false; I[368].CastShadow = false
  I[368].Parent = folder
  I[369] = meshPart(assets, "sim:of_bolt"); I[369].Name = "GearBolt7"
  I[369]:SetAttribute("SimPath", "GearBolt7")
  soft(I[369], "CFrame", CFrame.new(0.1528, 4.7048, -12.7849, -0.2672, 0, -0.9636, -0.7703, -0.6008, 0.2136, -0.579, 0.7994, 0.1605))
  soft(I[369], "Size", Vector3.new(0.4864, 0.7414, 0.5616))
  soft(I[369], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[369], "Material", Enum.Material.SmoothPlastic)
  soft(I[369], "Transparency", 1)
  pcall(function() I[369].DoubleSided = true end)
  I[369].Anchored = true; I[369].CanCollide = false; I[369].CanQuery = false; I[369].CanTouch = false; I[369].CastShadow = false
  I[369].Parent = folder
  I[370] = meshPart(assets, "sim:of_bolt"); I[370].Name = "GearBolt8"
  I[370]:SetAttribute("SimPath", "GearBolt8")
  soft(I[370], "CFrame", CFrame.new(0.1147, 4.6052, -13.1474, 0.9857, 0, 0.1683, -0.1667, 0.1395, 0.9761, -0.0235, -0.9902, 0.1375))
  soft(I[370], "Size", Vector3.new(0.5827, 0.8882, 0.6729))
  soft(I[370], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[370], "Material", Enum.Material.SmoothPlastic)
  soft(I[370], "Transparency", 1)
  pcall(function() I[370].DoubleSided = true end)
  I[370].Anchored = true; I[370].CanCollide = false; I[370].CanQuery = false; I[370].CanTouch = false; I[370].CastShadow = false
  I[370].Parent = folder
  I[371] = meshPart(assets, "sim:of_bolt"); I[371].Name = "GearBolt9"
  I[371]:SetAttribute("SimPath", "GearBolt9")
  soft(I[371], "CFrame", CFrame.new(0.4002, 4.6881, -12.5734, -0.5183, 0, 0.8552, 0.7476, 0.4857, 0.453, -0.4154, 0.8741, -0.2517))
  soft(I[371], "Size", Vector3.new(0.5717, 0.8714, 0.6602))
  soft(I[371], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[371], "Material", Enum.Material.SmoothPlastic)
  soft(I[371], "Transparency", 1)
  pcall(function() I[371].DoubleSided = true end)
  I[371].Anchored = true; I[371].CanCollide = false; I[371].CanQuery = false; I[371].CanTouch = false; I[371].CastShadow = false
  I[371].Parent = folder
  I[372] = meshPart(assets, "sim:of_bolt"); I[372].Name = "GearBolt10"
  I[372]:SetAttribute("SimPath", "GearBolt10")
  soft(I[372], "CFrame", CFrame.new(0.1703, 4.9088, -13.1857, -0.2605, 0, 0.9655, 0.7025, 0.686, 0.1895, -0.6623, 0.7276, -0.1787))
  soft(I[372], "Size", Vector3.new(0.7193, 1.0964, 0.8306))
  soft(I[372], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[372], "Material", Enum.Material.SmoothPlastic)
  soft(I[372], "Transparency", 1)
  pcall(function() I[372].DoubleSided = true end)
  I[372].Anchored = true; I[372].CanCollide = false; I[372].CanQuery = false; I[372].CanTouch = false; I[372].CastShadow = false
  I[372].Parent = folder
  I[373] = meshPart(assets, "sim:of_bolt"); I[373].Name = "GearBolt11"
  I[373]:SetAttribute("SimPath", "GearBolt11")
  soft(I[373], "CFrame", CFrame.new(-0.0788, 4.9951, -12.4871, -0.0281, 0, -0.9996, -0.9843, 0.1745, 0.0277, 0.1744, 0.9847, -0.0049))
  soft(I[373], "Size", Vector3.new(0.7753, 1.1818, 0.8953))
  soft(I[373], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[373], "Material", Enum.Material.SmoothPlastic)
  soft(I[373], "Transparency", 1)
  pcall(function() I[373].DoubleSided = true end)
  I[373].Anchored = true; I[373].CanCollide = false; I[373].CanQuery = false; I[373].CanTouch = false; I[373].CastShadow = false
  I[373].Parent = folder
  I[374] = meshPart(assets, "sim:of_bolt"); I[374].Name = "GearBolt12"
  I[374]:SetAttribute("SimPath", "GearBolt12")
  soft(I[374], "CFrame", CFrame.new(0.2324, 4.9793, -12.5241, -0.8854, 0, -0.4649, 0.274, 0.8078, -0.5219, 0.3755, -0.5894, -0.7152))
  soft(I[374], "Size", Vector3.new(0.7493, 1.1422, 0.8653))
  soft(I[374], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[374], "Material", Enum.Material.SmoothPlastic)
  soft(I[374], "Transparency", 1)
  pcall(function() I[374].DoubleSided = true end)
  I[374].Anchored = true; I[374].CanCollide = false; I[374].CanQuery = false; I[374].CanTouch = false; I[374].CastShadow = false
  I[374].Parent = folder
  I[375] = meshPart(assets, "sim:of_bolt"); I[375].Name = "GearBolt13"
  I[375]:SetAttribute("SimPath", "GearBolt13")
  soft(I[375], "CFrame", CFrame.new(-0.0274, 4.8944, -13.1778, -0.9764, 0, -0.2159, -0.2042, 0.3249, 0.9234, 0.0702, 0.9457, -0.3172))
  soft(I[375], "Size", Vector3.new(0.7363, 1.1223, 0.8502))
  soft(I[375], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[375], "Material", Enum.Material.SmoothPlastic)
  soft(I[375], "Transparency", 1)
  pcall(function() I[375].DoubleSided = true end)
  I[375].Anchored = true; I[375].CanCollide = false; I[375].CanQuery = false; I[375].CanTouch = false; I[375].CastShadow = false
  I[375].Parent = folder
  I[376] = Instance.new("Part"); I[376].Name = "Lamp"
  I[376]:SetAttribute("SimPath", "Lamp")
  soft(I[376], "CFrame", CFrame.new(0, 9, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[376], "Size", Vector3.new(1, 1, 1))
  soft(I[376], "Transparency", 1)
  I[376].Anchored = true; I[376].CanCollide = false; I[376].CanQuery = false; I[376].CanTouch = false; I[376].CastShadow = false
  I[376].Parent = folder
  I[377] = Instance.new("PointLight"); I[377].Name = "L"
  I[377]:SetAttribute("SimPath", "Lamp.L")
  soft(I[377], "Brightness", 0)
  soft(I[377], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[377], "Enabled", true)
  soft(I[377], "Range", 60)
  I[377].Parent = I[376]
  I[378] = Instance.new("Part"); I[378].Name = "Late0"
  I[378]:SetAttribute("SimPath", "Late0")
  soft(I[378], "CFrame", CFrame.new(0, 1.2, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[378], "Size", Vector3.new(9, 2.4, 9))
  soft(I[378], "Transparency", 1)
  I[378].Anchored = true; I[378].CanCollide = false; I[378].CanQuery = false; I[378].CanTouch = false; I[378].CastShadow = false
  I[378].Parent = folder
  I[379] = Instance.new("ParticleEmitter"); I[379].Name = "Mote"
  I[379]:SetAttribute("SimPath", "Late0.Mote")
  soft(I[379], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[379], "Brightness", 6)
  soft(I[379], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[379], "Drag", 0.6)
  soft(I[379], "Enabled", true)
  soft(I[379], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[379], "LightEmission", 1)
  soft(I[379], "LightInfluence", 0)
  soft(I[379], "Rate", 0)
  soft(I[379], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[379], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.21, 0.08), NumberSequenceKeypoint.new(0.7, 0.15, 0.06), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[379], "Speed", NumberRange.new(0.4, 1.6))
  I[379].Texture = tex(assets, "sim:glow_soft")
  I[379].Rate = 0
  I[379].Parent = I[378]
  I[380] = Instance.new("ParticleEmitter"); I[380].Name = "Wink"
  I[380]:SetAttribute("SimPath", "Late0.Wink")
  soft(I[380], "Brightness", 4)
  soft(I[380], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[380], "Enabled", true)
  soft(I[380], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[380], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[380], "FlipbookStartRandom", true)
  soft(I[380], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[380], "LightEmission", 0.9)
  soft(I[380], "LightInfluence", 0)
  soft(I[380], "Rate", 0)
  soft(I[380], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[380], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[380], "Speed", NumberRange.new(0.1, 0.1))
  I[380].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[380], "ZOffset", 2)
  I[380].Rate = 0
  I[380].Parent = I[378]
  I[381] = Instance.new("Part"); I[381].Name = "Late0Floor"
  I[381]:SetAttribute("SimPath", "Late0Floor")
  soft(I[381], "CFrame", CFrame.new(0, 0.4, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[381], "Size", Vector3.new(1, 1, 1))
  soft(I[381], "Transparency", 1)
  I[381].Anchored = true; I[381].CanCollide = false; I[381].CanQuery = false; I[381].CanTouch = false; I[381].CastShadow = false
  I[381].Parent = folder
  I[382] = Instance.new("Attachment"); I[382].Name = "A"
  I[382]:SetAttribute("SimPath", "Late0Floor.A")
  soft(I[382], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[382].Parent = I[381]
  I[383] = Instance.new("ParticleEmitter"); I[383].Name = "Ring"
  I[383]:SetAttribute("SimPath", "Late0Floor.A.Ring")
  soft(I[383], "Brightness", 4)
  soft(I[383], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[383], "Enabled", true)
  soft(I[383], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[383], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[383], "FlipbookBlendFrames", false)
  soft(I[383], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[383], "LightEmission", 0.4)
  soft(I[383], "LightInfluence", 0)
  soft(I[383], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[383], "Rate", 0)
  soft(I[383], "Rotation", NumberRange.new(0, 360))
  soft(I[383], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(0.4, 8.5, 0), NumberSequenceKeypoint.new(1, 12, 0)}))
  soft(I[383], "Speed", NumberRange.new(0.01, 0.01))
  I[383].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[383], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[383].Rate = 0
  I[383].Parent = I[382]
  I[384] = Instance.new("ParticleEmitter"); I[384].Name = "Pool"
  I[384]:SetAttribute("SimPath", "Late0Floor.A.Pool")
  soft(I[384], "Brightness", 2)
  soft(I[384], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[384], "Enabled", true)
  soft(I[384], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[384], "LightEmission", 0.8)
  soft(I[384], "LightInfluence", 0)
  soft(I[384], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[384], "Rate", 0)
  soft(I[384], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6, 0), NumberSequenceKeypoint.new(1, 8.5, 0)}))
  soft(I[384], "Speed", NumberRange.new(0.01, 0.01))
  I[384].Texture = tex(assets, "sim:glow_falloff")
  soft(I[384], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[384].Rate = 0
  I[384].Parent = I[382]
  I[385] = Instance.new("Part"); I[385].Name = "Late1"
  I[385]:SetAttribute("SimPath", "Late1")
  soft(I[385], "CFrame", CFrame.new(0, 1.2, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[385], "Size", Vector3.new(9, 2.4, 9))
  soft(I[385], "Transparency", 1)
  I[385].Anchored = true; I[385].CanCollide = false; I[385].CanQuery = false; I[385].CanTouch = false; I[385].CastShadow = false
  I[385].Parent = folder
  I[386] = Instance.new("ParticleEmitter"); I[386].Name = "Mote"
  I[386]:SetAttribute("SimPath", "Late1.Mote")
  soft(I[386], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[386], "Brightness", 6)
  soft(I[386], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[386], "Drag", 0.6)
  soft(I[386], "Enabled", true)
  soft(I[386], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[386], "LightEmission", 1)
  soft(I[386], "LightInfluence", 0)
  soft(I[386], "Rate", 0)
  soft(I[386], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[386], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.21, 0.08), NumberSequenceKeypoint.new(0.7, 0.15, 0.06), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[386], "Speed", NumberRange.new(0.4, 1.6))
  I[386].Texture = tex(assets, "sim:glow_soft")
  I[386].Rate = 0
  I[386].Parent = I[385]
  I[387] = Instance.new("ParticleEmitter"); I[387].Name = "Wink"
  I[387]:SetAttribute("SimPath", "Late1.Wink")
  soft(I[387], "Brightness", 4)
  soft(I[387], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[387], "Enabled", true)
  soft(I[387], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[387], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[387], "FlipbookStartRandom", true)
  soft(I[387], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[387], "LightEmission", 0.9)
  soft(I[387], "LightInfluence", 0)
  soft(I[387], "Rate", 0)
  soft(I[387], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[387], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[387], "Speed", NumberRange.new(0.1, 0.1))
  I[387].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[387], "ZOffset", 2)
  I[387].Rate = 0
  I[387].Parent = I[385]
  I[388] = Instance.new("Part"); I[388].Name = "Late1Floor"
  I[388]:SetAttribute("SimPath", "Late1Floor")
  soft(I[388], "CFrame", CFrame.new(0, 0.4, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[388], "Size", Vector3.new(1, 1, 1))
  soft(I[388], "Transparency", 1)
  I[388].Anchored = true; I[388].CanCollide = false; I[388].CanQuery = false; I[388].CanTouch = false; I[388].CastShadow = false
  I[388].Parent = folder
  I[389] = Instance.new("Attachment"); I[389].Name = "A"
  I[389]:SetAttribute("SimPath", "Late1Floor.A")
  soft(I[389], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[389].Parent = I[388]
  I[390] = Instance.new("ParticleEmitter"); I[390].Name = "Ring"
  I[390]:SetAttribute("SimPath", "Late1Floor.A.Ring")
  soft(I[390], "Brightness", 4)
  soft(I[390], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[390], "Enabled", true)
  soft(I[390], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[390], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[390], "FlipbookBlendFrames", false)
  soft(I[390], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[390], "LightEmission", 0.4)
  soft(I[390], "LightInfluence", 0)
  soft(I[390], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[390], "Rate", 0)
  soft(I[390], "Rotation", NumberRange.new(0, 360))
  soft(I[390], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(0.4, 8.5, 0), NumberSequenceKeypoint.new(1, 12, 0)}))
  soft(I[390], "Speed", NumberRange.new(0.01, 0.01))
  I[390].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[390], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[390].Rate = 0
  I[390].Parent = I[389]
  I[391] = Instance.new("ParticleEmitter"); I[391].Name = "Pool"
  I[391]:SetAttribute("SimPath", "Late1Floor.A.Pool")
  soft(I[391], "Brightness", 2)
  soft(I[391], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[391], "Enabled", true)
  soft(I[391], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[391], "LightEmission", 0.8)
  soft(I[391], "LightInfluence", 0)
  soft(I[391], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[391], "Rate", 0)
  soft(I[391], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6, 0), NumberSequenceKeypoint.new(1, 8.5, 0)}))
  soft(I[391], "Speed", NumberRange.new(0.01, 0.01))
  I[391].Texture = tex(assets, "sim:glow_falloff")
  soft(I[391], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[391].Rate = 0
  I[391].Parent = I[389]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Planet0.T0" then I[18].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Planet0.T1" then I[18].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Planet1.T0" then I[26].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Planet1.T1" then I[26].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Planet2.T0" then I[34].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Planet2.T1" then I[34].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Tear0.T0" then I[63].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Tear0.T1" then I[63].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Tear1.T0" then I[67].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Tear1.T1" then I[67].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Tear2.T0" then I[71].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Tear2.T1" then I[71].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Tear3.T0" then I[75].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Tear3.T1" then I[75].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Tear4.T0" then I[79].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Tear4.T1" then I[79].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Tear5.T0" then I[83].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Tear5.T1" then I[83].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[193].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[193].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[194].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[194].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[195].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[195].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T0" then I[204].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T1" then I[204].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T0" then I[208].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T1" then I[208].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T0" then I[212].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T1" then I[212].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T0" then I[216].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T1" then I[216].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist4.T0" then I[220].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist4.T1" then I[220].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist5.T0" then I[224].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist5.T1" then I[224].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(31, 13.5, 20), Vector3.new(-1, 10.5, -8.5)); cam.FieldOfView = 62 end
  task.delay(0.0000, function() local x = find(h, "Grade"); TweenService:Create(x, TweenInfo.new(0.9571, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Contrast = 0.12}):Play() end)
  task.delay(0.1109, function() local x = find(h, "Sky0"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.1109, function() local x = find(h, "Sky0"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.8197, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(38, 0.05, 38)}):Play() end)
  task.delay(0.1109, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1901); local ang = math.rad(44.187 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1901 then c:Disconnect() end end) end)
  task.delay(0.1869, function() local x = find(h, "Dial0"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.1869, function() local x = find(h, "Dial0"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.797, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(13, 0.05, 13)}):Play() end)
  task.delay(0.1869, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1883); local ang = math.rad(31.864 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1883 then c:Disconnect() end end) end)
  task.delay(0.3752, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1724); local ang = math.rad(48.724 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1724 then c:Disconnect() end end) end)
  task.delay(0.3752, function() local x = find(h, "Sky1"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.3752, function() local x = find(h, "Sky1"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.7532, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(27.36, 0.05, 27.36)}):Play() end)
  task.delay(0.3752, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1724); local ang = math.rad(-121.81 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1724 then c:Disconnect() end end) end)
  task.delay(0.4467, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1634); local ang = math.rad(36.72 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1634 then c:Disconnect() end end) end)
  task.delay(0.4467, function() local x = find(h, "Dial1"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.4467, function() local x = find(h, "Dial1"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.7485, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(9.36, 0.05, 9.36)}):Play() end)
  task.delay(0.4467, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1634); local ang = math.rad(-91.799 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1634 then c:Disconnect() end end) end)
  task.delay(0.4924, function() local x = find(h, "Ring0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.4924, function() local x = find(h, "Ring0"); TweenService:Create(x, TweenInfo.new(0.556, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(22, 1, 22)}):Play() end)
  task.delay(0.4924, function() local x = find(h, "Ring0"); TweenService:Create(x, TweenInfo.new(0.7745, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 17, -9, 0.6157, -0.788, 0, 0.0138, 0.0107, -0.9998, 0.7879, 0.6156, 0.0175) or CFrame.new(0, 17, -9, 0.6157, -0.788, 0, 0.0138, 0.0107, -0.9998, 0.7879, 0.6156, 0.0175)}):Play() end)
  task.delay(0.4924, function() local x = find(h, "Ring0Glow"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(0.4924, function() local x = find(h, "Ring0Glow"); TweenService:Create(x, TweenInfo.new(0.556, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(22.33, 0.35, 22.33)}):Play() end)
  task.delay(0.4924, function() local x = find(h, "Ring0Glow"); TweenService:Create(x, TweenInfo.new(0.7745, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 17, -9, 0.6157, -0.788, 0, 0.0138, 0.0107, -0.9998, 0.7879, 0.6156, 0.0175) or CFrame.new(0, 17, -9, 0.6157, -0.788, 0, 0.0138, 0.0107, -0.9998, 0.7879, 0.6156, 0.0175)}):Play() end)
  task.delay(0.4924, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Rate = 97.88 end)
  task.delay(0.4924, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = true task.delay(1.4575, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.6101, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1343); local ang = math.rad(62.547 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1343 then c:Disconnect() end end) end)
  task.delay(0.6101, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1343); local ang = math.rad(-156.366 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1343 then c:Disconnect() end end) end)
  task.delay(0.6101, function() local x = find(h, "Sky2"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.6101, function() local x = find(h, "Sky2"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.7735, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(13.68, 0.05, 13.68)}):Play() end)
  task.delay(0.6101, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1343); local ang = math.rad(312.733 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1343 then c:Disconnect() end end) end)
  task.delay(0.6479, function() local x = find(h, "Planet0.H.Head"); if not x then return end; x.Rate = 30 end)
  task.delay(0.6479, function() local x = find(h, "Planet0.H.Head"); if not x then return end; x.Enabled = true task.delay(0.619, function() local x = find(h, "Planet0.H.Head"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.6479, function() local x = find(h, "Planet0"); local P = {Vector3.new(11, 17, -9), Vector3.new(10.94, 17.468, -7.95), Vector3.new(10.76, 17.93, -6.911), Vector3.new(10.462, 18.383, -5.895), Vector3.new(10.049, 18.82, -4.913), Vector3.new(9.526, 19.237, -3.975), Vector3.new(8.899, 19.63, -3.093), Vector3.new(8.175, 19.994, -2.276), Vector3.new(7.36, 20.325, -1.532), Vector3.new(6.466, 20.62, -0.87), Vector3.new(5.5, 20.875, -0.297), Vector3.new(4.474, 21.087, 0.18), Vector3.new(3.399, 21.255, 0.557), Vector3.new(2.287, 21.376, 0.829), Vector3.new(1.15, 21.45, 0.994), Vector3.new(0, 21.474, 1.049), Vector3.new(-1.15, 21.45, 0.994), Vector3.new(-2.287, 21.376, 0.829), Vector3.new(-3.399, 21.255, 0.557), Vector3.new(-4.474, 21.087, 0.18), Vector3.new(-5.5, 20.875, -0.297), Vector3.new(-6.466, 20.62, -0.87), Vector3.new(-7.36, 20.325, -1.532), Vector3.new(-8.175, 19.994, -2.276), Vector3.new(-8.899, 19.63, -3.093), Vector3.new(-9.526, 19.237, -3.975), Vector3.new(-10.049, 18.82, -4.913), Vector3.new(-10.462, 18.383, -5.895), Vector3.new(-10.76, 17.93, -6.911), Vector3.new(-10.94, 17.468, -7.95), Vector3.new(-11, 17, -9), Vector3.new(-10.94, 16.532, -10.05), Vector3.new(-10.76, 16.07, -11.089), Vector3.new(-10.462, 15.617, -12.105)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.619, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6479, function() local x = find(h, "Planet0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.6479, function() local x = find(h, "Ring1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6479, function() local x = find(h, "Ring1"); TweenService:Create(x, TweenInfo.new(0.5588, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(17.2, 1, 17.2)}):Play() end)
  task.delay(0.6479, function() local x = find(h, "Ring1"); TweenService:Create(x, TweenInfo.new(0.619, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 17, -9, 0.8829, 0.4695, 0, 0.1984, -0.3731, 0.9063, 0.4255, -0.8002, -0.4226) or CFrame.new(0, 17, -9, 0.8829, 0.4695, 0, 0.1984, -0.3731, 0.9063, 0.4255, -0.8002, -0.4226)}):Play() end)
  task.delay(0.6479, function() local x = find(h, "Ring1Glow"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(0.6479, function() local x = find(h, "Ring1Glow"); TweenService:Create(x, TweenInfo.new(0.5588, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(17.458, 0.35, 17.458)}):Play() end)
  task.delay(0.6479, function() local x = find(h, "Ring1Glow"); TweenService:Create(x, TweenInfo.new(0.619, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 17, -9, 0.8829, 0.4695, 0, 0.1984, -0.3731, 0.9063, 0.4255, -0.8002, -0.4226) or CFrame.new(0, 17, -9, 0.8829, 0.4695, 0, 0.1984, -0.3731, 0.9063, 0.4255, -0.8002, -0.4226)}):Play() end)
  task.delay(0.6479, function() local x = find(h, "Planet1.H.Head"); if not x then return end; x.Rate = 30 end)
  task.delay(0.6479, function() local x = find(h, "Planet1.H.Head"); if not x then return end; x.Enabled = true task.delay(0.619, function() local x = find(h, "Planet1.H.Head"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.6479, function() local x = find(h, "Planet1"); local P = {Vector3.new(-1.493, 12.765, -1.665), Vector3.new(-2.37, 12.867, -1.841), Vector3.new(-3.222, 13.013, -2.095), Vector3.new(-4.037, 13.203, -2.424), Vector3.new(-4.809, 13.435, -2.825), Vector3.new(-5.528, 13.706, -3.295), Vector3.new(-6.186, 14.013, -3.826), Vector3.new(-6.777, 14.353, -4.415), Vector3.new(-7.293, 14.721, -5.053), Vector3.new(-7.73, 15.115, -5.735), Vector3.new(-8.081, 15.529, -6.453), Vector3.new(-8.345, 15.96, -7.198), Vector3.new(-8.516, 16.402, -7.963), Vector3.new(-8.595, 16.85, -8.74), Vector3.new(-8.579, 17.3, -9.52), Vector3.new(-8.469, 17.747, -10.293), Vector3.new(-8.267, 18.185, -11.053), Vector3.new(-7.974, 18.611, -11.79), Vector3.new(-7.593, 19.019, -12.497), Vector3.new(-7.13, 19.405, -13.165), Vector3.new(-6.588, 19.764, -13.787), Vector3.new(-5.974, 20.093, -14.358), Vector3.new(-5.295, 20.388, -14.869), Vector3.new(-4.557, 20.647, -15.316), Vector3.new(-3.77, 20.865, -15.694), Vector3.new(-2.941, 21.041, -15.999), Vector3.new(-2.081, 21.172, -16.227), Vector3.new(-1.197, 21.258, -16.375), Vector3.new(-0.3, 21.297, -16.443), Vector3.new(0.6, 21.29, -16.43), Vector3.new(1.493, 21.235, -16.335), Vector3.new(2.37, 21.133, -16.159), Vector3.new(3.222, 20.987, -15.905), Vector3.new(4.037, 20.797, -15.576)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.619, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6479, function() local x = find(h, "Planet1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.6479, function() local x = find(h, "Planet2.H.Head"); if not x then return end; x.Rate = 30 end)
  task.delay(0.6479, function() local x = find(h, "Planet2.H.Head"); if not x then return end; x.Enabled = true task.delay(0.619, function() local x = find(h, "Planet2.H.Head"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.6479, function() local x = find(h, "Planet2"); local P = {Vector3.new(-5.826, 15.376, -10.363), Vector3.new(-5.573, 14.918, -10.747), Vector3.new(-5.258, 14.483, -11.112), Vector3.new(-4.886, 14.076, -11.454), Vector3.new(-4.46, 13.701, -11.768), Vector3.new(-3.985, 13.362, -12.053), Vector3.new(-3.467, 13.063, -12.304), Vector3.new(-2.911, 12.806, -12.519), Vector3.new(-2.323, 12.596, -12.695), Vector3.new(-1.709, 12.435, -12.831), Vector3.new(-1.077, 12.323, -12.925), Vector3.new(-0.432, 12.262, -12.976), Vector3.new(0.216, 12.253, -12.983), Vector3.new(0.863, 12.297, -12.946), Vector3.new(1.5, 12.392, -12.867), Vector3.new(2.121, 12.537, -12.745), Vector3.new(2.718, 12.731, -12.582), Vector3.new(3.285, 12.972, -12.38), Vector3.new(3.817, 13.257, -12.14), Vector3.new(4.307, 13.584, -11.867), Vector3.new(4.749, 13.947, -11.562), Vector3.new(5.14, 14.344, -11.229), Vector3.new(5.474, 14.77, -10.871), Vector3.new(5.749, 15.221, -10.493), Vector3.new(5.96, 15.691, -10.098), Vector3.new(6.106, 16.175, -9.692), Vector3.new(6.185, 16.669, -9.278), Vector3.new(6.196, 17.166, -8.861), Vector3.new(6.14, 17.661, -8.445), Vector3.new(6.016, 18.149, -8.036), Vector3.new(5.826, 18.624, -7.637), Vector3.new(5.573, 19.082, -7.253), Vector3.new(5.258, 19.517, -6.888), Vector3.new(4.886, 19.924, -6.546)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.619, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6479, function() local x = find(h, "Planet2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.6660, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1321); local ang = math.rad(45.42 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1321 then c:Disconnect() end end) end)
  task.delay(0.6660, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1321); local ang = math.rad(-113.55 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1321 then c:Disconnect() end end) end)
  task.delay(0.6660, function() local x = find(h, "Dial2"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.6660, function() local x = find(h, "Dial2"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.8004, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.68, 0.05, 4.68)}):Play() end)
  task.delay(0.6660, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1321); local ang = math.rad(227.101 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1321 then c:Disconnect() end end) end)
  task.delay(0.7799, function() local x = find(h, "Ring2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7799, function() local x = find(h, "Ring2"); TweenService:Create(x, TweenInfo.new(0.6171, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(12.4, 1, 12.4)}):Play() end)
  task.delay(0.7799, function() local x = find(h, "Ring2"); TweenService:Create(x, TweenInfo.new(0.487, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 17, -9, 0.4695, -0.8829, 0, -0.8529, -0.4535, -0.2588, 0.2285, 0.1215, -0.9659) or CFrame.new(0, 17, -9, 0.4695, -0.8829, 0, -0.8529, -0.4535, -0.2588, 0.2285, 0.1215, -0.9659)}):Play() end)
  task.delay(0.7799, function() local x = find(h, "Ring2Glow"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(0.7799, function() local x = find(h, "Ring2Glow"); TweenService:Create(x, TweenInfo.new(0.6171, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(12.586, 0.35, 12.586)}):Play() end)
  task.delay(0.7799, function() local x = find(h, "Ring2Glow"); TweenService:Create(x, TweenInfo.new(0.487, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 17, -9, 0.4695, -0.8829, 0, -0.8529, -0.4535, -0.2588, 0.2285, 0.1215, -0.9659) or CFrame.new(0, 17, -9, 0.4695, -0.8829, 0, -0.8529, -0.4535, -0.2588, 0.2285, 0.1215, -0.9659)}):Play() end)
  task.delay(0.7981, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1324); local ang = math.rad(63.444 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1324 then c:Disconnect() end end) end)
  task.delay(0.7981, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1324); local ang = math.rad(-158.61 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1324 then c:Disconnect() end end) end)
  task.delay(0.7981, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1324); local ang = math.rad(317.221 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1324 then c:Disconnect() end end) end)
  task.delay(0.8515, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1325); local ang = math.rad(45.283 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1325 then c:Disconnect() end end) end)
  task.delay(0.8515, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1325); local ang = math.rad(-113.208 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1325 then c:Disconnect() end end) end)
  task.delay(0.8515, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1325); local ang = math.rad(226.415 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1325 then c:Disconnect() end end) end)
  task.delay(0.9839, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1444); local ang = math.rad(58.172 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1444 then c:Disconnect() end end) end)
  task.delay(0.9839, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1444); local ang = math.rad(-145.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1444 then c:Disconnect() end end) end)
  task.delay(0.9839, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1444); local ang = math.rad(290.859 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1444 then c:Disconnect() end end) end)
  task.delay(1.0391, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1561); local ang = math.rad(38.437 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1561 then c:Disconnect() end end) end)
  task.delay(1.0391, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1561); local ang = math.rad(-96.092 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1561 then c:Disconnect() end end) end)
  task.delay(1.0391, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1561); local ang = math.rad(192.184 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1561 then c:Disconnect() end end) end)
  task.delay(1.1952, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1883); local ang = math.rad(44.61 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1883 then c:Disconnect() end end) end)
  task.delay(1.1952, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1883); local ang = math.rad(-111.524 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1883 then c:Disconnect() end end) end)
  task.delay(1.1952, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1883); local ang = math.rad(223.048 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1883 then c:Disconnect() end end) end)
  task.delay(1.2670, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1994); local ang = math.rad(30.09 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1994 then c:Disconnect() end end) end)
  task.delay(1.2670, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1994); local ang = math.rad(-75.226 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1994 then c:Disconnect() end end) end)
  task.delay(1.2670, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1994); local ang = math.rad(150.451 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1994 then c:Disconnect() end end) end)
  task.delay(1.2670, function() local x = find(h, "Planet0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.2670, function() local x = find(h, "Planet1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.2670, function() local x = find(h, "Planet2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.2670, function() local x = find(h, "Stop.A.Glint"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2670, function() local x = find(h, "Hush.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3436, function() local x = find(h, "Anvil"); if not x then return end; x.Transparency = 0.12 end)
  task.delay(1.3436, function() local x = find(h, "Anvil"); TweenService:Create(x, TweenInfo.new(0.5818, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.8625, 2.0125, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.8625, 2.0125, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.3436, function() local x = find(h, "AnvilSkin"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(1.3436, function() local x = find(h, "AnvilSkin"); TweenService:Create(x, TweenInfo.new(0.5818, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.8625, 2.0125, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.8625, 2.0125, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.3835, function() local x = find(h, "AnvilRise.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3835, function() local x = find(h, "AnvilRise.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4664, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.2156); local ang = math.rad(38.961 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.2156 then c:Disconnect() end end) end)
  task.delay(1.4664, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.2156); local ang = math.rad(-97.403 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.2156 then c:Disconnect() end end) end)
  task.delay(1.4664, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.2156); local ang = math.rad(194.805 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.2156 then c:Disconnect() end end) end)
  task.delay(1.4664, function() local x = find(h, "Hush.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4664, function() local x = find(h, "AnvilRiseDust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.5090, function() local x = find(h, "House"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.5090, function() local x = find(h, "House"); TweenService:Create(x, TweenInfo.new(0.441, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 33, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 33, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5090, function() local x = find(h, "HouseGlow"); if not x then return end; x.Transparency = 0.93 end)
  task.delay(1.5090, function() local x = find(h, "HouseGlow"); TweenService:Create(x, TweenInfo.new(0.441, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 33, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 33, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5521, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.2147); local ang = math.rad(27.946 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.2147 then c:Disconnect() end end) end)
  task.delay(1.5521, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.2147); local ang = math.rad(-69.865 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.2147 then c:Disconnect() end end) end)
  task.delay(1.5521, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.2147); local ang = math.rad(139.73 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.2147 then c:Disconnect() end end) end)
  task.delay(1.7668, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1954); local ang = math.rad(42.989 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1954 then c:Disconnect() end end) end)
  task.delay(1.7668, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1954); local ang = math.rad(-107.472 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1954 then c:Disconnect() end end) end)
  task.delay(1.7668, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1954); local ang = math.rad(214.944 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1954 then c:Disconnect() end end) end)
  task.delay(1.8482, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.185); local ang = math.rad(32.432 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.185 then c:Disconnect() end end) end)
  task.delay(1.8482, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.185); local ang = math.rad(-81.081 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.185 then c:Disconnect() end end) end)
  task.delay(1.8482, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.185); local ang = math.rad(162.162 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.185 then c:Disconnect() end end) end)
  task.delay(1.9501, function() local x = find(h, "House"); TweenService:Create(x, TweenInfo.new(0.5591, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 17.361, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 17.361, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.9501, function() local x = find(h, "HouseGlow"); TweenService:Create(x, TweenInfo.new(0.5591, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 17.361, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 17.361, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.9501, function() local x = find(h, "House.A.Flame"); if not x then return end; x.Rate = 90.35 end)
  task.delay(1.9501, function() local x = find(h, "House.A.Flame"); if not x then return end; x.Enabled = true task.delay(0.5591, function() local x = find(h, "House.A.Flame"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.9863, function() local x = find(h, "Tear0"); local P = {Vector3.new(4.6, 34, -13), Vector3.new(4.14, 18, -13), Vector3.new(3.2199999999999998, 5, -13)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.5229, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9863, function() local x = find(h, "Tear0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.9863, function() local x = find(h, "Tear1"); local P = {Vector3.new(2.3000000000000003, 34, -9.016283142591583), Vector3.new(2.0700000000000003, 18, -9.016283142591583), Vector3.new(1.61, 5, -10.211398199814107)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.5229, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9863, function() local x = find(h, "Tear1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.9863, function() local x = find(h, "Tear2"); local P = {Vector3.new(-2.299999999999999, 34, -9.016283142591583), Vector3.new(-2.069999999999999, 18, -9.016283142591583), Vector3.new(-1.6099999999999992, 5, -10.211398199814107)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.5229, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9863, function() local x = find(h, "Tear2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.9863, function() local x = find(h, "Tear3"); local P = {Vector3.new(-4.6, 34, -13), Vector3.new(-4.14, 18, -13), Vector3.new(-3.2199999999999998, 5, -13)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.5229, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9863, function() local x = find(h, "Tear3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.9863, function() local x = find(h, "Tear4"); local P = {Vector3.new(-2.300000000000002, 34, -16.983716857408417), Vector3.new(-2.070000000000002, 18, -16.983716857408417), Vector3.new(-1.6100000000000014, 5, -15.788601800185893)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.5229, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9863, function() local x = find(h, "Tear4.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.9863, function() local x = find(h, "Tear5"); local P = {Vector3.new(2.3000000000000003, 34, -16.983716857408417), Vector3.new(2.0700000000000003, 18, -16.983716857408417), Vector3.new(1.61, 5, -15.788601800185893)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.5229, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9863, function() local x = find(h, "Tear5.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.0333, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1691); local ang = math.rad(49.675 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1691 then c:Disconnect() end end) end)
  task.delay(2.0333, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1691); local ang = math.rad(-124.187 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1691 then c:Disconnect() end end) end)
  task.delay(2.0333, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1691); local ang = math.rad(248.374 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1691 then c:Disconnect() end end) end)
  task.delay(2.1020, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1663); local ang = math.rad(36.079 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1663 then c:Disconnect() end end) end)
  task.delay(2.1020, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1663); local ang = math.rad(-90.198 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1663 then c:Disconnect() end end) end)
  task.delay(2.1020, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1663); local ang = math.rad(180.397 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1663 then c:Disconnect() end end) end)
  task.delay(2.2683, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1647); local ang = math.rad(51.002 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1647 then c:Disconnect() end end) end)
  task.delay(2.2683, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1647); local ang = math.rad(-127.505 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1647 then c:Disconnect() end end) end)
  task.delay(2.2683, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1647); local ang = math.rad(255.009 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1647 then c:Disconnect() end end) end)
  task.delay(2.3340, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1644); local ang = math.rad(36.496 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1644 then c:Disconnect() end end) end)
  task.delay(2.3340, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1644); local ang = math.rad(-91.241 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1644 then c:Disconnect() end end) end)
  task.delay(2.3340, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1644); local ang = math.rad(182.482 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1644 then c:Disconnect() end end) end)
  task.delay(2.4984, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0738); local ang = math.rad(113.821 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0738 then c:Disconnect() end end) end)
  task.delay(2.4984, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0738); local ang = math.rad(-284.553 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0738 then c:Disconnect() end end) end)
  task.delay(2.4984, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0738); local ang = math.rad(569.106 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0738 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Dial0"); TweenService:Create(x, TweenInfo.new(0.3575, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.5091, function() local x = find(h, "Dial0"); TweenService:Create(x, TweenInfo.new(0.3575, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(16.9, 0.05, 16.9)}):Play() end)
  task.delay(2.5091, function() local x = find(h, "Dial1"); TweenService:Create(x, TweenInfo.new(0.3575, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.5091, function() local x = find(h, "Dial1"); TweenService:Create(x, TweenInfo.new(0.3575, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(12.168, 0.05, 12.168)}):Play() end)
  task.delay(2.5091, function() local x = find(h, "Dial2"); TweenService:Create(x, TweenInfo.new(0.3575, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.5091, function() local x = find(h, "Dial2"); TweenService:Create(x, TweenInfo.new(0.3575, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(6.084, 0.05, 6.084)}):Play() end)
  task.delay(2.5091, function() local x = find(h, "Tear0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.5091, function() local x = find(h, "Tear1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.5091, function() local x = find(h, "Tear2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.5091, function() local x = find(h, "Tear3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.5091, function() local x = find(h, "Tear4.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.5091, function() local x = find(h, "Tear5.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.5091, function() local x = find(h, "Hit.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5091, function() local x = find(h, "Hit.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5091, function() local x = find(h, "Hit.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5091, function() local x = find(h, "Hit.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5091, function() local x = find(h, "Hit.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(46) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5091, function() local x = find(h, "HitSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(70) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5091, function() local x = find(h, "HitSky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(70) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5091, function() local x = find(h, "Floor.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5091, function() local x = find(h, "Floor.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(70) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5091, function() local x = find(h, "FloorDome"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(2.5091, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(64, 23.04, 64)}):Play() end)
  task.delay(2.5091, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 11.57, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 11.57, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.5091, function() local x = find(h, "FloorShell"); if not x then return end; x.Transparency = 0.86 end)
  task.delay(2.5091, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(58.88, 21.1968, 58.88)}):Play() end)
  task.delay(2.5091, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 10.6484, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 10.6484, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.5091, function() local x = find(h, "Gear0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "Gear0"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(-0.268, 7.5, -14.615), Vector3.new(-0.537, 9.272, -16.23), Vector3.new(-0.805, 9.74, -17.844), Vector3.new(-1.073, 8.903, -19.459), Vector3.new(-1.341, 6.764, -21.074), Vector3.new(-1.61, 3.32, -22.689), Vector3.new(-1.789, 0.3, -23.765)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2915, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.7115); local ang = math.rad(370.83 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.7115 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear0Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.5091, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(-0.268, 7.5, -14.615), Vector3.new(-0.537, 9.272, -16.23), Vector3.new(-0.805, 9.74, -17.844), Vector3.new(-1.073, 8.903, -19.459), Vector3.new(-1.341, 6.764, -21.074), Vector3.new(-1.61, 3.32, -22.689), Vector3.new(-1.789, 0.3, -23.765)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2915, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.7115); local ang = math.rad(370.83 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.7115 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.5091, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Enabled = true task.delay(0.88, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5091, function() local x = find(h, "Gear1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "Gear1"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(0.618, 6.354, -14.059), Vector3.new(1.235, 7.384, -15.119), Vector3.new(1.853, 7.514, -16.178), Vector3.new(2.47, 6.746, -17.237), Vector3.new(3.088, 5.078, -18.297), Vector3.new(3.705, 2.511, -19.356), Vector3.new(4.117, 0.3, -20.062)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1735, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5935); local ang = math.rad(372.054 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5935 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear1Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.5091, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(0.618, 6.354, -14.059), Vector3.new(1.235, 7.384, -15.119), Vector3.new(1.853, 7.514, -16.178), Vector3.new(2.47, 6.746, -17.237), Vector3.new(3.088, 5.078, -18.297), Vector3.new(3.705, 2.511, -19.356), Vector3.new(4.117, 0.3, -20.062)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1735, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5935); local ang = math.rad(372.054 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5935 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.5091, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Enabled = true task.delay(0.7974, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5091, function() local x = find(h, "Gear2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "Gear2"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(0.931, 9.511, -14.007), Vector3.new(1.862, 12.583, -15.013), Vector3.new(2.793, 13.642, -16.02), Vector3.new(3.724, 12.688, -17.026), Vector3.new(4.655, 9.72, -18.033), Vector3.new(5.586, 4.739, -19.039), Vector3.new(6.206, 0.3, -19.71)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4984, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.9184); local ang = math.rad(369.055 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.9184 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear2Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.5091, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(0.931, 9.511, -14.007), Vector3.new(1.862, 12.583, -15.013), Vector3.new(2.793, 13.642, -16.02), Vector3.new(3.724, 12.688, -17.026), Vector3.new(4.655, 9.72, -18.033), Vector3.new(5.586, 4.739, -19.039), Vector3.new(6.206, 0.3, -19.71)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4984, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.9184); local ang = math.rad(369.055 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.9184 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.5091, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Enabled = true task.delay(1.0249, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5091, function() local x = find(h, "Gear3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "Gear3"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(1.579, 8.365, -13.021), Vector3.new(3.157, 10.696, -13.041), Vector3.new(4.736, 11.418, -13.062), Vector3.new(6.314, 10.531, -13.082), Vector3.new(7.893, 8.035, -13.103), Vector3.new(9.471, 3.93, -13.123), Vector3.new(10.524, 0.3, -13.137)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3805, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear3"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.8005); local ang = math.rad(370.014 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.8005 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear3Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.5091, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(1.579, 8.365, -13.021), Vector3.new(3.157, 10.696, -13.041), Vector3.new(4.736, 11.418, -13.062), Vector3.new(6.314, 10.531, -13.082), Vector3.new(7.893, 8.035, -13.103), Vector3.new(9.471, 3.93, -13.123), Vector3.new(10.524, 0.3, -13.137)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3805, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear3Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.8005); local ang = math.rad(370.014 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.8005 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.5091, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Enabled = true task.delay(0.9424, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5091, function() local x = find(h, "Gear4"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "Gear4"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(1.824, 7.993, -12.417), Vector3.new(3.648, 10.083, -11.835), Vector3.new(5.472, 10.695, -11.252), Vector3.new(7.296, 9.83, -10.67), Vector3.new(9.12, 7.488, -10.087), Vector3.new(10.944, 3.668, -9.505), Vector3.new(12.16, 0.3, -9.116)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3422, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear4"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.7622); local ang = math.rad(370.35 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.7622 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear4Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.5091, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(1.824, 7.993, -12.417), Vector3.new(3.648, 10.083, -11.835), Vector3.new(5.472, 10.695, -11.252), Vector3.new(7.296, 9.83, -10.67), Vector3.new(9.12, 7.488, -10.087), Vector3.new(10.944, 3.668, -9.505), Vector3.new(12.16, 0.3, -9.116)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3422, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear4Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.7622); local ang = math.rad(370.35 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.7622 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.5091, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Enabled = true task.delay(0.9155, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5091, function() local x = find(h, "Gear5"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "Gear5"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(0.87, 8.748, -12.138), Vector3.new(1.74, 11.327, -11.275), Vector3.new(2.61, 12.161, -10.413), Vector3.new(3.48, 11.252, -9.551), Vector3.new(4.35, 8.598, -8.689), Vector3.new(5.22, 4.201, -7.826), Vector3.new(5.8, 0.3, -7.252)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4199, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear5"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.8399); local ang = math.rad(369.68 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.8399 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear5Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.5091, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(0.87, 8.748, -12.138), Vector3.new(1.74, 11.327, -11.275), Vector3.new(2.61, 12.161, -10.413), Vector3.new(3.48, 11.252, -9.551), Vector3.new(4.35, 8.598, -8.689), Vector3.new(5.22, 4.201, -7.826), Vector3.new(5.8, 0.3, -7.252)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4199, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear5Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.8399); local ang = math.rad(369.68 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.8399 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.5091, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Enabled = true task.delay(0.9699, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5091, function() local x = find(h, "Gear6"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "Gear6"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(0.649, 9.093, -11.995), Vector3.new(1.299, 11.894, -10.99), Vector3.new(1.948, 12.83, -9.985), Vector3.new(2.598, 11.901, -8.98), Vector3.new(3.247, 9.105, -7.975), Vector3.new(3.897, 4.444, -6.97), Vector3.new(4.329, 0.3, -6.3)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4554, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear6"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.8754); local ang = math.rad(369.387 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.8754 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear6Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.5091, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(0.649, 9.093, -11.995), Vector3.new(1.299, 11.894, -10.99), Vector3.new(1.948, 12.83, -9.985), Vector3.new(2.598, 11.901, -8.98), Vector3.new(3.247, 9.105, -7.975), Vector3.new(3.897, 4.444, -6.97), Vector3.new(4.329, 0.3, -6.3)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4554, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear6Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.8754); local ang = math.rad(369.387 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.8754 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.5091, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Enabled = true task.delay(0.9948, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5091, function() local x = find(h, "Gear7"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "Gear7"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(-0.264, 8.606, -11.094), Vector3.new(-0.527, 11.093, -9.188), Vector3.new(-0.791, 11.886, -7.282), Vector3.new(-1.055, 10.985, -5.377), Vector3.new(-1.319, 8.39, -3.471), Vector3.new(-1.582, 4.101, -1.565), Vector3.new(-1.758, 0.3, -0.294)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4053, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear7"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.8253); local ang = math.rad(369.806 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.8253 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear7Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.5091, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(-0.264, 8.606, -11.094), Vector3.new(-0.527, 11.093, -9.188), Vector3.new(-0.791, 11.886, -7.282), Vector3.new(-1.055, 10.985, -5.377), Vector3.new(-1.319, 8.39, -3.471), Vector3.new(-1.582, 4.101, -1.565), Vector3.new(-1.758, 0.3, -0.294)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4053, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear7Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.8253); local ang = math.rad(369.806 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.8253 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.5091, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Enabled = true task.delay(0.9597, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5091, function() local x = find(h, "Gear8"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "Gear8"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(-0.694, 7.74, -11.277), Vector3.new(-1.387, 9.667, -9.554), Vector3.new(-2.081, 10.205, -7.832), Vector3.new(-2.775, 9.355, -6.109), Vector3.new(-3.468, 7.116, -4.386), Vector3.new(-4.162, 3.489, -2.663), Vector3.new(-4.625, 0.3, -1.515)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3162, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear8"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.7362); local ang = math.rad(370.594 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.7362 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear8Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.5091, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(-0.694, 7.74, -11.277), Vector3.new(-1.387, 9.667, -9.554), Vector3.new(-2.081, 10.205, -7.832), Vector3.new(-2.775, 9.355, -6.109), Vector3.new(-3.468, 7.116, -4.386), Vector3.new(-4.162, 3.489, -2.663), Vector3.new(-4.625, 0.3, -1.515)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3162, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear8Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.7362); local ang = math.rad(370.594 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.7362 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear8.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.5091, function() local x = find(h, "Gear8.Tail"); if not x then return end; x.Enabled = true task.delay(0.8973, function() local x = find(h, "Gear8.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5091, function() local x = find(h, "Gear9"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "Gear9"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(-1.137, 6.748, -12.472), Vector3.new(-2.274, 8.034, -11.943), Vector3.new(-3.41, 8.28, -11.415), Vector3.new(-4.547, 7.488, -10.886), Vector3.new(-5.684, 5.658, -10.358), Vector3.new(-6.821, 2.789, -9.829), Vector3.new(-7.579, 0.3, -9.477)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2141, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear9"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6341); local ang = math.rad(371.616 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6341 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear9Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.5091, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(-1.137, 6.748, -12.472), Vector3.new(-2.274, 8.034, -11.943), Vector3.new(-3.41, 8.28, -11.415), Vector3.new(-4.547, 7.488, -10.886), Vector3.new(-5.684, 5.658, -10.358), Vector3.new(-6.821, 2.789, -9.829), Vector3.new(-7.579, 0.3, -9.477)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2141, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear9Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6341); local ang = math.rad(371.616 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6341 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear9.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.5091, function() local x = find(h, "Gear9.Tail"); if not x then return end; x.Enabled = true task.delay(0.8259, function() local x = find(h, "Gear9.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5091, function() local x = find(h, "Gear10"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "Gear10"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(-1.541, 8.325, -13.105), Vector3.new(-3.081, 10.63, -13.21), Vector3.new(-4.622, 11.341, -13.315), Vector3.new(-6.163, 10.456, -13.42), Vector3.new(-7.703, 7.977, -13.525), Vector3.new(-9.244, 3.902, -13.63), Vector3.new(-10.271, 0.3, -13.7)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3764, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear10"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.7964); local ang = math.rad(370.049 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.7964 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear10Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.5091, function() local x = find(h, "Gear10Glow"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(-1.541, 8.325, -13.105), Vector3.new(-3.081, 10.63, -13.21), Vector3.new(-4.622, 11.341, -13.315), Vector3.new(-6.163, 10.456, -13.42), Vector3.new(-7.703, 7.977, -13.525), Vector3.new(-9.244, 3.902, -13.63), Vector3.new(-10.271, 0.3, -13.7)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3764, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear10Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.7964); local ang = math.rad(370.049 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.7964 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear10.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.5091, function() local x = find(h, "Gear10.Tail"); if not x then return end; x.Enabled = true task.delay(0.9395, function() local x = find(h, "Gear10.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5091, function() local x = find(h, "Gear11"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "Gear11"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(-1.462, 7.439, -13.341), Vector3.new(-2.924, 9.171, -13.681), Vector3.new(-4.386, 9.621, -14.022), Vector3.new(-5.848, 8.788, -14.363), Vector3.new(-7.31, 6.674, -14.703), Vector3.new(-8.771, 3.277, -15.044), Vector3.new(-9.746, 0.3, -15.271)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2852, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear11"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.7052); local ang = math.rad(370.892 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.7052 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear11Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.5091, function() local x = find(h, "Gear11Glow"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(-1.462, 7.439, -13.341), Vector3.new(-2.924, 9.171, -13.681), Vector3.new(-4.386, 9.621, -14.022), Vector3.new(-5.848, 8.788, -14.363), Vector3.new(-7.31, 6.674, -14.703), Vector3.new(-8.771, 3.277, -15.044), Vector3.new(-9.746, 0.3, -15.271)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2852, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear11Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.7052); local ang = math.rad(370.892 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.7052 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear11.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.5091, function() local x = find(h, "Gear11.Tail"); if not x then return end; x.Enabled = true task.delay(0.8756, function() local x = find(h, "Gear11.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5091, function() local x = find(h, "Gear12"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "Gear12"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(-1.455, 8.503, -14.292), Vector3.new(-2.91, 10.923, -15.584), Vector3.new(-4.365, 11.686, -16.876), Vector3.new(-5.82, 10.791, -18.168), Vector3.new(-7.275, 8.238, -19.46), Vector3.new(-8.73, 4.028, -20.752), Vector3.new(-9.7, 0.3, -21.613)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3947, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear12"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.8147); local ang = math.rad(369.89 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.8147 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear12Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.5091, function() local x = find(h, "Gear12Glow"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(-1.455, 8.503, -14.292), Vector3.new(-2.91, 10.923, -15.584), Vector3.new(-4.365, 11.686, -16.876), Vector3.new(-5.82, 10.791, -18.168), Vector3.new(-7.275, 8.238, -19.46), Vector3.new(-8.73, 4.028, -20.752), Vector3.new(-9.7, 0.3, -21.613)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3947, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear12Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.8147); local ang = math.rad(369.89 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.8147 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear12.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.5091, function() local x = find(h, "Gear12.Tail"); if not x then return end; x.Enabled = true task.delay(0.9523, function() local x = find(h, "Gear12.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5091, function() local x = find(h, "Gear13"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "Gear13"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(-0.45, 8.468, -14.969), Vector3.new(-0.901, 10.866, -16.939), Vector3.new(-1.351, 11.619, -18.908), Vector3.new(-1.802, 10.726, -20.878), Vector3.new(-2.252, 8.187, -22.847), Vector3.new(-2.703, 4.003, -24.816), Vector3.new(-3.003, 0.3, -26.129)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3911, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear13"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.8111); local ang = math.rad(369.933 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.8111 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear13Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.5091, function() local x = find(h, "Gear13Glow"); local P = {Vector3.new(0, 4.425, -13), Vector3.new(-0.45, 8.468, -14.969), Vector3.new(-0.901, 10.866, -16.939), Vector3.new(-1.351, 11.619, -18.908), Vector3.new(-1.802, 10.726, -20.878), Vector3.new(-2.252, 8.187, -22.847), Vector3.new(-2.703, 4.003, -24.816), Vector3.new(-3.003, 0.3, -26.129)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3911, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear13Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.8111); local ang = math.rad(369.933 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.8111 then c:Disconnect() end end) end)
  task.delay(2.5091, function() local x = find(h, "Gear13.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.5091, function() local x = find(h, "Gear13.Tail"); if not x then return end; x.Enabled = true task.delay(0.9498, function() local x = find(h, "Gear13.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5091, function() local x = find(h, "GearBolt0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "GearBolt0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-21.84, 36.73, 2.16); x.AssemblyAngularVelocity = Vector3.new(-0.330, 1.942, -4.878) end)
  task.delay(2.5091, function() local x = find(h, "GearBolt1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "GearBolt1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(11.33, 37.58, 10.05); x.AssemblyAngularVelocity = Vector3.new(2.990, 5.880, -1.467) end)
  task.delay(2.5091, function() local x = find(h, "GearBolt2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "GearBolt2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-14.8, 27.02, -4.91); x.AssemblyAngularVelocity = Vector3.new(1.188, 1.176, 5.644) end)
  task.delay(2.5091, function() local x = find(h, "GearBolt3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "GearBolt3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(11.44, 31.47, -2.65); x.AssemblyAngularVelocity = Vector3.new(-3.003, -6.095, 4.942) end)
  task.delay(2.5091, function() local x = find(h, "GearBolt4"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "GearBolt4"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-5.11, 37.62, 17.61); x.AssemblyAngularVelocity = Vector3.new(6.711, 0.076, 6.960) end)
  task.delay(2.5091, function() local x = find(h, "GearBolt5"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "GearBolt5"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-19.76, 27.56, -8.38); x.AssemblyAngularVelocity = Vector3.new(-0.553, 0.280, 2.009) end)
  task.delay(2.5091, function() local x = find(h, "GearBolt6"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "GearBolt6"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(2.13, 28.3, -15.99); x.AssemblyAngularVelocity = Vector3.new(1.117, -6.701, 1.617) end)
  task.delay(2.5091, function() local x = find(h, "GearBolt7"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "GearBolt7"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(19.24, 29.13, -9.65); x.AssemblyAngularVelocity = Vector3.new(1.294, -2.513, -1.900) end)
  task.delay(2.5091, function() local x = find(h, "GearBolt8"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "GearBolt8"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-19.16, 23.75, 3.34); x.AssemblyAngularVelocity = Vector3.new(-0.904, 2.766, -5.559) end)
  task.delay(2.5091, function() local x = find(h, "GearBolt9"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "GearBolt9"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-10.44, 23.82, 1.65); x.AssemblyAngularVelocity = Vector3.new(4.283, 4.726, -4.418) end)
  task.delay(2.5091, function() local x = find(h, "GearBolt10"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "GearBolt10"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-7.21, 38.41, -12.53); x.AssemblyAngularVelocity = Vector3.new(-4.803, -6.916, 6.189) end)
  task.delay(2.5091, function() local x = find(h, "GearBolt11"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "GearBolt11"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-13.03, 21.36, -3.26); x.AssemblyAngularVelocity = Vector3.new(1.238, -2.974, 4.331) end)
  task.delay(2.5091, function() local x = find(h, "GearBolt12"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "GearBolt12"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-16.76, 28.28, -5.43); x.AssemblyAngularVelocity = Vector3.new(6.130, 1.566, -2.215) end)
  task.delay(2.5091, function() local x = find(h, "GearBolt13"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5091, function() local x = find(h, "GearBolt13"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(9.19, 20.15, 17.17); x.AssemblyAngularVelocity = Vector3.new(1.796, 5.062, -6.284) end)
  task.delay(2.5091, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 2.6 end)
  task.delay(2.5091, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.3 end)
  task.delay(2.5091, function() if h.screen == false then return end; camfx("shake", {amp = 1.1, freq = 22, time = 0.98}) end)
  task.delay(2.5226, function() local x = find(h, "Hit.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(34) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5226, function() local x = find(h, "ScarCrack0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5226, function() local x = find(h, "ScarCrack0"); TweenService:Create(x, TweenInfo.new(0.162, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(52, 0.05, 52)}):Play() end)
  task.delay(2.5226, function() local x = find(h, "ScarCrack1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5226, function() local x = find(h, "ScarCrack1"); TweenService:Create(x, TweenInfo.new(0.2295, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(37.44, 0.05, 37.44)}):Play() end)
  task.delay(2.5226, function() local x = find(h, "ScarCrack2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5226, function() local x = find(h, "ScarCrack2"); TweenService:Create(x, TweenInfo.new(0.309, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(26, 0.05, 26)}):Play() end)
  task.delay(2.5226, function() local x = find(h, "ScarCrack3"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(2.5226, function() local x = find(h, "ScarCrack3"); TweenService:Create(x, TweenInfo.new(0.3965, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(49.4, 0.05, 49.4)}):Play() end)
  task.delay(2.5361, function() local x = find(h, "House"); TweenService:Create(x, TweenInfo.new(0.162, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 18.761, -13, 0.9962, -0.0872, 0, 0.0872, 0.9962, 0, 0, 0, 1) or CFrame.new(0, 18.761, -13, 0.9962, -0.0872, 0, 0.0872, 0.9962, 0, 0, 0, 1)}):Play() end)
  task.delay(2.5361, function() local x = find(h, "HouseGlow"); TweenService:Create(x, TweenInfo.new(0.162, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 18.761, -13, 0.9962, -0.0872, 0, 0.0872, 0.9962, 0, 0, 0, 1) or CFrame.new(0, 18.761, -13, 0.9962, -0.0872, 0, 0.0872, 0.9962, 0, 0, 0, 1)}):Play() end)
  task.delay(2.5361, function() local x = find(h, "FloorDust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(23) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5361, function() local x = find(h, "ScarRim"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarRim"); x.Size = Vector3.new(10.7114, 0.05, 11.1278); TweenService:Create(x, TweenInfo.new(0.243, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(17.8524, 3.7143, 18.5463)}):Play() end)
  task.delay(2.5361, function() local x = find(h, "ScarRim"); TweenService:Create(x, TweenInfo.new(0.243, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.0591, 0.7757, -13.0643, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907) or CFrame.new(0.0591, 0.7757, -13.0643, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907)}):Play() end)
  task.delay(2.5361, function() local x = find(h, "ScarChip0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-42.77, 23.8, 7.62); x.AssemblyAngularVelocity = Vector3.new(-5.499, -3.988, 5.969) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(29.52, 23.91, -37.64); x.AssemblyAngularVelocity = Vector3.new(-0.369, -5.734, 6.068) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-13.12, 37.88, -28.36); x.AssemblyAngularVelocity = Vector3.new(-6.378, -6.335, 1.764) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-39.56, 32.29, -31.02); x.AssemblyAngularVelocity = Vector3.new(5.645, -5.571, -6.121) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip4"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip4"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(14, 20.4, 47.88); x.AssemblyAngularVelocity = Vector3.new(-2.946, 6.507, 3.843) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip5"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip5"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-22.95, 23.73, -12.86); x.AssemblyAngularVelocity = Vector3.new(3.962, -1.917, -2.927) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip6"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip6"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-2, 22.69, -34.04); x.AssemblyAngularVelocity = Vector3.new(0.408, 3.823, -1.266) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip7"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip7"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-6.77, 24.58, 33.59); x.AssemblyAngularVelocity = Vector3.new(-3.749, 5.162, -5.003) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip8"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip8"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-18.11, 39.79, 27.41); x.AssemblyAngularVelocity = Vector3.new(5.928, -2.282, 2.191) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip9"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip9"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(10.34, 20.98, 56.32); x.AssemblyAngularVelocity = Vector3.new(5.571, -5.199, 6.542) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip10"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip10"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-4.48, 37.82, 54.3); x.AssemblyAngularVelocity = Vector3.new(3.951, 5.276, 0.707) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip11"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip11"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(23.43, 33.38, -34.72); x.AssemblyAngularVelocity = Vector3.new(-5.044, -1.919, 3.736) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip12"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip12"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-4.81, 22.52, -57.2); x.AssemblyAngularVelocity = Vector3.new(1.689, 5.380, 0.174) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip13"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip13"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-47.25, 23.28, 27); x.AssemblyAngularVelocity = Vector3.new(-0.080, -2.254, 0.585) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip14"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip14"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(30.75, 41.69, 21.63); x.AssemblyAngularVelocity = Vector3.new(1.769, 2.468, 1.529) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip15"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip15"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(37.44, 22.93, 4.98); x.AssemblyAngularVelocity = Vector3.new(-5.829, -4.972, 4.315) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip16"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip16"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(30.19, 20.51, -20.72); x.AssemblyAngularVelocity = Vector3.new(-6.701, 6.275, 4.605) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip17"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip17"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-31.6, 36.39, 35.03); x.AssemblyAngularVelocity = Vector3.new(1.646, 4.625, -2.753) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip18"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip18"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(23.12, 37.98, 31.42); x.AssemblyAngularVelocity = Vector3.new(-3.019, -1.235, -6.797) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip19"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip19"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(4.27, 26.87, 55.74); x.AssemblyAngularVelocity = Vector3.new(-5.706, -3.380, -3.879) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip20"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip20"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(16.69, 31.54, -54.69); x.AssemblyAngularVelocity = Vector3.new(-4.782, -5.630, -6.538) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip21"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip21"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(34.15, 35.26, 35.67); x.AssemblyAngularVelocity = Vector3.new(3.124, 0.731, 0.036) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip22"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip22"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-33.98, 20.62, -18.25); x.AssemblyAngularVelocity = Vector3.new(5.259, -6.716, 6.424) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip23"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip23"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(1.1, 40.62, 48.95); x.AssemblyAngularVelocity = Vector3.new(-1.683, 4.852, 4.660) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip24"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip24"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-53.85, 26.76, -1.92); x.AssemblyAngularVelocity = Vector3.new(5.524, 1.746, -2.246) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip25"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip25"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-24.11, 32, 42.88); x.AssemblyAngularVelocity = Vector3.new(1.367, -3.492, -4.177) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip6.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip6.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip6.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip8.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip8.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip8.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip10.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip10.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip10.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip12.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip12.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip12.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip14.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip14.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip14.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip16.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip16.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip16.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip18.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip18.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip18.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip20.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip20.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip20.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip22.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip22.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip22.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5361, function() local x = find(h, "ScarChip24.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.5361, function() local x = find(h, "ScarChip24.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip24.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5361, function() local x = find(h, "PillarOut"); if not x then return end; x.Enabled = true end)
  task.delay(2.5361, function() local x = find(h, "PillarOut"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 9}):Play() end)
  task.delay(2.5361, function() local x = find(h, "PillarOut"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1485, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 3.15}):Play() end)
  task.delay(2.5361, function() local x = find(h, "PillarMid"); if not x then return end; x.Enabled = true end)
  task.delay(2.5361, function() local x = find(h, "PillarMid"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 5.04}):Play() end)
  task.delay(2.5361, function() local x = find(h, "PillarMid"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1485, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 1.764}):Play() end)
  task.delay(2.5361, function() local x = find(h, "PillarCore"); if not x then return end; x.Enabled = true end)
  task.delay(2.5361, function() local x = find(h, "PillarCore"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 1.8}):Play() end)
  task.delay(2.5361, function() local x = find(h, "PillarCore"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1485, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.63}):Play() end)
  task.delay(2.5592, function() local x = find(h, "Late0Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5631, function() local x = find(h, "Bell.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5766, function() local x = find(h, "Anvil"); TweenService:Create(x, TweenInfo.new(1.69, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.5766, function() local x = find(h, "AnvilSkin"); TweenService:Create(x, TweenInfo.new(1.69, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.5766, function() local x = find(h, "Twist0"); local P = {Vector3.new(11, 0.6, -13), Vector3.new(10.616, 1.11, -10.744), Vector3.new(9.78, 1.62, -8.646), Vector3.new(8.542, 2.129, -6.794), Vector3.new(6.967, 2.639, -5.263), Vector3.new(5.132, 3.149, -4.111), Vector3.new(3.127, 3.659, -3.378), Vector3.new(1.042, 4.169, -3.084), Vector3.new(-1.027, 4.678, -3.23), Vector3.new(-2.99, 5.188, -3.797), Vector3.new(-4.765, 5.698, -4.747), Vector3.new(-6.278, 6.208, -6.028), Vector3.new(-7.472, 6.718, -7.572), Vector3.new(-8.303, 7.227, -9.303), Vector3.new(-8.746, 7.737, -11.141), Vector3.new(-8.794, 8.247, -13), Vector3.new(-8.458, 8.757, -14.798), Vector3.new(-7.765, 9.267, -16.457), Vector3.new(-6.758, 9.776, -17.91), Vector3.new(-5.491, 10.286, -19.098), Vector3.new(-4.029, 10.796, -19.979), Vector3.new(-2.445, 11.306, -20.525), Vector3.new(-0.812, 11.816, -20.722), Vector3.new(0.796, 12.325, -20.576), Vector3.new(2.309, 12.835, -20.105), Vector3.new(3.662, 13.345, -19.342), Vector3.new(4.802, 13.855, -18.333), Vector3.new(5.687, 14.365, -17.132), Vector3.new(6.287, 14.875, -15.799), Vector3.new(6.588, 15.384, -14.4), Vector3.new(6.588, 15.894, -13), Vector3.new(6.3, 16.404, -11.661), Vector3.new(5.75, 16.914, -10.44), Vector3.new(4.973, 17.424, -9.387), Vector3.new(4.015, 17.933, -8.541), Vector3.new(2.926, 18.443, -7.931), Vector3.new(1.763, 18.953, -7.573), Vector3.new(0.581, 19.463, -7.472), Vector3.new(-0.566, 19.973, -7.618), Vector3.new(-1.627, 20.482, -7.993), Vector3.new(-2.559, 20.992, -8.568), Vector3.new(-3.326, 21.502, -9.306), Vector3.new(-3.902, 22.012, -10.165), Vector3.new(-4.272, 22.522, -11.098), Vector3.new(-4.43, 23.031, -12.058), Vector3.new(-4.382, 23.541, -13), Vector3.new(-4.143, 24.051, -13.881), Vector3.new(-3.735, 24.561, -14.663), Vector3.new(-3.188, 25.071, -15.317), Vector3.new(-2.539, 25.58, -15.82), Vector3.new(-1.824, 26.09, -16.158), Vector3.new(-1.082, 26.6, -16.329)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.515, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5766, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.5766, function() local x = find(h, "Twist2"); local P = {Vector3.new(-5.5, 0.6, -3.474), Vector3.new(-7.262, 1.11, -4.935), Vector3.new(-8.661, 1.62, -6.707), Vector3.new(-9.646, 2.129, -8.705), Vector3.new(-10.184, 2.639, -10.835), Vector3.new(-10.265, 3.149, -13), Vector3.new(-9.897, 3.659, -15.104), Vector3.new(-9.109, 4.169, -17.055), Vector3.new(-7.947, 4.678, -18.774), Vector3.new(-6.475, 5.188, -20.191), Vector3.new(-4.765, 5.698, -21.253), Vector3.new(-2.899, 6.208, -21.923), Vector3.new(-0.965, 6.718, -22.185), Vector3.new(0.95, 7.227, -22.038), Vector3.new(2.763, 7.737, -21.504), Vector3.new(4.397, 8.247, -20.616), Vector3.new(5.786, 8.757, -19.426), Vector3.new(6.877, 9.267, -17.996), Vector3.new(7.631, 9.776, -16.397), Vector3.new(8.027, 10.286, -14.706), Vector3.new(8.059, 10.796, -13), Vector3.new(7.739, 11.306, -11.355), Vector3.new(7.093, 11.816, -9.842), Vector3.new(6.163, 12.325, -8.522), Vector3.new(4.999, 12.835, -7.448), Vector3.new(3.662, 13.345, -6.658), Vector3.new(2.218, 13.855, -6.175), Vector3.new(0.735, 14.365, -6.009), Vector3.new(-0.719, 14.875, -6.155), Vector3.new(-2.081, 15.384, -6.594), Vector3.new(-3.294, 15.894, -7.294), Vector3.new(-4.31, 16.404, -8.213), Vector3.new(-5.092, 16.914, -9.3), Vector3.new(-5.616, 17.424, -10.5), Vector3.new(-5.869, 17.933, -11.753), Vector3.new(-5.853, 18.443, -13), Vector3.new(-5.581, 18.953, -14.186), Vector3.new(-5.078, 19.463, -15.261), Vector3.new(-4.378, 19.973, -16.181), Vector3.new(-3.523, 20.482, -16.912), Vector3.new(-2.559, 20.992, -17.432), Vector3.new(-1.536, 21.502, -17.727), Vector3.new(-0.504, 22.012, -17.797), Vector3.new(0.489, 22.522, -17.651), Vector3.new(1.4, 23.031, -17.308), Vector3.new(2.191, 23.541, -16.795), Vector3.new(2.834, 24.051, -16.147), Vector3.new(3.307, 24.561, -15.403), Vector3.new(3.6, 25.071, -14.603), Vector3.new(3.711, 25.58, -13.789), Vector3.new(3.647, 26.09, -13), Vector3.new(3.424, 26.6, -12.272)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.515, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5766, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.5766, function() local x = find(h, "Twist4"); local P = {Vector3.new(-5.5, 0.6, -22.526), Vector3.new(-3.354, 1.11, -23.322), Vector3.new(-1.119, 1.62, -23.647), Vector3.new(1.104, 2.129, -23.501), Vector3.new(3.217, 2.639, -22.902), Vector3.new(5.132, 3.149, -21.889), Vector3.new(6.77, 3.659, -20.519), Vector3.new(8.066, 4.169, -18.861), Vector3.new(8.974, 4.678, -16.996), Vector3.new(9.465, 5.188, -15.012), Vector3.new(9.529, 5.698, -13), Vector3.new(9.177, 6.208, -11.049), Vector3.new(8.437, 6.718, -9.244), Vector3.new(7.353, 7.227, -7.658), Vector3.new(5.983, 7.737, -6.355), Vector3.new(4.397, 8.247, -5.384), Vector3.new(2.672, 8.757, -4.776), Vector3.new(0.888, 9.267, -4.547), Vector3.new(-0.873, 9.776, -4.693), Vector3.new(-2.536, 10.286, -5.196), Vector3.new(-4.029, 10.796, -6.021), Vector3.new(-5.294, 11.306, -7.12), Vector3.new(-6.282, 11.816, -8.436), Vector3.new(-6.959, 12.325, -9.902), Vector3.new(-7.307, 12.835, -11.447), Vector3.new(-7.324, 13.345, -13), Vector3.new(-7.02, 13.855, -14.492), Vector3.new(-6.422, 14.365, -15.859), Vector3.new(-5.568, 14.875, -17.045), Vector3.new(-4.507, 15.384, -18.005), Vector3.new(-3.294, 15.894, -18.706), Vector3.new(-1.99, 16.404, -19.126), Vector3.new(-0.658, 16.914, -19.26), Vector3.new(0.643, 17.424, -19.113), Vector3.new(1.854, 17.933, -18.706), Vector3.new(2.926, 18.443, -18.069), Vector3.new(3.818, 18.953, -17.24), Vector3.new(4.497, 19.463, -16.267), Vector3.new(4.944, 19.973, -15.201), Vector3.new(5.15, 20.482, -14.095), Vector3.new(5.118, 20.992, -13), Vector3.new(4.862, 21.502, -11.967), Vector3.new(4.407, 22.012, -11.038), Vector3.new(3.783, 22.522, -10.251), Vector3.new(3.031, 23.031, -9.634), Vector3.new(2.191, 23.541, -9.205), Vector3.new(1.309, 24.051, -8.972), Vector3.new(0.427, 24.561, -8.934), Vector3.new(-0.412, 25.071, -9.08), Vector3.new(-1.172, 25.58, -9.392), Vector3.new(-1.824, 26.09, -9.842), Vector3.new(-2.342, 26.6, -10.399)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.515, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5766, function() local x = find(h, "Twist4.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.5766, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(2.5901, function() local x = find(h, "Ring0"); TweenService:Create(x, TweenInfo.new(0.5565, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(37.4, 1.7, 37.4)}):Play() end)
  task.delay(2.5901, function() local x = find(h, "Ring0"); TweenService:Create(x, TweenInfo.new(0.5565, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.5901, function() local x = find(h, "Ring0Glow"); TweenService:Create(x, TweenInfo.new(0.5565, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(37.4, 1.7, 37.4)}):Play() end)
  task.delay(2.5901, function() local x = find(h, "Ring0Glow"); TweenService:Create(x, TweenInfo.new(0.5565, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.5901, function() local x = find(h, "Ring1"); TweenService:Create(x, TweenInfo.new(0.5565, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(29.24, 1.7, 29.24)}):Play() end)
  task.delay(2.5901, function() local x = find(h, "Ring1"); TweenService:Create(x, TweenInfo.new(0.5565, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.5901, function() local x = find(h, "Ring1Glow"); TweenService:Create(x, TweenInfo.new(0.5565, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(29.24, 1.7, 29.24)}):Play() end)
  task.delay(2.5901, function() local x = find(h, "Ring1Glow"); TweenService:Create(x, TweenInfo.new(0.5565, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.5901, function() local x = find(h, "Ring2"); TweenService:Create(x, TweenInfo.new(0.5565, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(21.08, 1.7, 21.08)}):Play() end)
  task.delay(2.5901, function() local x = find(h, "Ring2"); TweenService:Create(x, TweenInfo.new(0.5565, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.5901, function() local x = find(h, "Ring2Glow"); TweenService:Create(x, TweenInfo.new(0.5565, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(21.08, 1.7, 21.08)}):Play() end)
  task.delay(2.5901, function() local x = find(h, "Ring2Glow"); TweenService:Create(x, TweenInfo.new(0.5565, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.5901, function() local x = find(h, "Hit.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5901, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.504, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.5901, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.504, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.5901, function() local x = find(h, "ScarFlame0.Fire"); if not x then return end; x.Rate = 45.17 end)
  task.delay(2.5901, function() local x = find(h, "ScarFlame0.Fire"); if not x then return end; x.Enabled = true task.delay(3.9982, function() local x = find(h, "ScarFlame0.Fire"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5901, function() local x = find(h, "ScarFlame1.Fire"); if not x then return end; x.Rate = 30.12 end)
  task.delay(2.5901, function() local x = find(h, "ScarFlame1.Fire"); if not x then return end; x.Enabled = true task.delay(3.9982, function() local x = find(h, "ScarFlame1.Fire"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5901, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(3.094, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(2.5992, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(124.444 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.5992, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(-311.111 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.5992, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(622.222 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.6036, function() local x = find(h, "Hit.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6171, function() local x = find(h, "HitSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(35) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6292, function() local x = find(h, "Late0.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6441, function() local x = find(h, "Floor.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6441, function() local x = find(h, "Twist1"); local P = {Vector3.new(5.5, 0.6, -3.474), Vector3.new(3.354, 1.11, -2.678), Vector3.new(1.119, 1.62, -2.353), Vector3.new(-1.104, 2.129, -2.499), Vector3.new(-3.217, 2.639, -3.098), Vector3.new(-5.132, 3.149, -4.111), Vector3.new(-6.77, 3.659, -5.481), Vector3.new(-8.066, 4.169, -7.139), Vector3.new(-8.974, 4.678, -9.004), Vector3.new(-9.465, 5.188, -10.988), Vector3.new(-9.529, 5.698, -13), Vector3.new(-9.177, 6.208, -14.951), Vector3.new(-8.437, 6.718, -16.756), Vector3.new(-7.353, 7.227, -18.342), Vector3.new(-5.983, 7.737, -19.645), Vector3.new(-4.397, 8.247, -20.616), Vector3.new(-2.672, 8.757, -21.224), Vector3.new(-0.888, 9.267, -21.453), Vector3.new(0.873, 9.776, -21.307), Vector3.new(2.536, 10.286, -20.804), Vector3.new(4.029, 10.796, -19.979), Vector3.new(5.294, 11.306, -18.88), Vector3.new(6.282, 11.816, -17.564), Vector3.new(6.959, 12.325, -16.098), Vector3.new(7.307, 12.835, -14.553), Vector3.new(7.324, 13.345, -13), Vector3.new(7.02, 13.855, -11.508), Vector3.new(6.422, 14.365, -10.141), Vector3.new(5.568, 14.875, -8.955), Vector3.new(4.507, 15.384, -7.995), Vector3.new(3.294, 15.894, -7.294), Vector3.new(1.99, 16.404, -6.874), Vector3.new(0.658, 16.914, -6.74), Vector3.new(-0.643, 17.424, -6.887), Vector3.new(-1.854, 17.933, -7.294), Vector3.new(-2.926, 18.443, -7.931), Vector3.new(-3.818, 18.953, -8.76), Vector3.new(-4.497, 19.463, -9.733), Vector3.new(-4.944, 19.973, -10.799), Vector3.new(-5.15, 20.482, -11.905), Vector3.new(-5.118, 20.992, -13), Vector3.new(-4.862, 21.502, -14.033), Vector3.new(-4.407, 22.012, -14.962), Vector3.new(-3.783, 22.522, -15.749), Vector3.new(-3.031, 23.031, -16.366), Vector3.new(-2.191, 23.541, -16.795), Vector3.new(-1.309, 24.051, -17.028), Vector3.new(-0.427, 24.561, -17.066), Vector3.new(0.412, 25.071, -16.92), Vector3.new(1.172, 25.58, -16.608), Vector3.new(1.824, 26.09, -16.158), Vector3.new(2.342, 26.6, -15.601)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.535, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6441, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.6441, function() local x = find(h, "Twist3"); local P = {Vector3.new(-11, 0.6, -13), Vector3.new(-10.616, 1.11, -15.256), Vector3.new(-9.78, 1.62, -17.354), Vector3.new(-8.542, 2.129, -19.206), Vector3.new(-6.967, 2.639, -20.737), Vector3.new(-5.132, 3.149, -21.889), Vector3.new(-3.127, 3.659, -22.622), Vector3.new(-1.042, 4.169, -22.916), Vector3.new(1.027, 4.678, -22.77), Vector3.new(2.99, 5.188, -22.203), Vector3.new(4.765, 5.698, -21.253), Vector3.new(6.278, 6.208, -19.972), Vector3.new(7.472, 6.718, -18.428), Vector3.new(8.303, 7.227, -16.697), Vector3.new(8.746, 7.737, -14.859), Vector3.new(8.794, 8.247, -13), Vector3.new(8.458, 8.757, -11.202), Vector3.new(7.765, 9.267, -9.543), Vector3.new(6.758, 9.776, -8.09), Vector3.new(5.491, 10.286, -6.902), Vector3.new(4.029, 10.796, -6.021), Vector3.new(2.445, 11.306, -5.475), Vector3.new(0.812, 11.816, -5.278), Vector3.new(-0.796, 12.325, -5.424), Vector3.new(-2.309, 12.835, -5.895), Vector3.new(-3.662, 13.345, -6.658), Vector3.new(-4.802, 13.855, -7.667), Vector3.new(-5.687, 14.365, -8.868), Vector3.new(-6.287, 14.875, -10.201), Vector3.new(-6.588, 15.384, -11.6), Vector3.new(-6.588, 15.894, -13), Vector3.new(-6.3, 16.404, -14.339), Vector3.new(-5.75, 16.914, -15.56), Vector3.new(-4.973, 17.424, -16.613), Vector3.new(-4.015, 17.933, -17.459), Vector3.new(-2.926, 18.443, -18.069), Vector3.new(-1.763, 18.953, -18.427), Vector3.new(-0.581, 19.463, -18.528), Vector3.new(0.566, 19.973, -18.382), Vector3.new(1.627, 20.482, -18.007), Vector3.new(2.559, 20.992, -17.432), Vector3.new(3.326, 21.502, -16.694), Vector3.new(3.902, 22.012, -15.835), Vector3.new(4.272, 22.522, -14.902), Vector3.new(4.43, 23.031, -13.942), Vector3.new(4.382, 23.541, -13), Vector3.new(4.143, 24.051, -12.119), Vector3.new(3.735, 24.561, -11.337), Vector3.new(3.188, 25.071, -10.683), Vector3.new(2.539, 25.58, -10.18), Vector3.new(1.824, 26.09, -9.842), Vector3.new(1.082, 26.6, -9.671)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.535, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6441, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.6441, function() local x = find(h, "Twist5"); local P = {Vector3.new(5.5, 0.6, -22.526), Vector3.new(7.262, 1.11, -21.065), Vector3.new(8.661, 1.62, -19.293), Vector3.new(9.646, 2.129, -17.295), Vector3.new(10.184, 2.639, -15.165), Vector3.new(10.265, 3.149, -13), Vector3.new(9.897, 3.659, -10.896), Vector3.new(9.109, 4.169, -8.945), Vector3.new(7.947, 4.678, -7.226), Vector3.new(6.475, 5.188, -5.809), Vector3.new(4.765, 5.698, -4.747), Vector3.new(2.899, 6.208, -4.077), Vector3.new(0.965, 6.718, -3.815), Vector3.new(-0.95, 7.227, -3.962), Vector3.new(-2.763, 7.737, -4.496), Vector3.new(-4.397, 8.247, -5.384), Vector3.new(-5.786, 8.757, -6.574), Vector3.new(-6.877, 9.267, -8.004), Vector3.new(-7.631, 9.776, -9.603), Vector3.new(-8.027, 10.286, -11.294), Vector3.new(-8.059, 10.796, -13), Vector3.new(-7.739, 11.306, -14.645), Vector3.new(-7.093, 11.816, -16.158), Vector3.new(-6.163, 12.325, -17.478), Vector3.new(-4.999, 12.835, -18.552), Vector3.new(-3.662, 13.345, -19.342), Vector3.new(-2.218, 13.855, -19.825), Vector3.new(-0.735, 14.365, -19.991), Vector3.new(0.719, 14.875, -19.845), Vector3.new(2.081, 15.384, -19.406), Vector3.new(3.294, 15.894, -18.706), Vector3.new(4.31, 16.404, -17.787), Vector3.new(5.092, 16.914, -16.7), Vector3.new(5.616, 17.424, -15.5), Vector3.new(5.869, 17.933, -14.247), Vector3.new(5.853, 18.443, -13), Vector3.new(5.581, 18.953, -11.814), Vector3.new(5.078, 19.463, -10.739), Vector3.new(4.378, 19.973, -9.819), Vector3.new(3.523, 20.482, -9.088), Vector3.new(2.559, 20.992, -8.568), Vector3.new(1.536, 21.502, -8.273), Vector3.new(0.504, 22.012, -8.203), Vector3.new(-0.489, 22.522, -8.349), Vector3.new(-1.4, 23.031, -8.692), Vector3.new(-2.191, 23.541, -9.205), Vector3.new(-2.834, 24.051, -9.853), Vector3.new(-3.307, 24.561, -10.597), Vector3.new(-3.6, 25.071, -11.397), Vector3.new(-3.711, 25.58, -12.211), Vector3.new(-3.647, 26.09, -13), Vector3.new(-3.424, 26.6, -13.728)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.535, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6441, function() local x = find(h, "Twist5.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.6692, function() local x = find(h, "Late0Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6711, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.6711, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Enabled = true task.delay(4.4597, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.6937, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(124.444 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.6937, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(-311.111 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.6937, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(622.222 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.6981, function() local x = find(h, "House"); TweenService:Create(x, TweenInfo.new(0.221, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 17.361, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 17.361, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.6981, function() local x = find(h, "HouseGlow"); TweenService:Create(x, TweenInfo.new(0.221, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 17.361, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 17.361, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.6981, function() local x = find(h, "Hit.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7386, function() local x = find(h, "Bell.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7791, function() local x = find(h, "Floor.A.Ring2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7909, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(96 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.7909, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-240 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.7909, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(480 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.7966, function() local x = find(h, "Hit.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8592, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(2.8592, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.9134, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(96 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.9134, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-240 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.9134, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(480 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.9191, function() local x = find(h, "Hit.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9191, function() local x = find(h, "Quake0.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9191, function() local x = find(h, "Quake0.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9191, function() local x = find(h, "Quake0.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9191, function() local x = find(h, "Quake0.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9191, function() local x = find(h, "Quake0.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9191, function() local x = find(h, "Quake0Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9191, function() local x = find(h, "Quake0Sky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9191, function() local x = find(h, "Quake0F.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9191, function() local x = find(h, "Quake0F.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9191, function() if h.screen == false then return end; camfx("shake", {amp = 0.35, freq = 24, time = 0.252}) end)
  task.delay(2.9366, function() local x = find(h, "Quake0.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9541, function() local x = find(h, "Bell.A.Ring2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9541, function() local x = find(h, "Quake0FDust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.0241, function() local x = find(h, "Quake0.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.0359, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(96 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.0359, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-240 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.0359, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(480 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.0416, function() local x = find(h, "Hit.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.0416, function() local x = find(h, "Quake0.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.0591, function() local x = find(h, "Quake0Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(11) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1584, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(96 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.1584, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-240 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.1584, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(480 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.1641, function() local x = find(h, "Quake1.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1641, function() local x = find(h, "Quake1.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1641, function() local x = find(h, "Quake1.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1641, function() local x = find(h, "Quake1.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1641, function() local x = find(h, "Quake1.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1641, function() local x = find(h, "Quake1Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1641, function() local x = find(h, "Quake1Sky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1641, function() local x = find(h, "Quake1F.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1641, function() local x = find(h, "Quake1F.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1641, function() if h.screen == false then return end; camfx("shake", {amp = 0.35, freq = 24, time = 0.252}) end)
  task.delay(3.1816, function() local x = find(h, "Quake1.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1991, function() local x = find(h, "Quake1FDust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.2691, function() local x = find(h, "PillarOut"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(3.2691, function() local x = find(h, "PillarOut"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(3.2691, function() local x = find(h, "PillarMid"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(3.2691, function() local x = find(h, "PillarMid"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(3.2691, function() local x = find(h, "PillarCore"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(3.2691, function() local x = find(h, "PillarCore"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(3.2691, function() local x = find(h, "Quake1.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.2809, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(96 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.2809, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-240 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.2809, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(480 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.2866, function() local x = find(h, "Quake1.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3041, function() local x = find(h, "Sky0"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.3041, function() local x = find(h, "Sky0"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(49.4, 0.05, 49.4)}):Play() end)
  task.delay(3.3041, function() local x = find(h, "Sky1"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.3041, function() local x = find(h, "Sky1"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(35.568, 0.05, 35.568)}):Play() end)
  task.delay(3.3041, function() local x = find(h, "Sky2"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.3041, function() local x = find(h, "Sky2"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(17.784, 0.05, 17.784)}):Play() end)
  task.delay(3.3041, function() local x = find(h, "Quake1Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(11) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4091, function() local x = find(h, "Quake2.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4091, function() local x = find(h, "Quake2.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4091, function() local x = find(h, "Quake2.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4091, function() local x = find(h, "Quake2.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4091, function() local x = find(h, "Quake2.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4091, function() local x = find(h, "Quake2Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4091, function() local x = find(h, "Quake2Sky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4091, function() local x = find(h, "Quake2F.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4091, function() local x = find(h, "Quake2F.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4091, function() if h.screen == false then return end; camfx("shake", {amp = 0.35, freq = 24, time = 0.252}) end)
  task.delay(3.4266, function() local x = find(h, "Quake2.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4441, function() local x = find(h, "Quake2FDust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4709, function() local x = find(h, "Late1Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4791, function() local x = find(h, "Grade"); TweenService:Create(x, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Contrast = 0}):Play() end)
  task.delay(3.5141, function() local x = find(h, "Quake2.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.5316, function() local x = find(h, "Quake2.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.5409, function() local x = find(h, "Late1.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.5491, function() local x = find(h, "Quake2Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(11) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.5809, function() local x = find(h, "Late1Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6827, function() local x = find(h, "Gear1"); local P = {Vector3.new(4.117, 0.3, -20.062), Vector3.new(4.374, 1.125, -20.504), Vector3.new(4.632, 1.4, -20.945), Vector3.new(4.889, 1.125, -21.387), Vector3.new(5.146, 0.3, -21.828)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6827, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(4.117, 0.3, -20.062), Vector3.new(4.374, 1.125, -20.504), Vector3.new(4.632, 1.4, -20.945), Vector3.new(4.889, 1.125, -21.387), Vector3.new(5.146, 0.3, -21.828)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6891, function() local x = find(h, "Quake3.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6891, function() local x = find(h, "Quake3.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6891, function() local x = find(h, "Quake3.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6891, function() local x = find(h, "Quake3.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6891, function() local x = find(h, "Quake3.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6891, function() local x = find(h, "Quake3Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6891, function() local x = find(h, "Quake3Sky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6891, function() local x = find(h, "Quake3F.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6891, function() local x = find(h, "Quake3F.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6891, function() if h.screen == false then return end; camfx("shake", {amp = 0.35, freq = 24, time = 0.252}) end)
  task.delay(3.7066, function() local x = find(h, "Quake3.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7233, function() local x = find(h, "Gear9"); local P = {Vector3.new(-7.579, 0.3, -9.477), Vector3.new(-8.052, 1.125, -9.257), Vector3.new(-8.526, 1.4, -9.037), Vector3.new(-9, 1.125, -8.816), Vector3.new(-9.473, 0.3, -8.596)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7233, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-7.579, 0.3, -9.477), Vector3.new(-8.052, 1.125, -9.257), Vector3.new(-8.526, 1.4, -9.037), Vector3.new(-9, 1.125, -8.816), Vector3.new(-9.473, 0.3, -8.596)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7241, function() local x = find(h, "Quake3FDust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7709, function() local x = find(h, "Late1.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(3.7709, function() local x = find(h, "Late1.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late1.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(3.7941, function() local x = find(h, "Quake3.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7943, function() local x = find(h, "Gear11"); local P = {Vector3.new(-9.746, 0.3, -15.271), Vector3.new(-10.355, 1.125, -15.413), Vector3.new(-10.964, 1.4, -15.555), Vector3.new(-11.573, 1.125, -15.697), Vector3.new(-12.183, 0.3, -15.839)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7943, function() local x = find(h, "Gear11Glow"); local P = {Vector3.new(-9.746, 0.3, -15.271), Vector3.new(-10.355, 1.125, -15.413), Vector3.new(-10.964, 1.4, -15.555), Vector3.new(-11.573, 1.125, -15.697), Vector3.new(-12.183, 0.3, -15.839)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8006, function() local x = find(h, "Gear0"); local P = {Vector3.new(-1.789, 0.3, -23.765), Vector3.new(-1.9, 1.125, -24.438), Vector3.new(-2.012, 1.4, -25.111), Vector3.new(-2.124, 1.125, -25.784), Vector3.new(-2.236, 0.3, -26.457)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8006, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-1.789, 0.3, -23.765), Vector3.new(-1.9, 1.125, -24.438), Vector3.new(-2.012, 1.4, -25.111), Vector3.new(-2.124, 1.125, -25.784), Vector3.new(-2.236, 0.3, -26.457)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8116, function() local x = find(h, "Quake3.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.8253, function() local x = find(h, "Gear8"); local P = {Vector3.new(-4.625, 0.3, -1.515), Vector3.new(-4.914, 1.125, -0.797), Vector3.new(-5.203, 1.4, -0.079), Vector3.new(-5.492, 1.125, 0.639), Vector3.new(-5.781, 0.3, 1.356)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8253, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-4.625, 0.3, -1.515), Vector3.new(-4.914, 1.125, -0.797), Vector3.new(-5.203, 1.4, -0.079), Vector3.new(-5.492, 1.125, 0.639), Vector3.new(-5.781, 0.3, 1.356)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8291, function() local x = find(h, "Quake3Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(11) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.8514, function() local x = find(h, "Gear4"); local P = {Vector3.new(12.16, 0.3, -9.116), Vector3.new(12.92, 1.125, -8.874), Vector3.new(13.68, 1.4, -8.631), Vector3.new(14.44, 1.125, -8.388), Vector3.new(15.2, 0.3, -8.145)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8514, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(12.16, 0.3, -9.116), Vector3.new(12.92, 1.125, -8.874), Vector3.new(13.68, 1.4, -8.631), Vector3.new(14.44, 1.125, -8.388), Vector3.new(15.2, 0.3, -8.145)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8641, function() local x = find(h, "PillarOut"); if not x then return end; x.Enabled = false end)
  task.delay(3.8641, function() local x = find(h, "PillarMid"); if not x then return end; x.Enabled = false end)
  task.delay(3.8641, function() local x = find(h, "PillarCore"); if not x then return end; x.Enabled = false end)
  task.delay(3.8855, function() local x = find(h, "Gear10"); local P = {Vector3.new(-10.271, 0.3, -13.7), Vector3.new(-10.913, 1.125, -13.744), Vector3.new(-11.555, 1.4, -13.788), Vector3.new(-12.197, 1.125, -13.832), Vector3.new(-12.839, 0.3, -13.875)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8855, function() local x = find(h, "Gear10Glow"); local P = {Vector3.new(-10.271, 0.3, -13.7), Vector3.new(-10.913, 1.125, -13.744), Vector3.new(-11.555, 1.4, -13.788), Vector3.new(-12.197, 1.125, -13.832), Vector3.new(-12.839, 0.3, -13.875)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8897, function() local x = find(h, "Gear3"); local P = {Vector3.new(10.524, 0.3, -13.137), Vector3.new(11.182, 1.125, -13.145), Vector3.new(11.839, 1.4, -13.154), Vector3.new(12.497, 1.125, -13.162), Vector3.new(13.155, 0.3, -13.171)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8897, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(10.524, 0.3, -13.137), Vector3.new(11.182, 1.125, -13.145), Vector3.new(11.839, 1.4, -13.154), Vector3.new(12.497, 1.125, -13.162), Vector3.new(13.155, 0.3, -13.171)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9004, function() local x = find(h, "Gear13"); local P = {Vector3.new(-3.003, 0.3, -26.129), Vector3.new(-3.191, 1.125, -26.95), Vector3.new(-3.379, 1.4, -27.771), Vector3.new(-3.566, 1.125, -28.591), Vector3.new(-3.754, 0.3, -29.412)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9004, function() local x = find(h, "Gear13Glow"); local P = {Vector3.new(-3.003, 0.3, -26.129), Vector3.new(-3.191, 1.125, -26.95), Vector3.new(-3.379, 1.4, -27.771), Vector3.new(-3.566, 1.125, -28.591), Vector3.new(-3.754, 0.3, -29.412)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9039, function() local x = find(h, "Gear12"); local P = {Vector3.new(-9.7, 0.3, -21.613), Vector3.new(-10.306, 1.125, -22.152), Vector3.new(-10.912, 1.4, -22.69), Vector3.new(-11.518, 1.125, -23.228), Vector3.new(-12.125, 0.3, -23.767)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9039, function() local x = find(h, "Gear12Glow"); local P = {Vector3.new(-9.7, 0.3, -21.613), Vector3.new(-10.306, 1.125, -22.152), Vector3.new(-10.912, 1.4, -22.69), Vector3.new(-11.518, 1.125, -23.228), Vector3.new(-12.125, 0.3, -23.767)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9145, function() local x = find(h, "Gear7"); local P = {Vector3.new(-1.758, 0.3, -0.294), Vector3.new(-1.868, 1.125, 0.5), Vector3.new(-1.978, 1.4, 1.294), Vector3.new(-2.088, 1.125, 2.088), Vector3.new(-2.198, 0.3, 2.882)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9145, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-1.758, 0.3, -0.294), Vector3.new(-1.868, 1.125, 0.5), Vector3.new(-1.978, 1.4, 1.294), Vector3.new(-2.088, 1.125, 2.088), Vector3.new(-2.198, 0.3, 2.882)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9291, function() local x = find(h, "Gear5"); local P = {Vector3.new(5.8, 0.3, -7.252), Vector3.new(6.163, 1.125, -6.892), Vector3.new(6.525, 1.4, -6.533), Vector3.new(6.888, 1.125, -6.174), Vector3.new(7.25, 0.3, -5.815)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9291, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(5.8, 0.3, -7.252), Vector3.new(6.163, 1.125, -6.892), Vector3.new(6.525, 1.4, -6.533), Vector3.new(6.888, 1.125, -6.174), Vector3.new(7.25, 0.3, -5.815)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9341, function() local x = find(h, "Quake4.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.9341, function() local x = find(h, "Quake4.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.9341, function() local x = find(h, "Quake4.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.9341, function() local x = find(h, "Quake4.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.9341, function() local x = find(h, "Quake4.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.9341, function() local x = find(h, "Quake4Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.9341, function() local x = find(h, "Quake4Sky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.9341, function() local x = find(h, "Quake4F.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.9341, function() local x = find(h, "Quake4F.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.9341, function() if h.screen == false then return end; camfx("shake", {amp = 0.35, freq = 24, time = 0.252}) end)
  task.delay(3.9516, function() local x = find(h, "Quake4.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.9646, function() local x = find(h, "Gear6"); local P = {Vector3.new(4.329, 0.3, -6.3), Vector3.new(4.6, 1.125, -5.881), Vector3.new(4.871, 1.4, -5.462), Vector3.new(5.141, 1.125, -5.043), Vector3.new(5.412, 0.3, -4.625)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9646, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(4.329, 0.3, -6.3), Vector3.new(4.6, 1.125, -5.881), Vector3.new(4.871, 1.4, -5.462), Vector3.new(5.141, 1.125, -5.043), Vector3.new(5.412, 0.3, -4.625)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9691, function() local x = find(h, "Quake4FDust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.0076, function() local x = find(h, "Gear2"); local P = {Vector3.new(6.206, 0.3, -19.71), Vector3.new(6.594, 1.125, -20.13), Vector3.new(6.982, 1.4, -20.549), Vector3.new(7.37, 1.125, -20.969), Vector3.new(7.758, 0.3, -21.388)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0076, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(6.206, 0.3, -19.71), Vector3.new(6.594, 1.125, -20.13), Vector3.new(6.982, 1.4, -20.549), Vector3.new(7.37, 1.125, -20.969), Vector3.new(7.758, 0.3, -21.388)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0391, function() local x = find(h, "Quake4.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.0566, function() local x = find(h, "Quake4.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.0741, function() local x = find(h, "Quake4Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(11) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.0916, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(4.0916, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(4.0916, function() local x = find(h, "Twist4.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(4.1027, function() local x = find(h, "Gear1"); local P = {Vector3.new(5.146, 1.145, -21.828), Vector3.new(5.187, 1.145, -21.897)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.1027, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(5.146, 1.145, -21.828), Vector3.new(5.187, 1.145, -21.897)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.1433, function() local x = find(h, "Gear9"); local P = {Vector3.new(-9.473, 0.824, -8.596), Vector3.new(-9.546, 0.824, -8.562)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.1433, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-9.473, 0.824, -8.596), Vector3.new(-9.546, 0.824, -8.562)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.1791, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(4.1791, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(4.1791, function() local x = find(h, "Twist5.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(4.1989, function() local x = find(h, "Gear1"); local P = {Vector3.new(5.187, 0.887, -21.897), Vector3.new(5.227, 0.887, -21.966)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.1989, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(5.187, 0.887, -21.897), Vector3.new(5.227, 0.887, -21.966)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.2143, function() local x = find(h, "Gear11"); local P = {Vector3.new(-12.183, 1.015, -15.839), Vector3.new(-12.26, 1.015, -15.857)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.2143, function() local x = find(h, "Gear11Glow"); local P = {Vector3.new(-12.183, 1.015, -15.839), Vector3.new(-12.26, 1.015, -15.857)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.2206, function() local x = find(h, "Gear0"); local P = {Vector3.new(-2.236, 1.047, -26.457), Vector3.new(-2.249, 1.047, -26.536)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.2206, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-2.236, 1.047, -26.457), Vector3.new(-2.249, 1.047, -26.536)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.2395, function() local x = find(h, "Gear9"); local P = {Vector3.new(-9.546, 0.657, -8.562), Vector3.new(-9.618, 0.657, -8.529)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.2395, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-9.546, 0.657, -8.562), Vector3.new(-9.618, 0.657, -8.529)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.2453, function() local x = find(h, "Gear8"); local P = {Vector3.new(-5.781, 1.224, 1.356), Vector3.new(-5.811, 1.224, 1.431)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.2453, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-5.781, 1.224, 1.356), Vector3.new(-5.811, 1.224, 1.431)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.2714, function() local x = find(h, "Gear4"); local P = {Vector3.new(15.2, 1.121, -8.145), Vector3.new(15.276, 1.121, -8.121)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.2714, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(15.2, 1.121, -8.145), Vector3.new(15.276, 1.121, -8.121)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.2952, function() local x = find(h, "Gear1"); local P = {Vector3.new(5.227, 0.709, -21.966), Vector3.new(5.267, 0.709, -22.035)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.2952, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(5.227, 0.709, -21.966), Vector3.new(5.267, 0.709, -22.035)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3055, function() local x = find(h, "Gear10"); local P = {Vector3.new(-12.839, 0.886, -13.875), Vector3.new(-12.919, 0.886, -13.881)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3055, function() local x = find(h, "Gear10Glow"); local P = {Vector3.new(-12.839, 0.886, -13.875), Vector3.new(-12.919, 0.886, -13.881)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3097, function() local x = find(h, "Gear3"); local P = {Vector3.new(13.155, 0.789, -13.171), Vector3.new(13.235, 0.789, -13.172)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3097, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(13.155, 0.789, -13.171), Vector3.new(13.235, 0.789, -13.172)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3106, function() local x = find(h, "Gear11"); local P = {Vector3.new(-12.26, 0.794, -15.857), Vector3.new(-12.338, 0.794, -15.875)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3106, function() local x = find(h, "Gear11Glow"); local P = {Vector3.new(-12.26, 0.794, -15.857), Vector3.new(-12.338, 0.794, -15.875)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3169, function() local x = find(h, "Gear0"); local P = {Vector3.new(-2.249, 0.823, -26.536), Vector3.new(-2.262, 0.823, -26.615)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3169, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-2.249, 0.823, -26.536), Vector3.new(-2.262, 0.823, -26.615)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3204, function() local x = find(h, "Gear13"); local P = {Vector3.new(-3.754, 0.796, -29.412), Vector3.new(-3.772, 0.796, -29.49)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3204, function() local x = find(h, "Gear13Glow"); local P = {Vector3.new(-3.754, 0.796, -29.412), Vector3.new(-3.772, 0.796, -29.49)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3239, function() local x = find(h, "Gear12"); local P = {Vector3.new(-12.125, 1.22, -23.767), Vector3.new(-12.185, 1.22, -23.82)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3239, function() local x = find(h, "Gear12Glow"); local P = {Vector3.new(-12.125, 1.22, -23.767), Vector3.new(-12.185, 1.22, -23.82)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3345, function() local x = find(h, "Gear7"); local P = {Vector3.new(-2.198, 1.189, 2.882), Vector3.new(-2.208, 1.189, 2.961)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3345, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-2.198, 1.189, 2.882), Vector3.new(-2.208, 1.189, 2.961)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3358, function() local x = find(h, "Gear9"); local P = {Vector3.new(-9.618, 0.543, -8.529), Vector3.new(-9.691, 0.543, -8.495)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3358, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-9.618, 0.543, -8.529), Vector3.new(-9.691, 0.543, -8.495)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3415, function() local x = find(h, "Gear8"); local P = {Vector3.new(-5.811, 0.951, 1.431), Vector3.new(-5.841, 0.951, 1.505)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3415, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-5.811, 0.951, 1.431), Vector3.new(-5.841, 0.951, 1.505)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3491, function() local x = find(h, "Gear5"); local P = {Vector3.new(7.25, 1.018, -5.815), Vector3.new(7.307, 1.018, -5.758)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3491, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(7.25, 1.018, -5.815), Vector3.new(7.307, 1.018, -5.758)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3676, function() local x = find(h, "Gear4"); local P = {Vector3.new(15.276, 0.877, -8.121), Vector3.new(15.353, 0.877, -8.097)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3676, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(15.276, 0.877, -8.121), Vector3.new(15.353, 0.877, -8.097)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3846, function() local x = find(h, "Gear6"); local P = {Vector3.new(5.412, 0.977, -4.625), Vector3.new(5.455, 0.977, -4.557)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3846, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(5.412, 0.977, -4.625), Vector3.new(5.455, 0.977, -4.557)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3914, function() local x = find(h, "Gear1"); local P = {Vector3.new(5.267, 0.499, -22.035), Vector3.new(5.307, 0.499, -22.104)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3914, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(5.267, 0.499, -22.035), Vector3.new(5.307, 0.499, -22.104)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4017, function() local x = find(h, "Gear10"); local P = {Vector3.new(-12.919, 0.707, -13.881), Vector3.new(-12.998, 0.707, -13.886)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4017, function() local x = find(h, "Gear10Glow"); local P = {Vector3.new(-12.919, 0.707, -13.881), Vector3.new(-12.998, 0.707, -13.886)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4059, function() local x = find(h, "Gear3"); local P = {Vector3.new(13.235, 0.633, -13.172), Vector3.new(13.315, 0.633, -13.173)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4059, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(13.235, 0.633, -13.172), Vector3.new(13.315, 0.633, -13.173)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4068, function() local x = find(h, "Gear11"); local P = {Vector3.new(-12.338, 0.642, -15.875), Vector3.new(-12.416, 0.642, -15.893)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4068, function() local x = find(h, "Gear11Glow"); local P = {Vector3.new(-12.338, 0.642, -15.875), Vector3.new(-12.416, 0.642, -15.893)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4131, function() local x = find(h, "Gear0"); local P = {Vector3.new(-2.262, 0.669, -26.615), Vector3.new(-2.275, 0.669, -26.694)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4131, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-2.262, 0.669, -26.615), Vector3.new(-2.275, 0.669, -26.694)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4166, function() local x = find(h, "Gear13"); local P = {Vector3.new(-3.772, 0.637, -29.49), Vector3.new(-3.79, 0.637, -29.568)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4166, function() local x = find(h, "Gear13Glow"); local P = {Vector3.new(-3.772, 0.637, -29.49), Vector3.new(-3.79, 0.637, -29.568)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4201, function() local x = find(h, "Gear12"); local P = {Vector3.new(-12.185, 0.949, -23.82), Vector3.new(-12.244, 0.949, -23.873)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4201, function() local x = find(h, "Gear12Glow"); local P = {Vector3.new(-12.185, 0.949, -23.82), Vector3.new(-12.244, 0.949, -23.873)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4276, function() local x = find(h, "Gear2"); local P = {Vector3.new(7.758, 0.976, -21.388), Vector3.new(7.812, 0.976, -21.447)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4276, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(7.758, 0.976, -21.388), Vector3.new(7.812, 0.976, -21.447)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4308, function() local x = find(h, "Gear7"); local P = {Vector3.new(-2.208, 0.919, 2.961), Vector3.new(-2.219, 0.919, 3.041)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4308, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-2.208, 0.919, 2.961), Vector3.new(-2.219, 0.919, 3.041)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4320, function() local x = find(h, "Gear9"); local P = {Vector3.new(-9.691, 0.407, -8.495), Vector3.new(-9.763, 0.407, -8.461)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4320, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-9.691, 0.407, -8.495), Vector3.new(-9.763, 0.407, -8.461)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4378, function() local x = find(h, "Gear8"); local P = {Vector3.new(-5.841, 0.763, 1.505), Vector3.new(-5.87, 0.763, 1.579)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4378, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-5.841, 0.763, 1.505), Vector3.new(-5.87, 0.763, 1.579)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4453, function() local x = find(h, "Gear5"); local P = {Vector3.new(7.307, 0.796, -5.758), Vector3.new(7.364, 0.796, -5.702)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4453, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(7.307, 0.796, -5.758), Vector3.new(7.364, 0.796, -5.702)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4639, function() local x = find(h, "Gear4"); local P = {Vector3.new(15.353, 0.709, -8.097), Vector3.new(15.429, 0.709, -8.072)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4639, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(15.353, 0.709, -8.097), Vector3.new(15.429, 0.709, -8.072)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4808, function() local x = find(h, "Gear6"); local P = {Vector3.new(5.455, 0.773, -4.557), Vector3.new(5.499, 0.773, -4.49)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4808, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(5.455, 0.773, -4.557), Vector3.new(5.499, 0.773, -4.49)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4980, function() local x = find(h, "Gear10"); local P = {Vector3.new(-12.998, 0.584, -13.886), Vector3.new(-13.078, 0.584, -13.892)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.4980, function() local x = find(h, "Gear10Glow"); local P = {Vector3.new(-12.998, 0.584, -13.886), Vector3.new(-13.078, 0.584, -13.892)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5022, function() local x = find(h, "Gear3"); local P = {Vector3.new(13.315, 0.525, -13.173), Vector3.new(13.395, 0.525, -13.174)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5022, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(13.315, 0.525, -13.173), Vector3.new(13.395, 0.525, -13.174)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5031, function() local x = find(h, "Gear11"); local P = {Vector3.new(-12.416, 0.462, -15.893), Vector3.new(-12.494, 0.462, -15.912)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5031, function() local x = find(h, "Gear11Glow"); local P = {Vector3.new(-12.416, 0.462, -15.893), Vector3.new(-12.494, 0.462, -15.912)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5094, function() local x = find(h, "Gear0"); local P = {Vector3.new(-2.275, 0.487, -26.694), Vector3.new(-2.288, 0.487, -26.772)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5094, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-2.275, 0.487, -26.694), Vector3.new(-2.288, 0.487, -26.772)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5129, function() local x = find(h, "Gear13"); local P = {Vector3.new(-3.79, 0.528, -29.568), Vector3.new(-3.807, 0.528, -29.646)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5129, function() local x = find(h, "Gear13Glow"); local P = {Vector3.new(-3.79, 0.528, -29.568), Vector3.new(-3.807, 0.528, -29.646)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5164, function() local x = find(h, "Gear12"); local P = {Vector3.new(-12.244, 0.761, -23.873), Vector3.new(-12.304, 0.761, -23.926)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5164, function() local x = find(h, "Gear12Glow"); local P = {Vector3.new(-12.244, 0.761, -23.873), Vector3.new(-12.304, 0.761, -23.926)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5239, function() local x = find(h, "Gear2"); local P = {Vector3.new(7.812, 0.772, -21.447), Vector3.new(7.866, 0.772, -21.505)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5239, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(7.812, 0.772, -21.447), Vector3.new(7.866, 0.772, -21.505)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5270, function() local x = find(h, "Gear7"); local P = {Vector3.new(-2.219, 0.732, 3.041), Vector3.new(-2.23, 0.732, 3.12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5270, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-2.219, 0.732, 3.041), Vector3.new(-2.23, 0.732, 3.12)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5340, function() local x = find(h, "Gear8"); local P = {Vector3.new(-5.87, 0.541, 1.579), Vector3.new(-5.9, 0.541, 1.653)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5340, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-5.87, 0.541, 1.579), Vector3.new(-5.9, 0.541, 1.653)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5416, function() local x = find(h, "Gear5"); local P = {Vector3.new(7.364, 0.644, -5.702), Vector3.new(7.421, 0.644, -5.646)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5416, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(7.364, 0.644, -5.702), Vector3.new(7.421, 0.644, -5.646)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5601, function() local x = find(h, "Gear4"); local P = {Vector3.new(15.429, 0.51, -8.072), Vector3.new(15.505, 0.51, -8.048)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5601, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(15.429, 0.51, -8.072), Vector3.new(15.505, 0.51, -8.048)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5771, function() local x = find(h, "Gear6"); local P = {Vector3.new(5.499, 0.632, -4.49), Vector3.new(5.542, 0.632, -4.423)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5771, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(5.499, 0.632, -4.49), Vector3.new(5.542, 0.632, -4.423)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5942, function() local x = find(h, "Gear10"); local P = {Vector3.new(-13.078, 0.438, -13.892), Vector3.new(-13.158, 0.438, -13.897)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5942, function() local x = find(h, "Gear10Glow"); local P = {Vector3.new(-13.078, 0.438, -13.892), Vector3.new(-13.158, 0.438, -13.897)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5984, function() local x = find(h, "Gear3"); local P = {Vector3.new(13.395, 0.397, -13.174), Vector3.new(13.475, 0.397, -13.175)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.5984, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(13.395, 0.397, -13.174), Vector3.new(13.475, 0.397, -13.175)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.6091, function() local x = find(h, "Gear13"); local P = {Vector3.new(-3.807, 0.399, -29.646), Vector3.new(-3.825, 0.399, -29.724)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.6091, function() local x = find(h, "Gear13Glow"); local P = {Vector3.new(-3.807, 0.399, -29.646), Vector3.new(-3.825, 0.399, -29.724)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.6126, function() local x = find(h, "Gear12"); local P = {Vector3.new(-12.304, 0.54, -23.926), Vector3.new(-12.364, 0.54, -23.979)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.6126, function() local x = find(h, "Gear12Glow"); local P = {Vector3.new(-12.304, 0.54, -23.926), Vector3.new(-12.364, 0.54, -23.979)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.6201, function() local x = find(h, "Gear2"); local P = {Vector3.new(7.866, 0.631, -21.505), Vector3.new(7.921, 0.631, -21.564)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.6201, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(7.866, 0.631, -21.505), Vector3.new(7.921, 0.631, -21.564)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.6233, function() local x = find(h, "Gear7"); local P = {Vector3.new(-2.23, 0.512, 3.12), Vector3.new(-2.241, 0.512, 3.199)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.6233, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-2.23, 0.512, 3.12), Vector3.new(-2.241, 0.512, 3.199)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.6378, function() local x = find(h, "Gear5"); local P = {Vector3.new(7.421, 0.463, -5.646), Vector3.new(7.478, 0.463, -5.589)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.6378, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(7.421, 0.463, -5.646), Vector3.new(7.478, 0.463, -5.589)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.6733, function() local x = find(h, "Gear6"); local P = {Vector3.new(5.542, 0.466, -4.423), Vector3.new(5.585, 0.466, -4.356)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.6733, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(5.542, 0.466, -4.423), Vector3.new(5.585, 0.466, -4.356)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.7164, function() local x = find(h, "Gear2"); local P = {Vector3.new(7.921, 0.465, -21.564), Vector3.new(7.975, 0.465, -21.623)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.7164, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(7.921, 0.465, -21.564), Vector3.new(7.975, 0.465, -21.623)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(5.3459, function() local x = find(h, "HouseGlow"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Transparency = 0.25}):Play() end)
  task.delay(5.5209, function() local x = find(h, "House"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.5209, function() local x = find(h, "HouseGlow"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(6.0774, function() local x = find(h, "GearBolt11"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0388, 0.0591, 0.0448)}):Play() end)
  task.delay(6.2226, function() local x = find(h, "GearBolt12"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0375, 0.0571, 0.0433)}):Play() end)
  task.delay(6.2359, function() local x = find(h, "GearBolt13"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0368, 0.0561, 0.0425)}):Play() end)
  task.delay(6.2408, function() local x = find(h, "GearBolt9"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0286, 0.0436, 0.033)}):Play() end)
  task.delay(6.2627, function() local x = find(h, "GearBolt4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0248, 0.0377, 0.0286)}):Play() end)
  task.delay(6.2648, function() local x = find(h, "GearBolt7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0243, 0.0371, 0.0281)}):Play() end)
  task.delay(6.2713, function() local x = find(h, "GearBolt8"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0291, 0.0444, 0.0336)}):Play() end)
  task.delay(6.4629, function() local x = find(h, "GearBolt5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0246, 0.0375, 0.0284)}):Play() end)
  task.delay(6.4884, function() local x = find(h, "GearBolt6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0321, 0.0489, 0.0371)}):Play() end)
  task.delay(6.4902, function() local x = find(h, "GearBolt0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0271, 0.0413, 0.0313)}):Play() end)
  task.delay(6.5233, function() local x = find(h, "GearBolt2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0303, 0.0462, 0.035)}):Play() end)
  task.delay(6.5709, function() local x = find(h, "ScarRim"); TweenService:Create(x, TweenInfo.new(2.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.0591, -3.6815, -13.0643, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907) or CFrame.new(0.0591, -3.6815, -13.0643, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907)}):Play() end)
  task.delay(6.5709, function() local x = find(h, "Gear0"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1495, 0.0247, 0.148)}):Play() end)
  task.delay(6.5709, function() local x = find(h, "Gear0Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1495, 0.0247, 0.148)}):Play() end)
  task.delay(6.6066, function() local x = find(h, "GearBolt1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0369, 0.0563, 0.0426)}):Play() end)
  task.delay(6.6067, function() local x = find(h, "ScarChip7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1428, 0.0692, 0.0875)}):Play() end)
  task.delay(6.6207, function() local x = find(h, "ScarChip25"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1442, 0.1245, 0.1187)}):Play() end)
  task.delay(6.6388, function() local x = find(h, "ScarChip5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1493, 0.1288, 0.1229)}):Play() end)
  task.delay(6.6409, function() local x = find(h, "Gear1"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1726, 0.0259, 0.1726)}):Play() end)
  task.delay(6.6409, function() local x = find(h, "Gear1Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1726, 0.0259, 0.1726)}):Play() end)
  task.delay(6.6619, function() local x = find(h, "GearBolt10"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.036, 0.0548, 0.0415)}):Play() end)
  task.delay(6.6776, function() local x = find(h, "ScarChip22"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1921, 0.0931, 0.1177)}):Play() end)
  task.delay(6.6788, function() local x = find(h, "ScarChip21"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0826, 0.0653, 0.0775)}):Play() end)
  task.delay(6.6953, function() local x = find(h, "ScarChip15"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1463, 0.1263, 0.1205)}):Play() end)
  task.delay(6.6997, function() local x = find(h, "ScarChip18"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0876, 0.1126, 0.1238)}):Play() end)
  task.delay(6.7109, function() local x = find(h, "Gear2"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1363, 0.0225, 0.1349)}):Play() end)
  task.delay(6.7109, function() local x = find(h, "Gear2Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1363, 0.0225, 0.1349)}):Play() end)
  task.delay(6.7310, function() local x = find(h, "ScarChip3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.099, 0.1272, 0.1399)}):Play() end)
  task.delay(6.7387, function() local x = find(h, "GearBolt3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0379, 0.0577, 0.0437)}):Play() end)
  task.delay(6.7672, function() local x = find(h, "ScarChip2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1522, 0.0738, 0.0932)}):Play() end)
  task.delay(6.7809, function() local x = find(h, "Gear3"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1047, 0.0157, 0.1047)}):Play() end)
  task.delay(6.7809, function() local x = find(h, "Gear3Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1047, 0.0157, 0.1047)}):Play() end)
  task.delay(6.7901, function() local x = find(h, "ScarChip14"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1954, 0.0663, 0.1782)}):Play() end)
  task.delay(6.7924, function() local x = find(h, "ScarChip20"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1443, 0.1246, 0.1188)}):Play() end)
  task.delay(6.8509, function() local x = find(h, "Gear4"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1631, 0.027, 0.1614)}):Play() end)
  task.delay(6.8509, function() local x = find(h, "Gear4Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1631, 0.027, 0.1614)}):Play() end)
  task.delay(6.8582, function() local x = find(h, "ScarChip4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.2036, 0.0692, 0.1857)}):Play() end)
  task.delay(6.8747, function() local x = find(h, "ScarChip12"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0799, 0.0387, 0.049)}):Play() end)
  task.delay(6.9209, function() local x = find(h, "ScarCrack0"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(6.9209, function() local x = find(h, "ScarCrack1"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(6.9209, function() local x = find(h, "ScarCrack2"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(6.9209, function() local x = find(h, "ScarCrack3"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(6.9209, function() local x = find(h, "Gear5"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1482, 0.0223, 0.1482)}):Play() end)
  task.delay(6.9209, function() local x = find(h, "Gear5Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1482, 0.0223, 0.1482)}):Play() end)
  task.delay(6.9370, function() local x = find(h, "ScarChip11"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.092, 0.0727, 0.0863)}):Play() end)
  task.delay(6.9819, function() local x = find(h, "ScarChip23"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0655, 0.0842, 0.0926)}):Play() end)
  task.delay(6.9909, function() local x = find(h, "Gear6"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1365, 0.0226, 0.1351)}):Play() end)
  task.delay(6.9909, function() local x = find(h, "Gear6Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1365, 0.0226, 0.1351)}):Play() end)
  task.delay(7.0379, function() local x = find(h, "ScarChip9"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1851, 0.0629, 0.1688)}):Play() end)
  task.delay(7.0609, function() local x = find(h, "Gear7"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1808, 0.0272, 0.1808)}):Play() end)
  task.delay(7.0609, function() local x = find(h, "Gear7Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1808, 0.0272, 0.1808)}):Play() end)
  task.delay(7.0959, function() local x = find(h, "Gear0"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0959, function() local x = find(h, "Gear0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1305, function() local x = find(h, "ScarChip8"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1338, 0.1719, 0.1891)}):Play() end)
  task.delay(7.1309, function() local x = find(h, "Gear8"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1823, 0.0301, 0.1804)}):Play() end)
  task.delay(7.1309, function() local x = find(h, "Gear8Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1823, 0.0301, 0.1804)}):Play() end)
  task.delay(7.1316, function() local x = find(h, "ScarChip16"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.174, 0.1376, 0.1632)}):Play() end)
  task.delay(7.1512, function() local x = find(h, "ScarChip0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0801, 0.0691, 0.066)}):Play() end)
  task.delay(7.1548, function() local x = find(h, "ScarChip24"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1043, 0.0354, 0.0951)}):Play() end)
  task.delay(7.1659, function() local x = find(h, "Gear1"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1659, function() local x = find(h, "Gear1Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1767, function() local x = find(h, "ScarChip1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1628, 0.1288, 0.1527)}):Play() end)
  task.delay(7.1860, function() local x = find(h, "ScarChip10"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.063, 0.0543, 0.0518)}):Play() end)
  task.delay(7.2009, function() local x = find(h, "Gear9"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1113, 0.0167, 0.1113)}):Play() end)
  task.delay(7.2009, function() local x = find(h, "Gear9Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1113, 0.0167, 0.1113)}):Play() end)
  task.delay(7.2037, function() local x = find(h, "ScarChip13"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1276, 0.1639, 0.1803)}):Play() end)
  task.delay(7.2203, function() local x = find(h, "ScarChip17"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1871, 0.0907, 0.1146)}):Play() end)
  task.delay(7.2206, function() local x = find(h, "ScarChip19"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1697, 0.0576, 0.1547)}):Play() end)
  task.delay(7.2359, function() local x = find(h, "Gear2"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.2359, function() local x = find(h, "Gear2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.2623, function() local x = find(h, "ScarChip6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1834, 0.145, 0.172)}):Play() end)
  task.delay(7.2709, function() local x = find(h, "Gear10"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1196, 0.0198, 0.1183)}):Play() end)
  task.delay(7.2709, function() local x = find(h, "Gear10Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1196, 0.0198, 0.1183)}):Play() end)
  task.delay(7.3059, function() local x = find(h, "Gear3"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.3059, function() local x = find(h, "Gear3Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.3409, function() local x = find(h, "Gear11"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1476, 0.0222, 0.1476)}):Play() end)
  task.delay(7.3409, function() local x = find(h, "Gear11Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1476, 0.0222, 0.1476)}):Play() end)
  task.delay(7.3759, function() local x = find(h, "Gear4"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.3759, function() local x = find(h, "Gear4Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.4109, function() local x = find(h, "Gear12"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1816, 0.03, 0.1797)}):Play() end)
  task.delay(7.4109, function() local x = find(h, "Gear12Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1816, 0.03, 0.1797)}):Play() end)
  task.delay(7.4459, function() local x = find(h, "Gear5"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.4459, function() local x = find(h, "Gear5Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.4809, function() local x = find(h, "Gear13"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1059, 0.0159, 0.1059)}):Play() end)
  task.delay(7.4809, function() local x = find(h, "Gear13Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1059, 0.0159, 0.1059)}):Play() end)
  task.delay(7.5159, function() local x = find(h, "Gear6"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.5159, function() local x = find(h, "Gear6Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.5859, function() local x = find(h, "Gear7"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.5859, function() local x = find(h, "Gear7Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.6559, function() local x = find(h, "Gear8"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.6559, function() local x = find(h, "Gear8Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.7259, function() local x = find(h, "Gear9"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.7259, function() local x = find(h, "Gear9Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.7959, function() local x = find(h, "Gear10"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.7959, function() local x = find(h, "Gear10Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.8659, function() local x = find(h, "Gear11"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.8659, function() local x = find(h, "Gear11Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.9359, function() local x = find(h, "Gear12"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.9359, function() local x = find(h, "Gear12Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.9709, function() local x = find(h, "GearBolt0"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.9709, function() local x = find(h, "GearBolt1"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.9709, function() local x = find(h, "GearBolt2"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.9709, function() local x = find(h, "GearBolt3"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.9709, function() local x = find(h, "GearBolt4"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.9709, function() local x = find(h, "GearBolt5"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.9709, function() local x = find(h, "GearBolt6"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.9709, function() local x = find(h, "GearBolt7"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.9709, function() local x = find(h, "GearBolt8"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.9709, function() local x = find(h, "GearBolt9"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.9709, function() local x = find(h, "GearBolt10"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.9709, function() local x = find(h, "GearBolt11"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.9709, function() local x = find(h, "GearBolt12"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.9709, function() local x = find(h, "GearBolt13"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.0059, function() local x = find(h, "Gear13"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.0059, function() local x = find(h, "Gear13Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip0"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip1"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip2"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip3"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip4"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip5"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip6"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip7"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip8"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip9"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip10"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip11"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip12"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip13"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip14"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip15"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip16"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip17"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip18"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip19"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip20"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip21"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip22"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip23"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip24"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.4959, function() local x = find(h, "ScarChip25"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.6709, function() local x = find(h, "ScarRim"); if not x then return end; x.Transparency = 1 end)
  task.delay(9.20 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M