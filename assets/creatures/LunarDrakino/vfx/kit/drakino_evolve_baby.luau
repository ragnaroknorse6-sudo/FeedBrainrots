-- EvolveEggToBaby: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "EvolveEggToBaby", DURATION = 5.32}
M.NEEDS = {textures = {"sim:beam_energy__vt", "sim:beam_paint__vt", "sim:crack_glow", "sim:crack_glow__em", "sim:glow_falloff", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:ring_cel_4x4", "sim:ring_paint_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle"}, meshes = {"sim:dome", "sim:plane", "sim:rock_0", "sim:rock_1", "sim:rock_2", "sim:rock_3", "sim:rock_4", "sim:star5"}}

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
  I[1] = Instance.new("Part"); I[1].Name = "Hop0"
  I[1]:SetAttribute("SimPath", "Hop0")
  soft(I[1], "CFrame", CFrame.new(0, 0.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(1, 0.1, 1))
  soft(I[1], "Transparency", 1)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("Attachment"); I[2].Name = "A"
  I[2]:SetAttribute("SimPath", "Hop0.A")
  soft(I[2], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[2].Parent = I[1]
  I[3] = Instance.new("ParticleEmitter"); I[3].Name = "Ring"
  I[3]:SetAttribute("SimPath", "Hop0.A.Ring")
  soft(I[3], "Brightness", 7)
  soft(I[3], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[3], "Enabled", true)
  soft(I[3], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[3], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[3], "FlipbookBlendFrames", false)
  soft(I[3], "Lifetime", NumberRange.new(0.525, 0.525))
  soft(I[3], "LightEmission", 0.5)
  soft(I[3], "LightInfluence", 0)
  soft(I[3], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[3], "Rate", 0)
  soft(I[3], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 3, 0)}))
  soft(I[3], "Speed", NumberRange.new(0.0074, 0.0074))
  I[3].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[3], "ZOffset", 0.3)
  I[3].Rate = 0
  I[3].Parent = I[2]
  I[4] = Instance.new("ParticleEmitter"); I[4].Name = "Ring2"
  I[4]:SetAttribute("SimPath", "Hop0.A.Ring2")
  soft(I[4], "Brightness", 7)
  soft(I[4], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[4], "Enabled", true)
  soft(I[4], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[4], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[4], "FlipbookBlendFrames", false)
  soft(I[4], "Lifetime", NumberRange.new(0.6825, 0.6825))
  soft(I[4], "LightEmission", 0.2)
  soft(I[4], "LightInfluence", 0)
  soft(I[4], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[4], "Rate", 0)
  soft(I[4], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(1, 2.1, 0)}))
  soft(I[4], "Speed", NumberRange.new(0.0074, 0.0074))
  I[4].Texture = tex(assets, "sim:ring_cel_4x4")
  soft(I[4], "ZOffset", 0.2)
  I[4].Rate = 0
  I[4].Parent = I[2]
  I[5] = Instance.new("Part"); I[5].Name = "Hop1"
  I[5]:SetAttribute("SimPath", "Hop1")
  soft(I[5], "CFrame", CFrame.new(0, 0.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[5], "Size", Vector3.new(1, 0.1, 1))
  soft(I[5], "Transparency", 1)
  I[5].Anchored = true; I[5].CanCollide = false; I[5].CanQuery = false; I[5].CanTouch = false; I[5].CastShadow = false
  I[5].Parent = folder
  I[6] = Instance.new("Attachment"); I[6].Name = "A"
  I[6]:SetAttribute("SimPath", "Hop1.A")
  soft(I[6], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[6].Parent = I[5]
  I[7] = Instance.new("ParticleEmitter"); I[7].Name = "Ring"
  I[7]:SetAttribute("SimPath", "Hop1.A.Ring")
  soft(I[7], "Brightness", 7)
  soft(I[7], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[7], "Enabled", true)
  soft(I[7], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[7], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[7], "FlipbookBlendFrames", false)
  soft(I[7], "Lifetime", NumberRange.new(0.525, 0.525))
  soft(I[7], "LightEmission", 0.5)
  soft(I[7], "LightInfluence", 0)
  soft(I[7], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[7], "Rate", 0)
  soft(I[7], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.0625, 0), NumberSequenceKeypoint.new(1, 4.25, 0)}))
  soft(I[7], "Speed", NumberRange.new(0.0074, 0.0074))
  I[7].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[7], "ZOffset", 0.3)
  I[7].Rate = 0
  I[7].Parent = I[6]
  I[8] = Instance.new("ParticleEmitter"); I[8].Name = "Ring2"
  I[8]:SetAttribute("SimPath", "Hop1.A.Ring2")
  soft(I[8], "Brightness", 7)
  soft(I[8], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[8], "Enabled", true)
  soft(I[8], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[8], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[8], "FlipbookBlendFrames", false)
  soft(I[8], "Lifetime", NumberRange.new(0.6825, 0.6825))
  soft(I[8], "LightEmission", 0.2)
  soft(I[8], "LightInfluence", 0)
  soft(I[8], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[8], "Rate", 0)
  soft(I[8], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6375, 0), NumberSequenceKeypoint.new(1, 2.975, 0)}))
  soft(I[8], "Speed", NumberRange.new(0.0074, 0.0074))
  I[8].Texture = tex(assets, "sim:ring_cel_4x4")
  soft(I[8], "ZOffset", 0.2)
  I[8].Rate = 0
  I[8].Parent = I[6]
  I[9] = Instance.new("Part"); I[9].Name = "Hop2"
  I[9]:SetAttribute("SimPath", "Hop2")
  soft(I[9], "CFrame", CFrame.new(0, 0.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[9], "Size", Vector3.new(1, 0.1, 1))
  soft(I[9], "Transparency", 1)
  I[9].Anchored = true; I[9].CanCollide = false; I[9].CanQuery = false; I[9].CanTouch = false; I[9].CastShadow = false
  I[9].Parent = folder
  I[10] = Instance.new("Attachment"); I[10].Name = "A"
  I[10]:SetAttribute("SimPath", "Hop2.A")
  soft(I[10], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[10].Parent = I[9]
  I[11] = Instance.new("ParticleEmitter"); I[11].Name = "Ring"
  I[11]:SetAttribute("SimPath", "Hop2.A.Ring")
  soft(I[11], "Brightness", 7)
  soft(I[11], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[11], "Enabled", true)
  soft(I[11], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[11], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[11], "FlipbookBlendFrames", false)
  soft(I[11], "Lifetime", NumberRange.new(0.525, 0.525))
  soft(I[11], "LightEmission", 0.5)
  soft(I[11], "LightInfluence", 0)
  soft(I[11], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[11], "Rate", 0)
  soft(I[11], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.375, 0), NumberSequenceKeypoint.new(1, 5.5, 0)}))
  soft(I[11], "Speed", NumberRange.new(0.0074, 0.0074))
  I[11].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[11], "ZOffset", 0.3)
  I[11].Rate = 0
  I[11].Parent = I[10]
  I[12] = Instance.new("ParticleEmitter"); I[12].Name = "Ring2"
  I[12]:SetAttribute("SimPath", "Hop2.A.Ring2")
  soft(I[12], "Brightness", 7)
  soft(I[12], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[12], "Enabled", true)
  soft(I[12], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[12], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[12], "FlipbookBlendFrames", false)
  soft(I[12], "Lifetime", NumberRange.new(0.6825, 0.6825))
  soft(I[12], "LightEmission", 0.2)
  soft(I[12], "LightInfluence", 0)
  soft(I[12], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[12], "Rate", 0)
  soft(I[12], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.825, 0), NumberSequenceKeypoint.new(1, 3.85, 0)}))
  soft(I[12], "Speed", NumberRange.new(0.0074, 0.0074))
  I[12].Texture = tex(assets, "sim:ring_cel_4x4")
  soft(I[12], "ZOffset", 0.2)
  I[12].Rate = 0
  I[12].Parent = I[10]
  I[13] = meshPart(assets, "sim:plane"); I[13].Name = "Cracks"
  I[13]:SetAttribute("SimPath", "Cracks")
  soft(I[13], "CFrame", CFrame.new(0, 0.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[13], "Size", Vector3.new(9, 0.05, 9))
  soft(I[13], "Color", Color3.new(1, 1, 1))
  soft(I[13], "Material", Enum.Material.SmoothPlastic)
  soft(I[13], "Transparency", 1)
  pcall(function() I[13].DoubleSided = true end)
  I[13].Anchored = true; I[13].CanCollide = false; I[13].CanQuery = false; I[13].CanTouch = false; I[13].CastShadow = false
  I[13].Parent = folder
  I[14] = Instance.new("SurfaceAppearance"); I[14].Name = "Look"
  I[14]:SetAttribute("SimPath", "Cracks.Look")
  soft(I[14], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[14], "Color", Color3.new(0.28, 0.52, 1))
  I[14].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[14], tex(assets, "sim:crack_glow__em"))
  soft(I[14], "EmissiveStrength", 4)
  soft(I[14], "EmissiveTint", Color3.new(0.28, 0.52, 1))
  I[14].Parent = I[13]
  I[15] = Instance.new("Part"); I[15].Name = "D0"
  I[15]:SetAttribute("SimPath", "D0")
  soft(I[15], "CFrame", CFrame.new(-5.2, 4, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[15], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[15], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[15], "Material", Enum.Material.Neon)
  soft(I[15], "Transparency", 1)
  soft(I[15], "Shape", Enum.PartType.Ball)
  I[15].Anchored = true; I[15].CanCollide = false; I[15].CanQuery = false; I[15].CanTouch = false; I[15].CastShadow = false
  I[15].Parent = folder
  I[16] = Instance.new("Attachment"); I[16].Name = "A"
  I[16]:SetAttribute("SimPath", "D0.A")
  soft(I[16], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[16].Parent = I[15]
  I[17] = Instance.new("ParticleEmitter"); I[17].Name = "Tw"
  I[17]:SetAttribute("SimPath", "D0.A.Tw")
  soft(I[17], "Brightness", 4)
  soft(I[17], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[17], "Enabled", true)
  soft(I[17], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[17], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[17], "FlipbookStartRandom", true)
  soft(I[17], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[17], "LightEmission", 1)
  soft(I[17], "LightInfluence", 0)
  soft(I[17], "LockedToPart", true)
  soft(I[17], "Rate", 0)
  soft(I[17], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 0.36, 0)}))
  soft(I[17], "Speed", NumberRange.new(0, 0))
  I[17].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[17], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[17].Rate = 0
  I[17].Parent = I[16]
  I[18] = Instance.new("Part"); I[18].Name = "D1"
  I[18]:SetAttribute("SimPath", "D1")
  soft(I[18], "CFrame", CFrame.new(-4, 2.9, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[18], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[18], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[18], "Material", Enum.Material.Neon)
  soft(I[18], "Transparency", 1)
  soft(I[18], "Shape", Enum.PartType.Ball)
  I[18].Anchored = true; I[18].CanCollide = false; I[18].CanQuery = false; I[18].CanTouch = false; I[18].CastShadow = false
  I[18].Parent = folder
  I[19] = Instance.new("Attachment"); I[19].Name = "A"
  I[19]:SetAttribute("SimPath", "D1.A")
  soft(I[19], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[19].Parent = I[18]
  I[20] = Instance.new("ParticleEmitter"); I[20].Name = "Tw"
  I[20]:SetAttribute("SimPath", "D1.A.Tw")
  soft(I[20], "Brightness", 4)
  soft(I[20], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[20], "Enabled", true)
  soft(I[20], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[20], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[20], "FlipbookStartRandom", true)
  soft(I[20], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[20], "LightEmission", 1)
  soft(I[20], "LightInfluence", 0)
  soft(I[20], "LockedToPart", true)
  soft(I[20], "Rate", 0)
  soft(I[20], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 0.36, 0)}))
  soft(I[20], "Speed", NumberRange.new(0, 0))
  I[20].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[20], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[20].Rate = 0
  I[20].Parent = I[19]
  I[21] = Instance.new("Part"); I[21].Name = "D2"
  I[21]:SetAttribute("SimPath", "D2")
  soft(I[21], "CFrame", CFrame.new(-2.6, 2.8, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[21], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[21], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[21], "Material", Enum.Material.Neon)
  soft(I[21], "Transparency", 1)
  soft(I[21], "Shape", Enum.PartType.Ball)
  I[21].Anchored = true; I[21].CanCollide = false; I[21].CanQuery = false; I[21].CanTouch = false; I[21].CastShadow = false
  I[21].Parent = folder
  I[22] = Instance.new("Attachment"); I[22].Name = "A"
  I[22]:SetAttribute("SimPath", "D2.A")
  soft(I[22], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[22].Parent = I[21]
  I[23] = Instance.new("ParticleEmitter"); I[23].Name = "Tw"
  I[23]:SetAttribute("SimPath", "D2.A.Tw")
  soft(I[23], "Brightness", 4)
  soft(I[23], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[23], "Enabled", true)
  soft(I[23], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[23], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[23], "FlipbookStartRandom", true)
  soft(I[23], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[23], "LightEmission", 1)
  soft(I[23], "LightInfluence", 0)
  soft(I[23], "LockedToPart", true)
  soft(I[23], "Rate", 0)
  soft(I[23], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 0.36, 0)}))
  soft(I[23], "Speed", NumberRange.new(0, 0))
  I[23].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[23], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[23].Rate = 0
  I[23].Parent = I[22]
  I[24] = Instance.new("Part"); I[24].Name = "D3"
  I[24]:SetAttribute("SimPath", "D3")
  soft(I[24], "CFrame", CFrame.new(-1.2, 3.5, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[24], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[24], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[24], "Material", Enum.Material.Neon)
  soft(I[24], "Transparency", 1)
  soft(I[24], "Shape", Enum.PartType.Ball)
  I[24].Anchored = true; I[24].CanCollide = false; I[24].CanQuery = false; I[24].CanTouch = false; I[24].CastShadow = false
  I[24].Parent = folder
  I[25] = Instance.new("Attachment"); I[25].Name = "A"
  I[25]:SetAttribute("SimPath", "D3.A")
  soft(I[25], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[25].Parent = I[24]
  I[26] = Instance.new("ParticleEmitter"); I[26].Name = "Tw"
  I[26]:SetAttribute("SimPath", "D3.A.Tw")
  soft(I[26], "Brightness", 4)
  soft(I[26], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[26], "Enabled", true)
  soft(I[26], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[26], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[26], "FlipbookStartRandom", true)
  soft(I[26], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[26], "LightEmission", 1)
  soft(I[26], "LightInfluence", 0)
  soft(I[26], "LockedToPart", true)
  soft(I[26], "Rate", 0)
  soft(I[26], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 0.36, 0)}))
  soft(I[26], "Speed", NumberRange.new(0, 0))
  I[26].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[26], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[26].Rate = 0
  I[26].Parent = I[25]
  I[27] = Instance.new("Part"); I[27].Name = "D4"
  I[27]:SetAttribute("SimPath", "D4")
  soft(I[27], "CFrame", CFrame.new(1, 4, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[27], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[27], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[27], "Material", Enum.Material.Neon)
  soft(I[27], "Transparency", 1)
  soft(I[27], "Shape", Enum.PartType.Ball)
  I[27].Anchored = true; I[27].CanCollide = false; I[27].CanQuery = false; I[27].CanTouch = false; I[27].CastShadow = false
  I[27].Parent = folder
  I[28] = Instance.new("Attachment"); I[28].Name = "A"
  I[28]:SetAttribute("SimPath", "D4.A")
  soft(I[28], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[28].Parent = I[27]
  I[29] = Instance.new("ParticleEmitter"); I[29].Name = "Tw"
  I[29]:SetAttribute("SimPath", "D4.A.Tw")
  soft(I[29], "Brightness", 4)
  soft(I[29], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[29], "Enabled", true)
  soft(I[29], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[29], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[29], "FlipbookStartRandom", true)
  soft(I[29], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[29], "LightEmission", 1)
  soft(I[29], "LightInfluence", 0)
  soft(I[29], "LockedToPart", true)
  soft(I[29], "Rate", 0)
  soft(I[29], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 0.36, 0)}))
  soft(I[29], "Speed", NumberRange.new(0, 0))
  I[29].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[29], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[29].Rate = 0
  I[29].Parent = I[28]
  I[30] = Instance.new("Part"); I[30].Name = "D5"
  I[30]:SetAttribute("SimPath", "D5")
  soft(I[30], "CFrame", CFrame.new(2, 5.3, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[30], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[30], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[30], "Material", Enum.Material.Neon)
  soft(I[30], "Transparency", 1)
  soft(I[30], "Shape", Enum.PartType.Ball)
  I[30].Anchored = true; I[30].CanCollide = false; I[30].CanQuery = false; I[30].CanTouch = false; I[30].CastShadow = false
  I[30].Parent = folder
  I[31] = Instance.new("Attachment"); I[31].Name = "A"
  I[31]:SetAttribute("SimPath", "D5.A")
  soft(I[31], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[31].Parent = I[30]
  I[32] = Instance.new("ParticleEmitter"); I[32].Name = "Tw"
  I[32]:SetAttribute("SimPath", "D5.A.Tw")
  soft(I[32], "Brightness", 4)
  soft(I[32], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[32], "Enabled", true)
  soft(I[32], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[32], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[32], "FlipbookStartRandom", true)
  soft(I[32], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[32], "LightEmission", 1)
  soft(I[32], "LightInfluence", 0)
  soft(I[32], "LockedToPart", true)
  soft(I[32], "Rate", 0)
  soft(I[32], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 0.36, 0)}))
  soft(I[32], "Speed", NumberRange.new(0, 0))
  I[32].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[32], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[32].Rate = 0
  I[32].Parent = I[31]
  I[33] = Instance.new("Part"); I[33].Name = "D6"
  I[33]:SetAttribute("SimPath", "D6")
  soft(I[33], "CFrame", CFrame.new(3, 6.3, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[33], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[33], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[33], "Material", Enum.Material.Neon)
  soft(I[33], "Transparency", 1)
  soft(I[33], "Shape", Enum.PartType.Ball)
  I[33].Anchored = true; I[33].CanCollide = false; I[33].CanQuery = false; I[33].CanTouch = false; I[33].CastShadow = false
  I[33].Parent = folder
  I[34] = Instance.new("Attachment"); I[34].Name = "A"
  I[34]:SetAttribute("SimPath", "D6.A")
  soft(I[34], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[34].Parent = I[33]
  I[35] = Instance.new("ParticleEmitter"); I[35].Name = "Tw"
  I[35]:SetAttribute("SimPath", "D6.A.Tw")
  soft(I[35], "Brightness", 4)
  soft(I[35], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[35], "Enabled", true)
  soft(I[35], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[35], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[35], "FlipbookStartRandom", true)
  soft(I[35], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[35], "LightEmission", 1)
  soft(I[35], "LightInfluence", 0)
  soft(I[35], "LockedToPart", true)
  soft(I[35], "Rate", 0)
  soft(I[35], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 0.36, 0)}))
  soft(I[35], "Speed", NumberRange.new(0, 0))
  I[35].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[35], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[35].Rate = 0
  I[35].Parent = I[34]
  I[36] = Instance.new("Part"); I[36].Name = "D7"
  I[36]:SetAttribute("SimPath", "D7")
  soft(I[36], "CFrame", CFrame.new(4.3, 5.8, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[36], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[36], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[36], "Material", Enum.Material.Neon)
  soft(I[36], "Transparency", 1)
  soft(I[36], "Shape", Enum.PartType.Ball)
  I[36].Anchored = true; I[36].CanCollide = false; I[36].CanQuery = false; I[36].CanTouch = false; I[36].CastShadow = false
  I[36].Parent = folder
  I[37] = Instance.new("Attachment"); I[37].Name = "A"
  I[37]:SetAttribute("SimPath", "D7.A")
  soft(I[37], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[37].Parent = I[36]
  I[38] = Instance.new("ParticleEmitter"); I[38].Name = "Tw"
  I[38]:SetAttribute("SimPath", "D7.A.Tw")
  soft(I[38], "Brightness", 4)
  soft(I[38], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[38], "Enabled", true)
  soft(I[38], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[38], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[38], "FlipbookStartRandom", true)
  soft(I[38], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[38], "LightEmission", 1)
  soft(I[38], "LightInfluence", 0)
  soft(I[38], "LockedToPart", true)
  soft(I[38], "Rate", 0)
  soft(I[38], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 0.36, 0)}))
  soft(I[38], "Speed", NumberRange.new(0, 0))
  I[38].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[38], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[38].Rate = 0
  I[38].Parent = I[37]
  I[39] = Instance.new("Part"); I[39].Name = "D8"
  I[39]:SetAttribute("SimPath", "D8")
  soft(I[39], "CFrame", CFrame.new(2.5, 7.5, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[39], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[39], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[39], "Material", Enum.Material.Neon)
  soft(I[39], "Transparency", 1)
  soft(I[39], "Shape", Enum.PartType.Ball)
  I[39].Anchored = true; I[39].CanCollide = false; I[39].CanQuery = false; I[39].CanTouch = false; I[39].CastShadow = false
  I[39].Parent = folder
  I[40] = Instance.new("Attachment"); I[40].Name = "A"
  I[40]:SetAttribute("SimPath", "D8.A")
  soft(I[40], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[40].Parent = I[39]
  I[41] = Instance.new("ParticleEmitter"); I[41].Name = "Tw"
  I[41]:SetAttribute("SimPath", "D8.A.Tw")
  soft(I[41], "Brightness", 4)
  soft(I[41], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[41], "Enabled", true)
  soft(I[41], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[41], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[41], "FlipbookStartRandom", true)
  soft(I[41], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[41], "LightEmission", 1)
  soft(I[41], "LightInfluence", 0)
  soft(I[41], "LockedToPart", true)
  soft(I[41], "Rate", 0)
  soft(I[41], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 0.36, 0)}))
  soft(I[41], "Speed", NumberRange.new(0, 0))
  I[41].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[41], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[41].Rate = 0
  I[41].Parent = I[40]
  I[42] = Instance.new("Part"); I[42].Name = "D9"
  I[42]:SetAttribute("SimPath", "D9")
  soft(I[42], "CFrame", CFrame.new(0, 6.2, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[42], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[42], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[42], "Material", Enum.Material.Neon)
  soft(I[42], "Transparency", 1)
  soft(I[42], "Shape", Enum.PartType.Ball)
  I[42].Anchored = true; I[42].CanCollide = false; I[42].CanQuery = false; I[42].CanTouch = false; I[42].CastShadow = false
  I[42].Parent = folder
  I[43] = Instance.new("Attachment"); I[43].Name = "A"
  I[43]:SetAttribute("SimPath", "D9.A")
  soft(I[43], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[43].Parent = I[42]
  I[44] = Instance.new("ParticleEmitter"); I[44].Name = "Tw"
  I[44]:SetAttribute("SimPath", "D9.A.Tw")
  soft(I[44], "Brightness", 4)
  soft(I[44], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[44], "Enabled", true)
  soft(I[44], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[44], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[44], "FlipbookStartRandom", true)
  soft(I[44], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[44], "LightEmission", 1)
  soft(I[44], "LightInfluence", 0)
  soft(I[44], "LockedToPart", true)
  soft(I[44], "Rate", 0)
  soft(I[44], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 0.36, 0)}))
  soft(I[44], "Speed", NumberRange.new(0, 0))
  I[44].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[44], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[44].Rate = 0
  I[44].Parent = I[43]
  I[45] = Instance.new("Part"); I[45].Name = "D10"
  I[45]:SetAttribute("SimPath", "D10")
  soft(I[45], "CFrame", CFrame.new(-1.6, 8, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[45], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[45], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[45], "Material", Enum.Material.Neon)
  soft(I[45], "Transparency", 1)
  soft(I[45], "Shape", Enum.PartType.Ball)
  I[45].Anchored = true; I[45].CanCollide = false; I[45].CanQuery = false; I[45].CanTouch = false; I[45].CastShadow = false
  I[45].Parent = folder
  I[46] = Instance.new("Attachment"); I[46].Name = "A"
  I[46]:SetAttribute("SimPath", "D10.A")
  soft(I[46], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[46].Parent = I[45]
  I[47] = Instance.new("ParticleEmitter"); I[47].Name = "Tw"
  I[47]:SetAttribute("SimPath", "D10.A.Tw")
  soft(I[47], "Brightness", 4)
  soft(I[47], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[47], "Enabled", true)
  soft(I[47], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[47], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[47], "FlipbookStartRandom", true)
  soft(I[47], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[47], "LightEmission", 1)
  soft(I[47], "LightInfluence", 0)
  soft(I[47], "LockedToPart", true)
  soft(I[47], "Rate", 0)
  soft(I[47], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 0.36, 0)}))
  soft(I[47], "Speed", NumberRange.new(0, 0))
  I[47].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[47], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[47].Rate = 0
  I[47].Parent = I[46]
  I[48] = Instance.new("Part"); I[48].Name = "D11"
  I[48]:SetAttribute("SimPath", "D11")
  soft(I[48], "CFrame", CFrame.new(-3.6, 6, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[48], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[48], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[48], "Material", Enum.Material.Neon)
  soft(I[48], "Transparency", 1)
  soft(I[48], "Shape", Enum.PartType.Ball)
  I[48].Anchored = true; I[48].CanCollide = false; I[48].CanQuery = false; I[48].CanTouch = false; I[48].CastShadow = false
  I[48].Parent = folder
  I[49] = Instance.new("Attachment"); I[49].Name = "A"
  I[49]:SetAttribute("SimPath", "D11.A")
  soft(I[49], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[49].Parent = I[48]
  I[50] = Instance.new("ParticleEmitter"); I[50].Name = "Tw"
  I[50]:SetAttribute("SimPath", "D11.A.Tw")
  soft(I[50], "Brightness", 4)
  soft(I[50], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[50], "Enabled", true)
  soft(I[50], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[50], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[50], "FlipbookStartRandom", true)
  soft(I[50], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[50], "LightEmission", 1)
  soft(I[50], "LightInfluence", 0)
  soft(I[50], "LockedToPart", true)
  soft(I[50], "Rate", 0)
  soft(I[50], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 0.36, 0)}))
  soft(I[50], "Speed", NumberRange.new(0, 0))
  I[50].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[50], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[50].Rate = 0
  I[50].Parent = I[49]
  I[51] = Instance.new("Part"); I[51].Name = "D12"
  I[51]:SetAttribute("SimPath", "D12")
  soft(I[51], "CFrame", CFrame.new(1.4, 2, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[51], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[51], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[51], "Material", Enum.Material.Neon)
  soft(I[51], "Transparency", 1)
  soft(I[51], "Shape", Enum.PartType.Ball)
  I[51].Anchored = true; I[51].CanCollide = false; I[51].CanQuery = false; I[51].CanTouch = false; I[51].CastShadow = false
  I[51].Parent = folder
  I[52] = Instance.new("Attachment"); I[52].Name = "A"
  I[52]:SetAttribute("SimPath", "D12.A")
  soft(I[52], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[52].Parent = I[51]
  I[53] = Instance.new("ParticleEmitter"); I[53].Name = "Tw"
  I[53]:SetAttribute("SimPath", "D12.A.Tw")
  soft(I[53], "Brightness", 4)
  soft(I[53], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[53], "Enabled", true)
  soft(I[53], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[53], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[53], "FlipbookStartRandom", true)
  soft(I[53], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[53], "LightEmission", 1)
  soft(I[53], "LightInfluence", 0)
  soft(I[53], "LockedToPart", true)
  soft(I[53], "Rate", 0)
  soft(I[53], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 0.36, 0)}))
  soft(I[53], "Speed", NumberRange.new(0, 0))
  I[53].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[53], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[53].Rate = 0
  I[53].Parent = I[52]
  I[54] = Instance.new("Part"); I[54].Name = "D13"
  I[54]:SetAttribute("SimPath", "D13")
  soft(I[54], "CFrame", CFrame.new(-1.5, 1.7, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[54], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[54], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[54], "Material", Enum.Material.Neon)
  soft(I[54], "Transparency", 1)
  soft(I[54], "Shape", Enum.PartType.Ball)
  I[54].Anchored = true; I[54].CanCollide = false; I[54].CanQuery = false; I[54].CanTouch = false; I[54].CastShadow = false
  I[54].Parent = folder
  I[55] = Instance.new("Attachment"); I[55].Name = "A"
  I[55]:SetAttribute("SimPath", "D13.A")
  soft(I[55], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[55].Parent = I[54]
  I[56] = Instance.new("ParticleEmitter"); I[56].Name = "Tw"
  I[56]:SetAttribute("SimPath", "D13.A.Tw")
  soft(I[56], "Brightness", 4)
  soft(I[56], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[56], "Enabled", true)
  soft(I[56], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[56], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[56], "FlipbookStartRandom", true)
  soft(I[56], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[56], "LightEmission", 1)
  soft(I[56], "LightInfluence", 0)
  soft(I[56], "LockedToPart", true)
  soft(I[56], "Rate", 0)
  soft(I[56], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0), NumberSequenceKeypoint.new(0.5, 0.9, 0), NumberSequenceKeypoint.new(1, 0.36, 0)}))
  soft(I[56], "Speed", NumberRange.new(0, 0))
  I[56].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[56], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[56].Rate = 0
  I[56].Parent = I[55]
  I[57] = Instance.new("Beam"); I[57].Name = "J0"
  I[57]:SetAttribute("SimPath", "J0")
  soft(I[57], "Brightness", 5)
  soft(I[57], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[57], "Enabled", false)
  soft(I[57], "FaceCamera", true)
  soft(I[57], "LightEmission", 0.8)
  soft(I[57], "LightInfluence", 0)
  soft(I[57], "Segments", 24)
  I[57].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[57], "TextureLength", 9)
  soft(I[57], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[57], "TextureSpeed", 2)
  soft(I[57], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[57], "Width0", 0)
  soft(I[57], "Width1", 0)
  I[57].Parent = folder
  I[58] = Instance.new("Beam"); I[58].Name = "J1"
  I[58]:SetAttribute("SimPath", "J1")
  soft(I[58], "Brightness", 5)
  soft(I[58], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[58], "Enabled", false)
  soft(I[58], "FaceCamera", true)
  soft(I[58], "LightEmission", 0.8)
  soft(I[58], "LightInfluence", 0)
  soft(I[58], "Segments", 24)
  I[58].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[58], "TextureLength", 9)
  soft(I[58], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[58], "TextureSpeed", 2)
  soft(I[58], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[58], "Width0", 0)
  soft(I[58], "Width1", 0)
  I[58].Parent = folder
  I[59] = Instance.new("Beam"); I[59].Name = "J2"
  I[59]:SetAttribute("SimPath", "J2")
  soft(I[59], "Brightness", 5)
  soft(I[59], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[59], "Enabled", false)
  soft(I[59], "FaceCamera", true)
  soft(I[59], "LightEmission", 0.8)
  soft(I[59], "LightInfluence", 0)
  soft(I[59], "Segments", 24)
  I[59].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[59], "TextureLength", 9)
  soft(I[59], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[59], "TextureSpeed", 2)
  soft(I[59], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[59], "Width0", 0)
  soft(I[59], "Width1", 0)
  I[59].Parent = folder
  I[60] = Instance.new("Beam"); I[60].Name = "J3"
  I[60]:SetAttribute("SimPath", "J3")
  soft(I[60], "Brightness", 5)
  soft(I[60], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[60], "Enabled", false)
  soft(I[60], "FaceCamera", true)
  soft(I[60], "LightEmission", 0.8)
  soft(I[60], "LightInfluence", 0)
  soft(I[60], "Segments", 24)
  I[60].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[60], "TextureLength", 9)
  soft(I[60], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[60], "TextureSpeed", 2)
  soft(I[60], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[60], "Width0", 0)
  soft(I[60], "Width1", 0)
  I[60].Parent = folder
  I[61] = Instance.new("Beam"); I[61].Name = "J4"
  I[61]:SetAttribute("SimPath", "J4")
  soft(I[61], "Brightness", 5)
  soft(I[61], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[61], "Enabled", false)
  soft(I[61], "FaceCamera", true)
  soft(I[61], "LightEmission", 0.8)
  soft(I[61], "LightInfluence", 0)
  soft(I[61], "Segments", 24)
  I[61].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[61], "TextureLength", 9)
  soft(I[61], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[61], "TextureSpeed", 2)
  soft(I[61], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[61], "Width0", 0)
  soft(I[61], "Width1", 0)
  I[61].Parent = folder
  I[62] = Instance.new("Beam"); I[62].Name = "J5"
  I[62]:SetAttribute("SimPath", "J5")
  soft(I[62], "Brightness", 5)
  soft(I[62], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[62], "Enabled", false)
  soft(I[62], "FaceCamera", true)
  soft(I[62], "LightEmission", 0.8)
  soft(I[62], "LightInfluence", 0)
  soft(I[62], "Segments", 24)
  I[62].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[62], "TextureLength", 9)
  soft(I[62], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[62], "TextureSpeed", 2)
  soft(I[62], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[62], "Width0", 0)
  soft(I[62], "Width1", 0)
  I[62].Parent = folder
  I[63] = Instance.new("Beam"); I[63].Name = "J6"
  I[63]:SetAttribute("SimPath", "J6")
  soft(I[63], "Brightness", 5)
  soft(I[63], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[63], "Enabled", false)
  soft(I[63], "FaceCamera", true)
  soft(I[63], "LightEmission", 0.8)
  soft(I[63], "LightInfluence", 0)
  soft(I[63], "Segments", 24)
  I[63].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[63], "TextureLength", 9)
  soft(I[63], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[63], "TextureSpeed", 2)
  soft(I[63], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[63], "Width0", 0)
  soft(I[63], "Width1", 0)
  I[63].Parent = folder
  I[64] = Instance.new("Beam"); I[64].Name = "J7"
  I[64]:SetAttribute("SimPath", "J7")
  soft(I[64], "Brightness", 5)
  soft(I[64], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[64], "Enabled", false)
  soft(I[64], "FaceCamera", true)
  soft(I[64], "LightEmission", 0.8)
  soft(I[64], "LightInfluence", 0)
  soft(I[64], "Segments", 24)
  I[64].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[64], "TextureLength", 9)
  soft(I[64], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[64], "TextureSpeed", 2)
  soft(I[64], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[64], "Width0", 0)
  soft(I[64], "Width1", 0)
  I[64].Parent = folder
  I[65] = Instance.new("Beam"); I[65].Name = "J8"
  I[65]:SetAttribute("SimPath", "J8")
  soft(I[65], "Brightness", 5)
  soft(I[65], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[65], "Enabled", false)
  soft(I[65], "FaceCamera", true)
  soft(I[65], "LightEmission", 0.8)
  soft(I[65], "LightInfluence", 0)
  soft(I[65], "Segments", 24)
  I[65].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[65], "TextureLength", 9)
  soft(I[65], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[65], "TextureSpeed", 2)
  soft(I[65], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[65], "Width0", 0)
  soft(I[65], "Width1", 0)
  I[65].Parent = folder
  I[66] = Instance.new("Beam"); I[66].Name = "J9"
  I[66]:SetAttribute("SimPath", "J9")
  soft(I[66], "Brightness", 5)
  soft(I[66], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[66], "Enabled", false)
  soft(I[66], "FaceCamera", true)
  soft(I[66], "LightEmission", 0.8)
  soft(I[66], "LightInfluence", 0)
  soft(I[66], "Segments", 24)
  I[66].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[66], "TextureLength", 9)
  soft(I[66], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[66], "TextureSpeed", 2)
  soft(I[66], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[66], "Width0", 0)
  soft(I[66], "Width1", 0)
  I[66].Parent = folder
  I[67] = Instance.new("Beam"); I[67].Name = "J10"
  I[67]:SetAttribute("SimPath", "J10")
  soft(I[67], "Brightness", 5)
  soft(I[67], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[67], "Enabled", false)
  soft(I[67], "FaceCamera", true)
  soft(I[67], "LightEmission", 0.8)
  soft(I[67], "LightInfluence", 0)
  soft(I[67], "Segments", 24)
  I[67].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[67], "TextureLength", 9)
  soft(I[67], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[67], "TextureSpeed", 2)
  soft(I[67], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[67], "Width0", 0)
  soft(I[67], "Width1", 0)
  I[67].Parent = folder
  I[68] = Instance.new("Beam"); I[68].Name = "J11"
  I[68]:SetAttribute("SimPath", "J11")
  soft(I[68], "Brightness", 5)
  soft(I[68], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[68], "Enabled", false)
  soft(I[68], "FaceCamera", true)
  soft(I[68], "LightEmission", 0.8)
  soft(I[68], "LightInfluence", 0)
  soft(I[68], "Segments", 24)
  I[68].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[68], "TextureLength", 9)
  soft(I[68], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[68], "TextureSpeed", 2)
  soft(I[68], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[68], "Width0", 0)
  soft(I[68], "Width1", 0)
  I[68].Parent = folder
  I[69] = Instance.new("Beam"); I[69].Name = "J12"
  I[69]:SetAttribute("SimPath", "J12")
  soft(I[69], "Brightness", 5)
  soft(I[69], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[69], "Enabled", false)
  soft(I[69], "FaceCamera", true)
  soft(I[69], "LightEmission", 0.8)
  soft(I[69], "LightInfluence", 0)
  soft(I[69], "Segments", 24)
  I[69].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[69], "TextureLength", 9)
  soft(I[69], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[69], "TextureSpeed", 2)
  soft(I[69], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[69], "Width0", 0)
  soft(I[69], "Width1", 0)
  I[69].Parent = folder
  I[70] = Instance.new("Beam"); I[70].Name = "J13"
  I[70]:SetAttribute("SimPath", "J13")
  soft(I[70], "Brightness", 5)
  soft(I[70], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[70], "Enabled", false)
  soft(I[70], "FaceCamera", true)
  soft(I[70], "LightEmission", 0.8)
  soft(I[70], "LightInfluence", 0)
  soft(I[70], "Segments", 24)
  I[70].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[70], "TextureLength", 9)
  soft(I[70], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[70], "TextureSpeed", 2)
  soft(I[70], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[70], "Width0", 0)
  soft(I[70], "Width1", 0)
  I[70].Parent = folder
  I[71] = Instance.new("Part"); I[71].Name = "Spin0"
  I[71]:SetAttribute("SimPath", "Spin0")
  soft(I[71], "CFrame", CFrame.new(2.6, 2.829, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[71], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[71], "Transparency", 1)
  I[71].Anchored = true; I[71].CanCollide = false; I[71].CanQuery = false; I[71].CanTouch = false; I[71].CastShadow = false
  I[71].Parent = folder
  I[72] = Instance.new("Attachment"); I[72].Name = "T0"
  I[72]:SetAttribute("SimPath", "Spin0.T0")
  soft(I[72], "CFrame", CFrame.new(0, 0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[72].Parent = I[71]
  I[73] = Instance.new("Attachment"); I[73].Name = "T1"
  I[73]:SetAttribute("SimPath", "Spin0.T1")
  soft(I[73], "CFrame", CFrame.new(0, -0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[73].Parent = I[71]
  I[74] = Instance.new("Trail"); I[74].Name = "Trail"
  I[74]:SetAttribute("SimPath", "Spin0.Trail")
  soft(I[74], "Brightness", 5)
  soft(I[74], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[74], "Enabled", true)
  soft(I[74], "FaceCamera", true)
  soft(I[74], "Lifetime", 0.398)
  soft(I[74], "LightEmission", 0.4)
  soft(I[74], "LightInfluence", 0)
  soft(I[74], "MinLength", 0.05)
  I[74].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[74], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[74], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[74].Parent = I[71]
  I[75] = Instance.new("Part"); I[75].Name = "Spin1"
  I[75]:SetAttribute("SimPath", "Spin1")
  soft(I[75], "CFrame", CFrame.new(-1.3, 1.886, 2.252, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[75], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[75], "Transparency", 1)
  I[75].Anchored = true; I[75].CanCollide = false; I[75].CanQuery = false; I[75].CanTouch = false; I[75].CastShadow = false
  I[75].Parent = folder
  I[76] = Instance.new("Attachment"); I[76].Name = "T0"
  I[76]:SetAttribute("SimPath", "Spin1.T0")
  soft(I[76], "CFrame", CFrame.new(0, 0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[76].Parent = I[75]
  I[77] = Instance.new("Attachment"); I[77].Name = "T1"
  I[77]:SetAttribute("SimPath", "Spin1.T1")
  soft(I[77], "CFrame", CFrame.new(0, -0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[77].Parent = I[75]
  I[78] = Instance.new("Trail"); I[78].Name = "Trail"
  I[78]:SetAttribute("SimPath", "Spin1.Trail")
  soft(I[78], "Brightness", 5)
  soft(I[78], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[78], "Enabled", true)
  soft(I[78], "FaceCamera", true)
  soft(I[78], "Lifetime", 0.398)
  soft(I[78], "LightEmission", 0.4)
  soft(I[78], "LightInfluence", 0)
  soft(I[78], "MinLength", 0.05)
  I[78].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[78], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[78], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[78].Parent = I[75]
  I[79] = Instance.new("Part"); I[79].Name = "Spin2"
  I[79]:SetAttribute("SimPath", "Spin2")
  soft(I[79], "CFrame", CFrame.new(-1.3, 1.886, -2.252, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[79], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[79], "Transparency", 1)
  I[79].Anchored = true; I[79].CanCollide = false; I[79].CanQuery = false; I[79].CanTouch = false; I[79].CastShadow = false
  I[79].Parent = folder
  I[80] = Instance.new("Attachment"); I[80].Name = "T0"
  I[80]:SetAttribute("SimPath", "Spin2.T0")
  soft(I[80], "CFrame", CFrame.new(0, 0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[80].Parent = I[79]
  I[81] = Instance.new("Attachment"); I[81].Name = "T1"
  I[81]:SetAttribute("SimPath", "Spin2.T1")
  soft(I[81], "CFrame", CFrame.new(0, -0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[81].Parent = I[79]
  I[82] = Instance.new("Trail"); I[82].Name = "Trail"
  I[82]:SetAttribute("SimPath", "Spin2.Trail")
  soft(I[82], "Brightness", 5)
  soft(I[82], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[82], "Enabled", true)
  soft(I[82], "FaceCamera", true)
  soft(I[82], "Lifetime", 0.398)
  soft(I[82], "LightEmission", 0.4)
  soft(I[82], "LightInfluence", 0)
  soft(I[82], "MinLength", 0.05)
  I[82].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[82], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[82], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[82].Parent = I[79]
  I[83] = Instance.new("Part"); I[83].Name = "Pull"
  I[83]:SetAttribute("SimPath", "Pull")
  soft(I[83], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[83], "Size", Vector3.new(9, 9, 9))
  soft(I[83], "Transparency", 1)
  soft(I[83], "Shape", Enum.PartType.Ball)
  I[83].Anchored = true; I[83].CanCollide = false; I[83].CanQuery = false; I[83].CanTouch = false; I[83].CastShadow = false
  I[83].Parent = folder
  I[84] = Instance.new("ParticleEmitter"); I[84].Name = "Pull"
  I[84]:SetAttribute("SimPath", "Pull.Pull")
  soft(I[84], "Brightness", 6)
  soft(I[84], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[84], "Enabled", true)
  soft(I[84], "Lifetime", NumberRange.new(0.33, 0.51))
  soft(I[84], "LightEmission", 1)
  soft(I[84], "LightInfluence", 0)
  soft(I[84], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[84], "Rate", 0)
  soft(I[84], "Rotation", NumberRange.new(90, 90))
  soft(I[84], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[84], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[84], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[84], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.45, 0.15), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[84], "Speed", NumberRange.new(7.3041, 9.9601))
  I[84].Texture = tex(assets, "sim:spark_needle")
  I[84].Rate = 0
  I[84].Parent = I[83]
  I[85] = Instance.new("Part"); I[85].Name = "Pop"
  I[85]:SetAttribute("SimPath", "Pop")
  soft(I[85], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[85], "Size", Vector3.new(1.7, 1.7, 1.7))
  soft(I[85], "Transparency", 1)
  soft(I[85], "Shape", Enum.PartType.Ball)
  I[85].Anchored = true; I[85].CanCollide = false; I[85].CanQuery = false; I[85].CanTouch = false; I[85].CastShadow = false
  I[85].Parent = folder
  I[86] = Instance.new("Attachment"); I[86].Name = "A"
  I[86]:SetAttribute("SimPath", "Pop.A")
  soft(I[86], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[86].Parent = I[85]
  I[87] = Instance.new("ParticleEmitter"); I[87].Name = "Flash"
  I[87]:SetAttribute("SimPath", "Pop.A.Flash")
  soft(I[87], "Brightness", 5)
  soft(I[87], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[87], "Enabled", true)
  soft(I[87], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[87], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[87], "FlipbookStartRandom", true)
  soft(I[87], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[87], "LightEmission", 1)
  soft(I[87], "LightInfluence", 0)
  soft(I[87], "Rate", 0)
  soft(I[87], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.25, 0), NumberSequenceKeypoint.new(1, 6.375, 0)}))
  soft(I[87], "Speed", NumberRange.new(0, 0))
  I[87].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[87], "ZOffset", 4)
  I[87].Rate = 0
  I[87].Parent = I[86]
  I[88] = Instance.new("ParticleEmitter"); I[88].Name = "Burst"
  I[88]:SetAttribute("SimPath", "Pop.A.Burst")
  soft(I[88], "Brightness", 9)
  soft(I[88], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.6, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[88], "Enabled", true)
  soft(I[88], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[88], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[88], "FlipbookBlendFrames", false)
  soft(I[88], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[88], "LightInfluence", 0)
  soft(I[88], "Rate", 0)
  soft(I[88], "Rotation", NumberRange.new(0, 360))
  soft(I[88], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.89, 0), NumberSequenceKeypoint.new(1, 5.61, 0)}))
  soft(I[88], "Speed", NumberRange.new(0, 0))
  I[88].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[88], "ZOffset", 2)
  I[88].Rate = 0
  I[88].Parent = I[86]
  I[89] = Instance.new("ParticleEmitter"); I[89].Name = "Dark"
  I[89]:SetAttribute("SimPath", "Pop.A.Dark")
  soft(I[89], "Brightness", 3)
  soft(I[89], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.05, 0.03, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.03, 0.14))}))
  soft(I[89], "Enabled", true)
  soft(I[89], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[89], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[89], "FlipbookBlendFrames", false)
  soft(I[89], "Lifetime", NumberRange.new(0.54, 0.54))
  soft(I[89], "LightInfluence", 0)
  soft(I[89], "Rate", 0)
  soft(I[89], "Rotation", NumberRange.new(0, 360))
  soft(I[89], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.57, 0), NumberSequenceKeypoint.new(1, 6.8, 0)}))
  soft(I[89], "Speed", NumberRange.new(0, 0))
  I[89].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[89], "ZOffset", 1)
  I[89].Rate = 0
  I[89].Parent = I[86]
  I[90] = Instance.new("ParticleEmitter"); I[90].Name = "Bits"
  I[90]:SetAttribute("SimPath", "Pop.Bits")
  soft(I[90], "Acceleration", Vector3.new(0, -7.318, 0))
  soft(I[90], "Brightness", 5)
  soft(I[90], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[90], "Drag", 2.213)
  soft(I[90], "Enabled", true)
  soft(I[90], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[90], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[90], "FlipbookStartRandom", true)
  soft(I[90], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[90], "LightEmission", 0.6)
  soft(I[90], "LightInfluence", 0)
  soft(I[90], "Rate", 0)
  soft(I[90], "RotSpeed", NumberRange.new(-173.3333, 173.3333))
  soft(I[90], "Rotation", NumberRange.new(0, 360))
  soft(I[90], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[90], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.935, 0.255), NumberSequenceKeypoint.new(0.6, 0.68, 0.17), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[90], "Speed", NumberRange.new(11.2882, 25.0848))
  I[90].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[90], "ZOffset", 3)
  I[90].Rate = 0
  I[90].Parent = I[85]
  I[91] = Instance.new("ParticleEmitter"); I[91].Name = "Streaks"
  I[91]:SetAttribute("SimPath", "Pop.Streaks")
  soft(I[91], "Brightness", 5)
  soft(I[91], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[91], "Drag", 2.951)
  soft(I[91], "Enabled", true)
  soft(I[91], "Lifetime", NumberRange.new(0.24, 0.48))
  soft(I[91], "LightEmission", 1)
  soft(I[91], "LightInfluence", 0)
  soft(I[91], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[91], "Rate", 0)
  soft(I[91], "Rotation", NumberRange.new(90, 90))
  soft(I[91], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[91], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.85, 0.255), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[91], "Speed", NumberRange.new(30.1017, 52.6781))
  soft(I[91], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4, 0), NumberSequenceKeypoint.new(1, 1.4, 0)}))
  I[91].Texture = tex(assets, "sim:spark_needle")
  I[91].Rate = 0
  I[91].Parent = I[85]
  I[92] = Instance.new("ParticleEmitter"); I[92].Name = "Puffs"
  I[92]:SetAttribute("SimPath", "Pop.Puffs")
  soft(I[92], "Brightness", 4)
  soft(I[92], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.8, 0.78, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.42, 0.36, 0.75))}))
  soft(I[92], "Drag", 2.951)
  soft(I[92], "Enabled", true)
  soft(I[92], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[92], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[92], "FlipbookBlendFrames", false)
  soft(I[92], "Lifetime", NumberRange.new(0.525, 0.9))
  soft(I[92], "LightInfluence", 0.1)
  soft(I[92], "Rate", 0)
  soft(I[92], "Rotation", NumberRange.new(0, 360))
  soft(I[92], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[92], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[92], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.68, 0), NumberSequenceKeypoint.new(1, 1.87, 0)}))
  soft(I[92], "Speed", NumberRange.new(8.7797, 15.0509))
  I[92].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[92], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0), NumberSequenceKeypoint.new(0.6, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[92].Rate = 0
  I[92].Parent = I[85]
  I[93] = Instance.new("Part"); I[93].Name = "Ring"
  I[93]:SetAttribute("SimPath", "Ring")
  soft(I[93], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[93], "Size", Vector3.new(1, 0.1, 1))
  soft(I[93], "Transparency", 1)
  I[93].Anchored = true; I[93].CanCollide = false; I[93].CanQuery = false; I[93].CanTouch = false; I[93].CastShadow = false
  I[93].Parent = folder
  I[94] = Instance.new("Attachment"); I[94].Name = "A"
  I[94]:SetAttribute("SimPath", "Ring.A")
  soft(I[94], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[94].Parent = I[93]
  I[95] = Instance.new("ParticleEmitter"); I[95].Name = "Ring"
  I[95]:SetAttribute("SimPath", "Ring.A.Ring")
  soft(I[95], "Brightness", 7)
  soft(I[95], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[95], "Enabled", true)
  soft(I[95], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[95], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[95], "FlipbookBlendFrames", false)
  soft(I[95], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[95], "LightEmission", 0.5)
  soft(I[95], "LightInfluence", 0)
  soft(I[95], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[95], "Rate", 0)
  soft(I[95], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.75, 0), NumberSequenceKeypoint.new(1, 11, 0)}))
  soft(I[95], "Speed", NumberRange.new(0.0074, 0.0074))
  I[95].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[95], "ZOffset", 0.3)
  I[95].Rate = 0
  I[95].Parent = I[94]
  I[96] = Instance.new("ParticleEmitter"); I[96].Name = "Ring2"
  I[96]:SetAttribute("SimPath", "Ring.A.Ring2")
  soft(I[96], "Brightness", 7)
  soft(I[96], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[96], "Enabled", true)
  soft(I[96], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[96], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[96], "FlipbookBlendFrames", false)
  soft(I[96], "Lifetime", NumberRange.new(0.8775, 0.8775))
  soft(I[96], "LightEmission", 0.2)
  soft(I[96], "LightInfluence", 0)
  soft(I[96], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[96], "Rate", 0)
  soft(I[96], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.65, 0), NumberSequenceKeypoint.new(1, 7.7, 0)}))
  soft(I[96], "Speed", NumberRange.new(0.0074, 0.0074))
  I[96].Texture = tex(assets, "sim:ring_cel_4x4")
  soft(I[96], "ZOffset", 0.2)
  I[96].Rate = 0
  I[96].Parent = I[94]
  I[97] = meshPart(assets, "sim:dome"); I[97].Name = "Dome"
  I[97]:SetAttribute("SimPath", "Dome")
  soft(I[97], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[97], "Size", Vector3.new(2, 1, 2))
  soft(I[97], "Color", Color3.new(1, 1, 1))
  soft(I[97], "Material", Enum.Material.SmoothPlastic)
  soft(I[97], "Transparency", 1)
  pcall(function() I[97].DoubleSided = true end)
  I[97].Anchored = true; I[97].CanCollide = false; I[97].CanQuery = false; I[97].CanTouch = false; I[97].CastShadow = false
  I[97].Parent = folder
  I[98] = Instance.new("SurfaceAppearance"); I[98].Name = "Look"
  I[98]:SetAttribute("SimPath", "Dome.Look")
  soft(I[98], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[98], "Color", Color3.new(0.28, 0.52, 1))
  I[98].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[98], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[98], "EmissiveStrength", 3)
  soft(I[98], "EmissiveTint", Color3.new(0.7, 0.8, 1))
  I[98].Parent = I[97]
  I[99] = meshPart(assets, "sim:dome"); I[99].Name = "DomeShell"
  I[99]:SetAttribute("SimPath", "DomeShell")
  soft(I[99], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[99], "Size", Vector3.new(2, 1, 2))
  soft(I[99], "Color", Color3.new(0.12, 0.2, 0.7))
  soft(I[99], "Material", Enum.Material.Neon)
  soft(I[99], "Transparency", 1)
  pcall(function() I[99].DoubleSided = true end)
  I[99].Anchored = true; I[99].CanCollide = false; I[99].CanQuery = false; I[99].CanTouch = false; I[99].CastShadow = false
  I[99].Parent = folder
  I[100] = meshPart(assets, "sim:rock_0"); I[100].Name = "EShell0"
  I[100]:SetAttribute("SimPath", "EShell0")
  soft(I[100], "CFrame", CFrame.new(1.2098, 1.9953, 0.0214, -0.7039, 0, -0.7103, 0.4315, -0.7943, -0.4276, -0.5642, -0.6075, 0.5591))
  soft(I[100], "Size", Vector3.new(1.0632, 0.2523, 0.8477))
  soft(I[100], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[100], "Material", Enum.Material.SmoothPlastic)
  soft(I[100], "Transparency", 1)
  pcall(function() I[100].DoubleSided = true end)
  I[100].Anchored = true; I[100].CanCollide = false; I[100].CanQuery = false; I[100].CanTouch = false; I[100].CastShadow = false
  I[100].Parent = folder
  I[101] = meshPart(assets, "sim:rock_1"); I[101].Name = "EShell1"
  I[101]:SetAttribute("SimPath", "EShell1")
  soft(I[101], "CFrame", CFrame.new(1.0099, 2.2528, 0.6665, 0.5846, 0, 0.8113, -0.6221, -0.6419, 0.4483, 0.5208, -0.7668, -0.3753))
  soft(I[101], "Size", Vector3.new(1.2421, 0.1806, 0.6467))
  soft(I[101], "Color", Color3.new(0.5, 0.4, 0.85))
  soft(I[101], "Material", Enum.Material.SmoothPlastic)
  soft(I[101], "Transparency", 1)
  pcall(function() I[101].DoubleSided = true end)
  I[101].Anchored = true; I[101].CanCollide = false; I[101].CanQuery = false; I[101].CanTouch = false; I[101].CastShadow = false
  I[101].Parent = folder
  I[102] = meshPart(assets, "sim:rock_2"); I[102].Name = "EShell2"
  I[102]:SetAttribute("SimPath", "EShell2")
  soft(I[102], "CFrame", CFrame.new(0.7195, 1.8291, 0.9729, 0.6638, 0, -0.7479, -0.1448, 0.9811, -0.1285, 0.7338, 0.1936, 0.6512))
  soft(I[102], "Size", Vector3.new(1.0359, 0.3992, 1.2443))
  soft(I[102], "Color", Color3.new(0.5, 0.4, 0.85))
  soft(I[102], "Material", Enum.Material.SmoothPlastic)
  soft(I[102], "Transparency", 1)
  pcall(function() I[102].DoubleSided = true end)
  I[102].Anchored = true; I[102].CanCollide = false; I[102].CanQuery = false; I[102].CanTouch = false; I[102].CastShadow = false
  I[102].Parent = folder
  I[103] = meshPart(assets, "sim:rock_3"); I[103].Name = "EShell3"
  I[103]:SetAttribute("SimPath", "EShell3")
  soft(I[103], "CFrame", CFrame.new(0.2953, 3.3641, 1.1734, 0.8183, 0, 0.5748, -0.3964, 0.7241, 0.5644, -0.4162, -0.6897, 0.5925))
  soft(I[103], "Size", Vector3.new(1.4967, 0.1525, 1.1604))
  soft(I[103], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[103], "Material", Enum.Material.SmoothPlastic)
  soft(I[103], "Transparency", 1)
  pcall(function() I[103].DoubleSided = true end)
  I[103].Anchored = true; I[103].CanCollide = false; I[103].CanQuery = false; I[103].CanTouch = false; I[103].CastShadow = false
  I[103].Parent = folder
  I[104] = meshPart(assets, "sim:rock_4"); I[104].Name = "EShell4"
  I[104]:SetAttribute("SimPath", "EShell4")
  soft(I[104], "CFrame", CFrame.new(-0.2151, 1.9492, 1.1907, -0.8631, 0, -0.505, 0.2573, -0.8605, -0.4397, -0.4345, -0.5094, 0.7427))
  soft(I[104], "Size", Vector3.new(1.2706, 0.329, 0.8892))
  soft(I[104], "Color", Color3.new(0.5, 0.4, 0.85))
  soft(I[104], "Material", Enum.Material.SmoothPlastic)
  soft(I[104], "Transparency", 1)
  pcall(function() I[104].DoubleSided = true end)
  I[104].Anchored = true; I[104].CanCollide = false; I[104].CanQuery = false; I[104].CanTouch = false; I[104].CastShadow = false
  I[104].Parent = folder
  I[105] = meshPart(assets, "sim:rock_0"); I[105].Name = "EShell5"
  I[105]:SetAttribute("SimPath", "EShell5")
  soft(I[105], "CFrame", CFrame.new(-0.8826, 3.4344, 0.8277, -0.9072, 0, -0.4207, 0.2371, 0.826, -0.5114, 0.3475, -0.5637, -0.7494))
  soft(I[105], "Size", Vector3.new(1.0056, 0.2386, 0.8017))
  soft(I[105], "Color", Color3.new(0.5, 0.4, 0.85))
  soft(I[105], "Material", Enum.Material.SmoothPlastic)
  soft(I[105], "Transparency", 1)
  pcall(function() I[105].DoubleSided = true end)
  I[105].Anchored = true; I[105].CanCollide = false; I[105].CanQuery = false; I[105].CanTouch = false; I[105].CastShadow = false
  I[105].Parent = folder
  I[106] = meshPart(assets, "sim:rock_1"); I[106].Name = "EShell6"
  I[106]:SetAttribute("SimPath", "EShell6")
  soft(I[106], "CFrame", CFrame.new(-1.1715, 1.3142, 0.3027, -0.8459, 0, 0.5334, -0.5066, 0.3126, -0.8035, -0.1667, -0.9499, -0.2644))
  soft(I[106], "Size", Vector3.new(1.5375, 0.2235, 0.8005))
  soft(I[106], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[106], "Material", Enum.Material.SmoothPlastic)
  soft(I[106], "Transparency", 1)
  pcall(function() I[106].DoubleSided = true end)
  I[106].Anchored = true; I[106].CanCollide = false; I[106].CanQuery = false; I[106].CanTouch = false; I[106].CastShadow = false
  I[106].Parent = folder
  I[107] = meshPart(assets, "sim:rock_2"); I[107].Name = "EShell7"
  I[107]:SetAttribute("SimPath", "EShell7")
  soft(I[107], "CFrame", CFrame.new(-1.2054, 1.9009, -0.1056, 0.9926, 0, -0.1214, 0.0826, 0.7329, 0.6754, 0.0889, -0.6804, 0.7274))
  soft(I[107], "Size", Vector3.new(0.6472, 0.2494, 0.7774))
  soft(I[107], "Color", Color3.new(0.5, 0.4, 0.85))
  soft(I[107], "Material", Enum.Material.SmoothPlastic)
  soft(I[107], "Transparency", 1)
  pcall(function() I[107].DoubleSided = true end)
  I[107].Anchored = true; I[107].CanCollide = false; I[107].CanQuery = false; I[107].CanTouch = false; I[107].CastShadow = false
  I[107].Parent = folder
  I[108] = meshPart(assets, "sim:rock_3"); I[108].Name = "EShell8"
  I[108]:SetAttribute("SimPath", "EShell8")
  soft(I[108], "CFrame", CFrame.new(-1.1088, 2.5773, -0.4845, 0.9647, 0, 0.2635, 0.219, 0.5558, -0.8019, -0.1465, 0.8313, 0.5362))
  soft(I[108], "Size", Vector3.new(1.032, 0.1051, 0.8001))
  soft(I[108], "Color", Color3.new(0.5, 0.4, 0.85))
  soft(I[108], "Material", Enum.Material.SmoothPlastic)
  soft(I[108], "Transparency", 1)
  pcall(function() I[108].DoubleSided = true end)
  I[108].Anchored = true; I[108].CanCollide = false; I[108].CanQuery = false; I[108].CanTouch = false; I[108].CastShadow = false
  I[108].Parent = folder
  I[109] = meshPart(assets, "sim:rock_4"); I[109].Name = "EShell9"
  I[109]:SetAttribute("SimPath", "EShell9")
  soft(I[109], "CFrame", CFrame.new(-0.6988, 2.5415, -0.9878, -0.7284, 0, -0.6851, 0.2493, -0.9315, -0.265, -0.6382, -0.3638, 0.6785))
  soft(I[109], "Size", Vector3.new(1.2805, 0.3315, 0.8961))
  soft(I[109], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[109], "Material", Enum.Material.SmoothPlastic)
  soft(I[109], "Transparency", 1)
  pcall(function() I[109].DoubleSided = true end)
  I[109].Anchored = true; I[109].CanCollide = false; I[109].CanQuery = false; I[109].CanTouch = false; I[109].CastShadow = false
  I[109].Parent = folder
  I[110] = meshPart(assets, "sim:rock_0"); I[110].Name = "EShell10"
  I[110]:SetAttribute("SimPath", "EShell10")
  soft(I[110], "CFrame", CFrame.new(-0.2593, 2.4272, -1.1819, -0.8614, 0, 0.5079, 0.0365, 0.9974, 0.062, -0.5066, 0.0719, -0.8592))
  soft(I[110], "Size", Vector3.new(1.6329, 0.3875, 1.3019))
  soft(I[110], "Color", Color3.new(0.5, 0.4, 0.85))
  soft(I[110], "Material", Enum.Material.SmoothPlastic)
  soft(I[110], "Transparency", 1)
  pcall(function() I[110].DoubleSided = true end)
  I[110].Anchored = true; I[110].CanCollide = false; I[110].CanQuery = false; I[110].CanTouch = false; I[110].CastShadow = false
  I[110].Parent = folder
  I[111] = meshPart(assets, "sim:rock_1"); I[111].Name = "EShell11"
  I[111]:SetAttribute("SimPath", "EShell11")
  soft(I[111], "CFrame", CFrame.new(0.3531, 1.9532, -1.1573, -0.0751, 0, -0.9972, 0.9609, -0.2672, -0.0724, -0.2664, -0.9636, 0.0201))
  soft(I[111], "Size", Vector3.new(1.239, 0.1801, 0.6451))
  soft(I[111], "Color", Color3.new(0.5, 0.4, 0.85))
  soft(I[111], "Material", Enum.Material.SmoothPlastic)
  soft(I[111], "Transparency", 1)
  pcall(function() I[111].DoubleSided = true end)
  I[111].Anchored = true; I[111].CanCollide = false; I[111].CanQuery = false; I[111].CanTouch = false; I[111].CastShadow = false
  I[111].Parent = folder
  I[112] = meshPart(assets, "sim:rock_2"); I[112].Name = "EShell12"
  I[112]:SetAttribute("SimPath", "EShell12")
  soft(I[112], "CFrame", CFrame.new(0.6844, 1.9808, -0.9978, -0.6807, 0, 0.7326, 0.6765, -0.3837, 0.6286, 0.2811, 0.9235, 0.2612))
  soft(I[112], "Size", Vector3.new(0.9457, 0.3644, 1.1359))
  soft(I[112], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[112], "Material", Enum.Material.SmoothPlastic)
  soft(I[112], "Transparency", 1)
  pcall(function() I[112].DoubleSided = true end)
  I[112].Anchored = true; I[112].CanCollide = false; I[112].CanQuery = false; I[112].CanTouch = false; I[112].CastShadow = false
  I[112].Parent = folder
  I[113] = meshPart(assets, "sim:rock_3"); I[113].Name = "EShell13"
  I[113]:SetAttribute("SimPath", "EShell13")
  soft(I[113], "CFrame", CFrame.new(1.0472, 1.6385, -0.6063, 0.071, 0, 0.9975, -0.941, 0.3317, 0.067, -0.3308, -0.9434, 0.0235))
  soft(I[113], "Size", Vector3.new(1.4461, 0.1473, 1.1211))
  soft(I[113], "Color", Color3.new(0.5, 0.4, 0.85))
  soft(I[113], "Material", Enum.Material.SmoothPlastic)
  soft(I[113], "Transparency", 1)
  pcall(function() I[113].DoubleSided = true end)
  I[113].Anchored = true; I[113].CanCollide = false; I[113].CanQuery = false; I[113].CanTouch = false; I[113].CastShadow = false
  I[113].Parent = folder
  I[114] = meshPart(assets, "sim:star5"); I[114].Name = "EShoot0"
  I[114]:SetAttribute("SimPath", "EShoot0")
  soft(I[114], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[114], "Size", Vector3.new(1.4605, 1.3875, 0.5404))
  soft(I[114], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[114], "Material", Enum.Material.SmoothPlastic)
  soft(I[114], "Transparency", 1)
  pcall(function() I[114].DoubleSided = true end)
  I[114].Anchored = true; I[114].CanCollide = false; I[114].CanQuery = false; I[114].CanTouch = false; I[114].CastShadow = false
  I[114].Parent = folder
  I[115] = Instance.new("Attachment"); I[115].Name = "T0"
  I[115]:SetAttribute("SimPath", "EShoot0.T0")
  soft(I[115], "CFrame", CFrame.new(0, 0.6572, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[115].Parent = I[114]
  I[116] = Instance.new("Attachment"); I[116].Name = "T1"
  I[116]:SetAttribute("SimPath", "EShoot0.T1")
  soft(I[116], "CFrame", CFrame.new(0, -0.6572, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[116].Parent = I[114]
  I[117] = Instance.new("Trail"); I[117].Name = "Trail"
  I[117]:SetAttribute("SimPath", "EShoot0.Trail")
  soft(I[117], "Brightness", 5)
  soft(I[117], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[117], "Enabled", true)
  soft(I[117], "FaceCamera", true)
  soft(I[117], "Lifetime", 0.398)
  soft(I[117], "LightEmission", 0.5)
  soft(I[117], "LightInfluence", 0)
  soft(I[117], "MinLength", 0.05)
  I[117].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[117], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[117], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[117].Parent = I[114]
  I[118] = meshPart(assets, "sim:star5"); I[118].Name = "EShoot0Glow"
  I[118]:SetAttribute("SimPath", "EShoot0Glow")
  soft(I[118], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[118], "Size", Vector3.new(1.519, 1.443, 0.562))
  soft(I[118], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[118], "Material", Enum.Material.Neon)
  soft(I[118], "Transparency", 1)
  pcall(function() I[118].DoubleSided = true end)
  I[118].Anchored = true; I[118].CanCollide = false; I[118].CanQuery = false; I[118].CanTouch = false; I[118].CastShadow = false
  I[118].Parent = folder
  I[119] = meshPart(assets, "sim:star5"); I[119].Name = "EShoot1"
  I[119]:SetAttribute("SimPath", "EShoot1")
  soft(I[119], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[119], "Size", Vector3.new(1.4767, 1.4029, 0.5464))
  soft(I[119], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[119], "Material", Enum.Material.SmoothPlastic)
  soft(I[119], "Transparency", 1)
  pcall(function() I[119].DoubleSided = true end)
  I[119].Anchored = true; I[119].CanCollide = false; I[119].CanQuery = false; I[119].CanTouch = false; I[119].CastShadow = false
  I[119].Parent = folder
  I[120] = Instance.new("Attachment"); I[120].Name = "T0"
  I[120]:SetAttribute("SimPath", "EShoot1.T0")
  soft(I[120], "CFrame", CFrame.new(0, 0.6645, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[120].Parent = I[119]
  I[121] = Instance.new("Attachment"); I[121].Name = "T1"
  I[121]:SetAttribute("SimPath", "EShoot1.T1")
  soft(I[121], "CFrame", CFrame.new(0, -0.6645, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[121].Parent = I[119]
  I[122] = Instance.new("Trail"); I[122].Name = "Trail"
  I[122]:SetAttribute("SimPath", "EShoot1.Trail")
  soft(I[122], "Brightness", 5)
  soft(I[122], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[122], "Enabled", true)
  soft(I[122], "FaceCamera", true)
  soft(I[122], "Lifetime", 0.398)
  soft(I[122], "LightEmission", 0.5)
  soft(I[122], "LightInfluence", 0)
  soft(I[122], "MinLength", 0.05)
  I[122].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[122], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[122], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[122].Parent = I[119]
  I[123] = meshPart(assets, "sim:star5"); I[123].Name = "EShoot1Glow"
  I[123]:SetAttribute("SimPath", "EShoot1Glow")
  soft(I[123], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[123], "Size", Vector3.new(1.5358, 1.459, 0.5682))
  soft(I[123], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[123], "Material", Enum.Material.Neon)
  soft(I[123], "Transparency", 1)
  pcall(function() I[123].DoubleSided = true end)
  I[123].Anchored = true; I[123].CanCollide = false; I[123].CanQuery = false; I[123].CanTouch = false; I[123].CastShadow = false
  I[123].Parent = folder
  I[124] = meshPart(assets, "sim:star5"); I[124].Name = "EShoot2"
  I[124]:SetAttribute("SimPath", "EShoot2")
  soft(I[124], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[124], "Size", Vector3.new(1.2813, 1.2172, 0.4741))
  soft(I[124], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[124], "Material", Enum.Material.SmoothPlastic)
  soft(I[124], "Transparency", 1)
  pcall(function() I[124].DoubleSided = true end)
  I[124].Anchored = true; I[124].CanCollide = false; I[124].CanQuery = false; I[124].CanTouch = false; I[124].CastShadow = false
  I[124].Parent = folder
  I[125] = Instance.new("Attachment"); I[125].Name = "T0"
  I[125]:SetAttribute("SimPath", "EShoot2.T0")
  soft(I[125], "CFrame", CFrame.new(0, 0.5766, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[125].Parent = I[124]
  I[126] = Instance.new("Attachment"); I[126].Name = "T1"
  I[126]:SetAttribute("SimPath", "EShoot2.T1")
  soft(I[126], "CFrame", CFrame.new(0, -0.5766, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[126].Parent = I[124]
  I[127] = Instance.new("Trail"); I[127].Name = "Trail"
  I[127]:SetAttribute("SimPath", "EShoot2.Trail")
  soft(I[127], "Brightness", 5)
  soft(I[127], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[127], "Enabled", true)
  soft(I[127], "FaceCamera", true)
  soft(I[127], "Lifetime", 0.398)
  soft(I[127], "LightEmission", 0.5)
  soft(I[127], "LightInfluence", 0)
  soft(I[127], "MinLength", 0.05)
  I[127].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[127], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[127], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[127].Parent = I[124]
  I[128] = meshPart(assets, "sim:star5"); I[128].Name = "EShoot2Glow"
  I[128]:SetAttribute("SimPath", "EShoot2Glow")
  soft(I[128], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[128], "Size", Vector3.new(1.3325, 1.2659, 0.493))
  soft(I[128], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[128], "Material", Enum.Material.Neon)
  soft(I[128], "Transparency", 1)
  pcall(function() I[128].DoubleSided = true end)
  I[128].Anchored = true; I[128].CanCollide = false; I[128].CanQuery = false; I[128].CanTouch = false; I[128].CastShadow = false
  I[128].Parent = folder
  I[129] = meshPart(assets, "sim:star5"); I[129].Name = "EShoot3"
  I[129]:SetAttribute("SimPath", "EShoot3")
  soft(I[129], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[129], "Size", Vector3.new(1.091, 1.0364, 0.4037))
  soft(I[129], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[129], "Material", Enum.Material.SmoothPlastic)
  soft(I[129], "Transparency", 1)
  pcall(function() I[129].DoubleSided = true end)
  I[129].Anchored = true; I[129].CanCollide = false; I[129].CanQuery = false; I[129].CanTouch = false; I[129].CastShadow = false
  I[129].Parent = folder
  I[130] = Instance.new("Attachment"); I[130].Name = "T0"
  I[130]:SetAttribute("SimPath", "EShoot3.T0")
  soft(I[130], "CFrame", CFrame.new(0, 0.4909, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[130].Parent = I[129]
  I[131] = Instance.new("Attachment"); I[131].Name = "T1"
  I[131]:SetAttribute("SimPath", "EShoot3.T1")
  soft(I[131], "CFrame", CFrame.new(0, -0.4909, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[131].Parent = I[129]
  I[132] = Instance.new("Trail"); I[132].Name = "Trail"
  I[132]:SetAttribute("SimPath", "EShoot3.Trail")
  soft(I[132], "Brightness", 5)
  soft(I[132], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[132], "Enabled", true)
  soft(I[132], "FaceCamera", true)
  soft(I[132], "Lifetime", 0.398)
  soft(I[132], "LightEmission", 0.5)
  soft(I[132], "LightInfluence", 0)
  soft(I[132], "MinLength", 0.05)
  I[132].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[132], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[132], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[132].Parent = I[129]
  I[133] = meshPart(assets, "sim:star5"); I[133].Name = "EShoot3Glow"
  I[133]:SetAttribute("SimPath", "EShoot3Glow")
  soft(I[133], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[133], "Size", Vector3.new(1.1346, 1.0779, 0.4198))
  soft(I[133], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[133], "Material", Enum.Material.Neon)
  soft(I[133], "Transparency", 1)
  pcall(function() I[133].DoubleSided = true end)
  I[133].Anchored = true; I[133].CanCollide = false; I[133].CanQuery = false; I[133].CanTouch = false; I[133].CastShadow = false
  I[133].Parent = folder
  I[134] = meshPart(assets, "sim:star5"); I[134].Name = "EShoot4"
  I[134]:SetAttribute("SimPath", "EShoot4")
  soft(I[134], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[134], "Size", Vector3.new(1.4334, 1.3618, 0.5304))
  soft(I[134], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[134], "Material", Enum.Material.SmoothPlastic)
  soft(I[134], "Transparency", 1)
  pcall(function() I[134].DoubleSided = true end)
  I[134].Anchored = true; I[134].CanCollide = false; I[134].CanQuery = false; I[134].CanTouch = false; I[134].CastShadow = false
  I[134].Parent = folder
  I[135] = Instance.new("Attachment"); I[135].Name = "T0"
  I[135]:SetAttribute("SimPath", "EShoot4.T0")
  soft(I[135], "CFrame", CFrame.new(0, 0.645, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[135].Parent = I[134]
  I[136] = Instance.new("Attachment"); I[136].Name = "T1"
  I[136]:SetAttribute("SimPath", "EShoot4.T1")
  soft(I[136], "CFrame", CFrame.new(0, -0.645, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[136].Parent = I[134]
  I[137] = Instance.new("Trail"); I[137].Name = "Trail"
  I[137]:SetAttribute("SimPath", "EShoot4.Trail")
  soft(I[137], "Brightness", 5)
  soft(I[137], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[137], "Enabled", true)
  soft(I[137], "FaceCamera", true)
  soft(I[137], "Lifetime", 0.398)
  soft(I[137], "LightEmission", 0.5)
  soft(I[137], "LightInfluence", 0)
  soft(I[137], "MinLength", 0.05)
  I[137].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[137], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[137], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[137].Parent = I[134]
  I[138] = meshPart(assets, "sim:star5"); I[138].Name = "EShoot4Glow"
  I[138]:SetAttribute("SimPath", "EShoot4Glow")
  soft(I[138], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[138], "Size", Vector3.new(1.4908, 1.4162, 0.5516))
  soft(I[138], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[138], "Material", Enum.Material.Neon)
  soft(I[138], "Transparency", 1)
  pcall(function() I[138].DoubleSided = true end)
  I[138].Anchored = true; I[138].CanCollide = false; I[138].CanQuery = false; I[138].CanTouch = false; I[138].CastShadow = false
  I[138].Parent = folder
  I[139] = meshPart(assets, "sim:star5"); I[139].Name = "EShoot5"
  I[139]:SetAttribute("SimPath", "EShoot5")
  soft(I[139], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[139], "Size", Vector3.new(1.4266, 1.3553, 0.5279))
  soft(I[139], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[139], "Material", Enum.Material.SmoothPlastic)
  soft(I[139], "Transparency", 1)
  pcall(function() I[139].DoubleSided = true end)
  I[139].Anchored = true; I[139].CanCollide = false; I[139].CanQuery = false; I[139].CanTouch = false; I[139].CastShadow = false
  I[139].Parent = folder
  I[140] = Instance.new("Attachment"); I[140].Name = "T0"
  I[140]:SetAttribute("SimPath", "EShoot5.T0")
  soft(I[140], "CFrame", CFrame.new(0, 0.642, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[140].Parent = I[139]
  I[141] = Instance.new("Attachment"); I[141].Name = "T1"
  I[141]:SetAttribute("SimPath", "EShoot5.T1")
  soft(I[141], "CFrame", CFrame.new(0, -0.642, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[141].Parent = I[139]
  I[142] = Instance.new("Trail"); I[142].Name = "Trail"
  I[142]:SetAttribute("SimPath", "EShoot5.Trail")
  soft(I[142], "Brightness", 5)
  soft(I[142], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[142], "Enabled", true)
  soft(I[142], "FaceCamera", true)
  soft(I[142], "Lifetime", 0.398)
  soft(I[142], "LightEmission", 0.5)
  soft(I[142], "LightInfluence", 0)
  soft(I[142], "MinLength", 0.05)
  I[142].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[142], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[142], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[142].Parent = I[139]
  I[143] = meshPart(assets, "sim:star5"); I[143].Name = "EShoot5Glow"
  I[143]:SetAttribute("SimPath", "EShoot5Glow")
  soft(I[143], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[143], "Size", Vector3.new(1.4837, 1.4095, 0.549))
  soft(I[143], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[143], "Material", Enum.Material.Neon)
  soft(I[143], "Transparency", 1)
  pcall(function() I[143].DoubleSided = true end)
  I[143].Anchored = true; I[143].CanCollide = false; I[143].CanQuery = false; I[143].CanTouch = false; I[143].CastShadow = false
  I[143].Parent = folder
  I[144] = meshPart(assets, "sim:star5"); I[144].Name = "EShoot6"
  I[144]:SetAttribute("SimPath", "EShoot6")
  soft(I[144], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[144], "Size", Vector3.new(1.2209, 1.1598, 0.4517))
  soft(I[144], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[144], "Material", Enum.Material.SmoothPlastic)
  soft(I[144], "Transparency", 1)
  pcall(function() I[144].DoubleSided = true end)
  I[144].Anchored = true; I[144].CanCollide = false; I[144].CanQuery = false; I[144].CanTouch = false; I[144].CastShadow = false
  I[144].Parent = folder
  I[145] = Instance.new("Attachment"); I[145].Name = "T0"
  I[145]:SetAttribute("SimPath", "EShoot6.T0")
  soft(I[145], "CFrame", CFrame.new(0, 0.5494, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[145].Parent = I[144]
  I[146] = Instance.new("Attachment"); I[146].Name = "T1"
  I[146]:SetAttribute("SimPath", "EShoot6.T1")
  soft(I[146], "CFrame", CFrame.new(0, -0.5494, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[146].Parent = I[144]
  I[147] = Instance.new("Trail"); I[147].Name = "Trail"
  I[147]:SetAttribute("SimPath", "EShoot6.Trail")
  soft(I[147], "Brightness", 5)
  soft(I[147], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[147], "Enabled", true)
  soft(I[147], "FaceCamera", true)
  soft(I[147], "Lifetime", 0.398)
  soft(I[147], "LightEmission", 0.5)
  soft(I[147], "LightInfluence", 0)
  soft(I[147], "MinLength", 0.05)
  I[147].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[147], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[147], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[147].Parent = I[144]
  I[148] = meshPart(assets, "sim:star5"); I[148].Name = "EShoot6Glow"
  I[148]:SetAttribute("SimPath", "EShoot6Glow")
  soft(I[148], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[148], "Size", Vector3.new(1.2697, 1.2062, 0.4698))
  soft(I[148], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[148], "Material", Enum.Material.Neon)
  soft(I[148], "Transparency", 1)
  pcall(function() I[148].DoubleSided = true end)
  I[148].Anchored = true; I[148].CanCollide = false; I[148].CanQuery = false; I[148].CanTouch = false; I[148].CastShadow = false
  I[148].Parent = folder
  I[149] = meshPart(assets, "sim:star5"); I[149].Name = "EShoot7"
  I[149]:SetAttribute("SimPath", "EShoot7")
  soft(I[149], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[149], "Size", Vector3.new(0.9926, 0.9429, 0.3672))
  soft(I[149], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[149], "Material", Enum.Material.SmoothPlastic)
  soft(I[149], "Transparency", 1)
  pcall(function() I[149].DoubleSided = true end)
  I[149].Anchored = true; I[149].CanCollide = false; I[149].CanQuery = false; I[149].CanTouch = false; I[149].CastShadow = false
  I[149].Parent = folder
  I[150] = Instance.new("Attachment"); I[150].Name = "T0"
  I[150]:SetAttribute("SimPath", "EShoot7.T0")
  soft(I[150], "CFrame", CFrame.new(0, 0.4467, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[150].Parent = I[149]
  I[151] = Instance.new("Attachment"); I[151].Name = "T1"
  I[151]:SetAttribute("SimPath", "EShoot7.T1")
  soft(I[151], "CFrame", CFrame.new(0, -0.4467, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[151].Parent = I[149]
  I[152] = Instance.new("Trail"); I[152].Name = "Trail"
  I[152]:SetAttribute("SimPath", "EShoot7.Trail")
  soft(I[152], "Brightness", 5)
  soft(I[152], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[152], "Enabled", true)
  soft(I[152], "FaceCamera", true)
  soft(I[152], "Lifetime", 0.398)
  soft(I[152], "LightEmission", 0.5)
  soft(I[152], "LightInfluence", 0)
  soft(I[152], "MinLength", 0.05)
  I[152].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[152], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[152], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[152].Parent = I[149]
  I[153] = meshPart(assets, "sim:star5"); I[153].Name = "EShoot7Glow"
  I[153]:SetAttribute("SimPath", "EShoot7Glow")
  soft(I[153], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[153], "Size", Vector3.new(1.0323, 0.9807, 0.3819))
  soft(I[153], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[153], "Material", Enum.Material.Neon)
  soft(I[153], "Transparency", 1)
  pcall(function() I[153].DoubleSided = true end)
  I[153].Anchored = true; I[153].CanCollide = false; I[153].CanQuery = false; I[153].CanTouch = false; I[153].CastShadow = false
  I[153].Parent = folder
  I[154] = meshPart(assets, "sim:star5"); I[154].Name = "EShoot8"
  I[154]:SetAttribute("SimPath", "EShoot8")
  soft(I[154], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[154], "Size", Vector3.new(1.2289, 1.1674, 0.4547))
  soft(I[154], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[154], "Material", Enum.Material.SmoothPlastic)
  soft(I[154], "Transparency", 1)
  pcall(function() I[154].DoubleSided = true end)
  I[154].Anchored = true; I[154].CanCollide = false; I[154].CanQuery = false; I[154].CanTouch = false; I[154].CastShadow = false
  I[154].Parent = folder
  I[155] = Instance.new("Attachment"); I[155].Name = "T0"
  I[155]:SetAttribute("SimPath", "EShoot8.T0")
  soft(I[155], "CFrame", CFrame.new(0, 0.553, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[155].Parent = I[154]
  I[156] = Instance.new("Attachment"); I[156].Name = "T1"
  I[156]:SetAttribute("SimPath", "EShoot8.T1")
  soft(I[156], "CFrame", CFrame.new(0, -0.553, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[156].Parent = I[154]
  I[157] = Instance.new("Trail"); I[157].Name = "Trail"
  I[157]:SetAttribute("SimPath", "EShoot8.Trail")
  soft(I[157], "Brightness", 5)
  soft(I[157], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[157], "Enabled", true)
  soft(I[157], "FaceCamera", true)
  soft(I[157], "Lifetime", 0.398)
  soft(I[157], "LightEmission", 0.5)
  soft(I[157], "LightInfluence", 0)
  soft(I[157], "MinLength", 0.05)
  I[157].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[157], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[157], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[157].Parent = I[154]
  I[158] = meshPart(assets, "sim:star5"); I[158].Name = "EShoot8Glow"
  I[158]:SetAttribute("SimPath", "EShoot8Glow")
  soft(I[158], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[158], "Size", Vector3.new(1.278, 1.2141, 0.4729))
  soft(I[158], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[158], "Material", Enum.Material.Neon)
  soft(I[158], "Transparency", 1)
  pcall(function() I[158].DoubleSided = true end)
  I[158].Anchored = true; I[158].CanCollide = false; I[158].CanQuery = false; I[158].CanTouch = false; I[158].CastShadow = false
  I[158].Parent = folder
  I[159] = meshPart(assets, "sim:star5"); I[159].Name = "EShoot9"
  I[159]:SetAttribute("SimPath", "EShoot9")
  soft(I[159], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[159], "Size", Vector3.new(1.4, 1.33, 0.518))
  soft(I[159], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[159], "Material", Enum.Material.SmoothPlastic)
  soft(I[159], "Transparency", 1)
  pcall(function() I[159].DoubleSided = true end)
  I[159].Anchored = true; I[159].CanCollide = false; I[159].CanQuery = false; I[159].CanTouch = false; I[159].CastShadow = false
  I[159].Parent = folder
  I[160] = Instance.new("Attachment"); I[160].Name = "T0"
  I[160]:SetAttribute("SimPath", "EShoot9.T0")
  soft(I[160], "CFrame", CFrame.new(0, 0.63, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[160].Parent = I[159]
  I[161] = Instance.new("Attachment"); I[161].Name = "T1"
  I[161]:SetAttribute("SimPath", "EShoot9.T1")
  soft(I[161], "CFrame", CFrame.new(0, -0.63, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[161].Parent = I[159]
  I[162] = Instance.new("Trail"); I[162].Name = "Trail"
  I[162]:SetAttribute("SimPath", "EShoot9.Trail")
  soft(I[162], "Brightness", 5)
  soft(I[162], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[162], "Enabled", true)
  soft(I[162], "FaceCamera", true)
  soft(I[162], "Lifetime", 0.398)
  soft(I[162], "LightEmission", 0.5)
  soft(I[162], "LightInfluence", 0)
  soft(I[162], "MinLength", 0.05)
  I[162].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[162], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[162], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[162].Parent = I[159]
  I[163] = meshPart(assets, "sim:star5"); I[163].Name = "EShoot9Glow"
  I[163]:SetAttribute("SimPath", "EShoot9Glow")
  soft(I[163], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[163], "Size", Vector3.new(1.456, 1.3832, 0.5387))
  soft(I[163], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[163], "Material", Enum.Material.Neon)
  soft(I[163], "Transparency", 1)
  pcall(function() I[163].DoubleSided = true end)
  I[163].Anchored = true; I[163].CanCollide = false; I[163].CanQuery = false; I[163].CanTouch = false; I[163].CastShadow = false
  I[163].Parent = folder
  I[164] = meshPart(assets, "sim:star5"); I[164].Name = "EShoot10"
  I[164]:SetAttribute("SimPath", "EShoot10")
  soft(I[164], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[164], "Size", Vector3.new(1.149, 1.0915, 0.4251))
  soft(I[164], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[164], "Material", Enum.Material.SmoothPlastic)
  soft(I[164], "Transparency", 1)
  pcall(function() I[164].DoubleSided = true end)
  I[164].Anchored = true; I[164].CanCollide = false; I[164].CanQuery = false; I[164].CanTouch = false; I[164].CastShadow = false
  I[164].Parent = folder
  I[165] = Instance.new("Attachment"); I[165].Name = "T0"
  I[165]:SetAttribute("SimPath", "EShoot10.T0")
  soft(I[165], "CFrame", CFrame.new(0, 0.517, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[165].Parent = I[164]
  I[166] = Instance.new("Attachment"); I[166].Name = "T1"
  I[166]:SetAttribute("SimPath", "EShoot10.T1")
  soft(I[166], "CFrame", CFrame.new(0, -0.517, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[166].Parent = I[164]
  I[167] = Instance.new("Trail"); I[167].Name = "Trail"
  I[167]:SetAttribute("SimPath", "EShoot10.Trail")
  soft(I[167], "Brightness", 5)
  soft(I[167], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[167], "Enabled", true)
  soft(I[167], "FaceCamera", true)
  soft(I[167], "Lifetime", 0.398)
  soft(I[167], "LightEmission", 0.5)
  soft(I[167], "LightInfluence", 0)
  soft(I[167], "MinLength", 0.05)
  I[167].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[167], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[167], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[167].Parent = I[164]
  I[168] = meshPart(assets, "sim:star5"); I[168].Name = "EShoot10Glow"
  I[168]:SetAttribute("SimPath", "EShoot10Glow")
  soft(I[168], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[168], "Size", Vector3.new(1.1949, 1.1352, 0.4421))
  soft(I[168], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[168], "Material", Enum.Material.Neon)
  soft(I[168], "Transparency", 1)
  pcall(function() I[168].DoubleSided = true end)
  I[168].Anchored = true; I[168].CanCollide = false; I[168].CanQuery = false; I[168].CanTouch = false; I[168].CastShadow = false
  I[168].Parent = folder
  I[169] = Instance.new("Part"); I[169].Name = "Cloud"
  I[169]:SetAttribute("SimPath", "Cloud")
  soft(I[169], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[169], "Size", Vector3.new(4, 3, 4))
  soft(I[169], "Transparency", 1)
  soft(I[169], "Shape", Enum.PartType.Ball)
  I[169].Anchored = true; I[169].CanCollide = false; I[169].CanQuery = false; I[169].CanTouch = false; I[169].CastShadow = false
  I[169].Parent = folder
  I[170] = Instance.new("ParticleEmitter"); I[170].Name = "Cloud"
  I[170]:SetAttribute("SimPath", "Cloud.Cloud")
  soft(I[170], "Brightness", 2.2)
  soft(I[170], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.55, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[170], "Drag", 1.476)
  soft(I[170], "Enabled", true)
  soft(I[170], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[170], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[170], "FlipbookBlendFrames", false)
  soft(I[170], "Lifetime", NumberRange.new(1.35, 2.25))
  soft(I[170], "LightEmission", 0.3)
  soft(I[170], "LightInfluence", 0)
  soft(I[170], "Rate", 0)
  soft(I[170], "RotSpeed", NumberRange.new(-20, 20))
  soft(I[170], "Rotation", NumberRange.new(0, 360))
  soft(I[170], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[170], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.625, 0), NumberSequenceKeypoint.new(1, 3.25, 0)}))
  soft(I[170], "Speed", NumberRange.new(0.7378, 2.9512))
  I[170].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[170], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.2, 0.72, 0), NumberSequenceKeypoint.new(0.7, 0.8, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[170], "ZOffset", -1)
  I[170].Rate = 0
  I[170].Parent = I[169]
  I[171] = Instance.new("ParticleEmitter"); I[171].Name = "Mist"
  I[171]:SetAttribute("SimPath", "Cloud.Mist")
  soft(I[171], "Brightness", 1.4)
  soft(I[171], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[171], "Enabled", true)
  soft(I[171], "Lifetime", NumberRange.new(1.35, 2.25))
  soft(I[171], "LightEmission", 0.6)
  soft(I[171], "LightInfluence", 0)
  soft(I[171], "Rate", 0)
  soft(I[171], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[171], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.25, 0), NumberSequenceKeypoint.new(1, 4.55, 0)}))
  soft(I[171], "Speed", NumberRange.new(0.3689, 1.4756))
  I[171].Texture = tex(assets, "sim:glow_soft")
  soft(I[171], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.25, 0.8, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[171], "ZOffset", -2)
  I[171].Rate = 0
  I[171].Parent = I[169]
  I[172] = Instance.new("Part"); I[172].Name = "Twinkle"
  I[172]:SetAttribute("SimPath", "Twinkle")
  soft(I[172], "CFrame", CFrame.new(0, 3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[172], "Size", Vector3.new(9, 5, 8))
  soft(I[172], "Transparency", 1)
  soft(I[172], "Shape", Enum.PartType.Ball)
  I[172].Anchored = true; I[172].CanCollide = false; I[172].CanQuery = false; I[172].CanTouch = false; I[172].CastShadow = false
  I[172].Parent = folder
  I[173] = Instance.new("ParticleEmitter"); I[173].Name = "Up"
  I[173]:SetAttribute("SimPath", "Twinkle.Up")
  soft(I[173], "Acceleration", Vector3.new(0, 1.045, 0))
  soft(I[173], "Brightness", 5)
  soft(I[173], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[173], "Enabled", false)
  soft(I[173], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[173], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[173], "FlipbookStartRandom", true)
  soft(I[173], "Lifetime", NumberRange.new(1.05, 1.95))
  soft(I[173], "LightEmission", 0.7)
  soft(I[173], "LightInfluence", 0)
  soft(I[173], "Rate", 0)
  soft(I[173], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[173], "Rotation", NumberRange.new(-20, 20))
  soft(I[173], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[173], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.25, 0.5, 0.175), NumberSequenceKeypoint.new(0.5, 0.25, 0.1), NumberSequenceKeypoint.new(0.7, 0.45, 0.15), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[173], "Speed", NumberRange.new(0.2951, 1.1805))
  I[173].Texture = tex(assets, "sim:impact_star4_2x2")
  I[173].Rate = 0
  I[173].Parent = I[172]
  I[174] = Instance.new("Part"); I[174].Name = "Lamp"
  I[174]:SetAttribute("SimPath", "Lamp")
  soft(I[174], "CFrame", CFrame.new(0, 4, 1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[174], "Size", Vector3.new(1, 1, 1))
  soft(I[174], "Transparency", 1)
  I[174].Anchored = true; I[174].CanCollide = false; I[174].CanQuery = false; I[174].CanTouch = false; I[174].CastShadow = false
  I[174].Parent = folder
  I[175] = Instance.new("PointLight"); I[175].Name = "L"
  I[175]:SetAttribute("SimPath", "Lamp.L")
  soft(I[175], "Brightness", 0)
  soft(I[175], "Color", Color3.new(0.62, 0.66, 1))
  soft(I[175], "Enabled", true)
  soft(I[175], "Range", 24)
  I[175].Parent = I[174]
  I[176] = Instance.new("Part"); I[176].Name = "Late0"
  I[176]:SetAttribute("SimPath", "Late0")
  soft(I[176], "CFrame", CFrame.new(0, 1.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[176], "Size", Vector3.new(7.2, 2.4, 7.2))
  soft(I[176], "Transparency", 1)
  I[176].Anchored = true; I[176].CanCollide = false; I[176].CanQuery = false; I[176].CanTouch = false; I[176].CastShadow = false
  I[176].Parent = folder
  I[177] = Instance.new("ParticleEmitter"); I[177].Name = "Mote"
  I[177]:SetAttribute("SimPath", "Late0.Mote")
  soft(I[177], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[177], "Brightness", 6)
  soft(I[177], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.5, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[177], "Drag", 0.6)
  soft(I[177], "Enabled", true)
  soft(I[177], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[177], "LightEmission", 1)
  soft(I[177], "LightInfluence", 0)
  soft(I[177], "Rate", 0)
  soft(I[177], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[177], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.168, 0.064), NumberSequenceKeypoint.new(0.7, 0.12, 0.048), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[177], "Speed", NumberRange.new(0.4, 1.6))
  I[177].Texture = tex(assets, "sim:glow_soft")
  I[177].Rate = 0
  I[177].Parent = I[176]
  I[178] = Instance.new("ParticleEmitter"); I[178].Name = "Wink"
  I[178]:SetAttribute("SimPath", "Late0.Wink")
  soft(I[178], "Brightness", 4)
  soft(I[178], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[178], "Enabled", true)
  soft(I[178], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[178], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[178], "FlipbookStartRandom", true)
  soft(I[178], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[178], "LightEmission", 0.9)
  soft(I[178], "LightInfluence", 0)
  soft(I[178], "Rate", 0)
  soft(I[178], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[178], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.6, 0.2), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[178], "Speed", NumberRange.new(0.1, 0.1))
  I[178].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[178], "ZOffset", 2)
  I[178].Rate = 0
  I[178].Parent = I[176]
  I[179] = Instance.new("Part"); I[179].Name = "Late0Floor"
  I[179]:SetAttribute("SimPath", "Late0Floor")
  soft(I[179], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[179], "Size", Vector3.new(1, 1, 1))
  soft(I[179], "Transparency", 1)
  I[179].Anchored = true; I[179].CanCollide = false; I[179].CanQuery = false; I[179].CanTouch = false; I[179].CastShadow = false
  I[179].Parent = folder
  I[180] = Instance.new("Attachment"); I[180].Name = "A"
  I[180]:SetAttribute("SimPath", "Late0Floor.A")
  soft(I[180], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[180].Parent = I[179]
  I[181] = Instance.new("ParticleEmitter"); I[181].Name = "Ring"
  I[181]:SetAttribute("SimPath", "Late0Floor.A.Ring")
  soft(I[181], "Brightness", 4)
  soft(I[181], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[181], "Enabled", true)
  soft(I[181], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[181], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[181], "FlipbookBlendFrames", false)
  soft(I[181], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[181], "LightEmission", 0.4)
  soft(I[181], "LightInfluence", 0)
  soft(I[181], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[181], "Rate", 0)
  soft(I[181], "Rotation", NumberRange.new(0, 360))
  soft(I[181], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2, 0), NumberSequenceKeypoint.new(0.4, 6.8, 0), NumberSequenceKeypoint.new(1, 9.6, 0)}))
  soft(I[181], "Speed", NumberRange.new(0.01, 0.01))
  I[181].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[181], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[181].Rate = 0
  I[181].Parent = I[180]
  I[182] = Instance.new("ParticleEmitter"); I[182].Name = "Pool"
  I[182]:SetAttribute("SimPath", "Late0Floor.A.Pool")
  soft(I[182], "Brightness", 2)
  soft(I[182], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[182], "Enabled", true)
  soft(I[182], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[182], "LightEmission", 0.8)
  soft(I[182], "LightInfluence", 0)
  soft(I[182], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[182], "Rate", 0)
  soft(I[182], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.8, 0), NumberSequenceKeypoint.new(1, 6.8, 0)}))
  soft(I[182], "Speed", NumberRange.new(0.01, 0.01))
  I[182].Texture = tex(assets, "sim:glow_falloff")
  soft(I[182], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[182].Rate = 0
  I[182].Parent = I[180]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D0.A" then I[57].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D1.A" then I[57].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D1.A" then I[58].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D2.A" then I[58].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D2.A" then I[59].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D3.A" then I[59].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D3.A" then I[60].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D4.A" then I[60].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D4.A" then I[61].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D5.A" then I[61].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D5.A" then I[62].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D6.A" then I[62].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D6.A" then I[63].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D7.A" then I[63].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D6.A" then I[64].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D8.A" then I[64].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D4.A" then I[65].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D9.A" then I[65].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D9.A" then I[66].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D10.A" then I[66].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D10.A" then I[67].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D11.A" then I[67].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D11.A" then I[68].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D3.A" then I[68].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D4.A" then I[69].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D12.A" then I[69].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D3.A" then I[70].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "D13.A" then I[70].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin0.T0" then I[74].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin0.T1" then I[74].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin1.T0" then I[78].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin1.T1" then I[78].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin2.T0" then I[82].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin2.T1" then I[82].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot0.T0" then I[117].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot0.T1" then I[117].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot1.T0" then I[122].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot1.T1" then I[122].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot2.T0" then I[127].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot2.T1" then I[127].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot3.T0" then I[132].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot3.T1" then I[132].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot4.T0" then I[137].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot4.T1" then I[137].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot5.T0" then I[142].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot5.T1" then I[142].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot6.T0" then I[147].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot6.T1" then I[147].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot7.T0" then I[152].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot7.T1" then I[152].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot8.T0" then I[157].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot8.T1" then I[157].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot9.T0" then I[162].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot9.T1" then I[162].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot10.T0" then I[167].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "EShoot10.T1" then I[167].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(4.5, 6.5, 15), Vector3.new(0, 3.8, 0)); cam.FieldOfView = 50 end
  task.delay(0.1520, function() local x = find(h, "D0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.1520, function() local x = find(h, "D0"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.285, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.36, 0.36, 0.36)}):Play() end)
  task.delay(0.1520, function() local x = find(h, "D0.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(0.1520, function() local x = find(h, "D0.A.Tw"); if not x then return end; x.Enabled = true task.delay(1.748, function() local x = find(h, "D0.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.1900, function() local x = find(h, "Spin0"); local P = {Vector3.new(2.6, 2.829, 0), Vector3.new(2.464, 2.805, 0.801), Vector3.new(2.088, 2.724, 1.517), Vector3.new(1.512, 2.594, 2.081), Vector3.new(0.792, 2.429, 2.437), Vector3.new(0, 2.247, 2.553), Vector3.new(-0.786, 2.066, 2.419), Vector3.new(-1.49, 1.905, 2.05), Vector3.new(-2.043, 1.781, 1.484), Vector3.new(-2.393, 1.706, 0.777), Vector3.new(-2.506, 1.687, 0), Vector3.new(-2.375, 1.729, -0.772), Vector3.new(-2.012, 1.826, -1.462), Vector3.new(-1.457, 1.969, -2.005), Vector3.new(-0.763, 2.147, -2.348), Vector3.new(0, 2.341, -2.459), Vector3.new(0.757, 2.533, -2.33), Vector3.new(1.435, 2.706, -1.975), Vector3.new(1.967, 2.845, -1.429), Vector3.new(2.303, 2.935, -0.748), Vector3.new(2.413, 2.971, 0), Vector3.new(2.286, 2.95, 0.743), Vector3.new(1.937, 2.875, 1.407), Vector3.new(1.402, 2.755, 1.929), Vector3.new(0.734, 2.603, 2.259), Vector3.new(0, 2.434, 2.366), Vector3.new(-0.728, 2.268, 2.241), Vector3.new(-1.379, 2.119, 1.899), Vector3.new(-1.891, 2.005, 1.374), Vector3.new(-2.214, 1.936, 0.719), Vector3.new(-2.319, 1.92, 0), Vector3.new(-2.196, 1.959, -0.714), Vector3.new(-1.861, 2.05, -1.352), Vector3.new(-1.346, 2.184, -1.853), Vector3.new(-0.705, 2.348, -2.17), Vector3.new(0, 2.528, -2.272), Vector3.new(0.699, 2.707, -2.152), Vector3.new(1.324, 2.867, -1.823), Vector3.new(1.815, 2.995, -1.319), Vector3.new(2.125, 3.08, -0.69), Vector3.new(2.225, 3.113, 0), Vector3.new(2.107, 3.094, 0.685), Vector3.new(1.785, 3.026, 1.297), Vector3.new(1.291, 2.916, 1.777), Vector3.new(0.676, 2.776, 2.08), Vector3.new(0, 2.622, 2.178), Vector3.new(-0.67, 2.469, 2.063), Vector3.new(-1.269, 2.334, 1.747), Vector3.new(-1.739, 2.229, 1.264), Vector3.new(-2.036, 2.167, 0.661), Vector3.new(-2.131, 2.153, 0), Vector3.new(-2.018, 2.19, -0.656), Vector3.new(-1.709, 2.274, -1.242), Vector3.new(-1.236, 2.398, -1.701), Vector3.new(-0.647, 2.55, -1.991), Vector3.new(0, 2.716, -2.084), Vector3.new(0.641, 2.88, -1.973), Vector3.new(1.214, 3.028, -1.671), Vector3.new(1.664, 3.146, -1.209), Vector3.new(1.947, 3.224, -0.633), Vector3.new(2.038, 3.255, 0), Vector3.new(1.929, 3.239, 0.627), Vector3.new(1.633, 3.176, 1.187), Vector3.new(1.181, 3.076, 1.626), Vector3.new(0.618, 2.95, 1.902)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.672, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1900, function() local x = find(h, "Spin0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1900, function() local x = find(h, "Spin1"); local P = {Vector3.new(-1.3, 1.886, 2.252), Vector3.new(-1.925, 1.744, 1.733), Vector3.new(-2.358, 1.648, 1.05), Vector3.new(-2.558, 1.609, 0.269), Vector3.new(-2.507, 1.631, -0.533), Vector3.new(-2.211, 1.712, -1.277), Vector3.new(-1.702, 1.844, -1.89), Vector3.new(-1.031, 2.016, -2.315), Vector3.new(-0.264, 2.211, -2.511), Vector3.new(0.523, 2.411, -2.461), Vector3.new(1.253, 2.597, -2.17), Vector3.new(1.856, 2.752, -1.671), Vector3.new(2.272, 2.862, -1.012), Vector3.new(2.465, 2.918, -0.259), Vector3.new(2.415, 2.915, 0.513), Vector3.new(2.13, 2.856, 1.23), Vector3.new(1.639, 2.747, 1.821), Vector3.new(0.993, 2.6, 2.23), Vector3.new(0.254, 2.43, 2.418), Vector3.new(-0.504, 2.256, 2.369), Vector3.new(-1.206, 2.096, 2.089), Vector3.new(-1.786, 1.965, 1.608), Vector3.new(-2.187, 1.877, 0.974), Vector3.new(-2.371, 1.842, 0.249), Vector3.new(-2.323, 1.863, -0.494), Vector3.new(-2.049, 1.939, -1.183), Vector3.new(-1.577, 2.062, -1.751), Vector3.new(-0.955, 2.222, -2.144), Vector3.new(-0.244, 2.403, -2.325), Vector3.new(0.484, 2.589, -2.277), Vector3.new(1.159, 2.762, -2.008), Vector3.new(1.716, 2.906, -1.545), Vector3.new(2.101, 3.008, -0.935), Vector3.new(2.278, 3.06, -0.239), Vector3.new(2.231, 3.059, 0.474), Vector3.new(1.968, 3.004, 1.136), Vector3.new(1.514, 2.904, 1.681), Vector3.new(0.916, 2.769, 2.058), Vector3.new(0.235, 2.613, 2.231), Vector3.new(-0.465, 2.453, 2.186), Vector3.new(-1.112, 2.306, 1.927), Vector3.new(-1.647, 2.186, 1.483), Vector3.new(-2.016, 2.106, 0.897), Vector3.new(-2.185, 2.075, 0.23), Vector3.new(-2.14, 2.095, -0.455), Vector3.new(-1.886, 2.166, -1.089), Vector3.new(-1.451, 2.28, -1.612), Vector3.new(-0.878, 2.428, -1.973), Vector3.new(-0.225, 2.596, -2.138), Vector3.new(0.445, 2.767, -2.094), Vector3.new(1.066, 2.927, -1.846), Vector3.new(1.577, 3.06, -1.42), Vector3.new(1.93, 3.154, -0.859), Vector3.new(2.092, 3.203, -0.22), Vector3.new(2.048, 3.202, 0.435), Vector3.new(1.805, 3.152, 1.042), Vector3.new(1.388, 3.061, 1.542), Vector3.new(0.84, 2.938, 1.887), Vector3.new(0.215, 2.796, 2.045), Vector3.new(-0.426, 2.65, 2.002), Vector3.new(-1.019, 2.516, 1.765), Vector3.new(-1.507, 2.407, 1.357), Vector3.new(-1.844, 2.335, 0.821), Vector3.new(-1.998, 2.307, 0.21), Vector3.new(-1.956, 2.327, -0.416)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.672, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1900, function() local x = find(h, "Spin1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1900, function() local x = find(h, "Spin2"); local P = {Vector3.new(-1.3, 1.886, -2.252), Vector3.new(-0.539, 2.079, -2.534), Vector3.new(0.27, 2.284, -2.567), Vector3.new(1.046, 2.481, -2.35), Vector3.new(1.715, 2.652, -1.904), Vector3.new(2.211, 2.782, -1.277), Vector3.new(2.488, 2.858, -0.529), Vector3.new(2.52, 2.875, 0.265), Vector3.new(2.307, 2.833, 1.027), Vector3.new(1.869, 2.737, 1.683), Vector3.new(1.253, 2.597, 2.17), Vector3.new(0.519, 2.429, 2.442), Vector3.new(-0.26, 2.25, 2.474), Vector3.new(-1.008, 2.078, 2.264), Vector3.new(-1.652, 1.932, 1.835), Vector3.new(-2.13, 1.825, 1.23), Vector3.new(-2.396, 1.77, 0.509), Vector3.new(-2.427, 1.772, -0.255), Vector3.new(-2.221, 1.831, -0.989), Vector3.new(-1.8, 1.943, -1.621), Vector3.new(-1.206, 2.096, -2.089), Vector3.new(-0.5, 2.276, -2.351), Vector3.new(0.25, 2.467, -2.381), Vector3.new(0.97, 2.65, -2.178), Vector3.new(1.589, 2.809, -1.765), Vector3.new(2.049, 2.93, -1.183), Vector3.new(2.305, 3.001, -0.49), Vector3.new(2.334, 3.018, 0.245), Vector3.new(2.135, 2.979, 0.951), Vector3.new(1.73, 2.89, 1.558), Vector3.new(1.159, 2.762, 2.008), Vector3.new(0.48, 2.607, 2.259), Vector3.new(-0.24, 2.442, 2.287), Vector3.new(-0.932, 2.284, 2.093), Vector3.new(-1.526, 2.149, 1.695), Vector3.new(-1.968, 2.052, 1.136), Vector3.new(-2.213, 2.002, 0.47), Vector3.new(-2.241, 2.005, -0.236), Vector3.new(-2.05, 2.06, -0.913), Vector3.new(-1.66, 2.164, -1.495), Vector3.new(-1.113, 2.306, -1.927), Vector3.new(-0.461, 2.473, -2.167), Vector3.new(0.231, 2.65, -2.194), Vector3.new(0.894, 2.819, -2.007), Vector3.new(1.464, 2.967, -1.626), Vector3.new(1.886, 3.078, -1.089), Vector3.new(2.121, 3.144, -0.451), Vector3.new(2.148, 3.16, 0.226), Vector3.new(1.964, 3.125, 0.874), Vector3.new(1.591, 3.044, 1.432), Vector3.new(1.066, 2.927, 1.846), Vector3.new(0.441, 2.785, 2.076), Vector3.new(-0.221, 2.634, 2.101), Vector3.new(-0.855, 2.49, 1.921), Vector3.new(-1.401, 2.367, 1.556), Vector3.new(-1.805, 2.279, 1.042), Vector3.new(-2.03, 2.234, 0.431), Vector3.new(-2.054, 2.237, -0.216), Vector3.new(-1.878, 2.289, -0.836), Vector3.new(-1.521, 2.385, -1.37), Vector3.new(-1.019, 2.516, -1.765), Vector3.new(-0.422, 2.67, -1.984), Vector3.new(0.211, 2.832, -2.008), Vector3.new(0.817, 2.988, -1.836), Vector3.new(1.338, 3.124, -1.486)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.672, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1900, function() local x = find(h, "Spin2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.2185, function() local x = find(h, "D1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.2185, function() local x = find(h, "D1"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.285, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.36, 0.36, 0.36)}):Play() end)
  task.delay(0.2185, function() local x = find(h, "D1.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(0.2185, function() local x = find(h, "D1.A.Tw"); if not x then return end; x.Enabled = true task.delay(1.6815, function() local x = find(h, "D1.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.2280, function() local x = find(h, "Hop0.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.2280, function() local x = find(h, "Cracks"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.2280, function() local x = find(h, "Cracks"); x.Size = Vector3.new(3, 0.05, 3); TweenService:Create(x, TweenInfo.new(1.52, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(13, 0.05, 13)}):Play() end)
  task.delay(0.2755, function() local x = find(h, "J0"); if not x then return end; x.Enabled = true end)
  task.delay(0.2755, function() local x = find(h, "J0"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.24}):Play() end)
  task.delay(0.2755, function() local x = find(h, "J0"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.24}):Play() end)
  task.delay(0.2850, function() local x = find(h, "D2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.2850, function() local x = find(h, "D2"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.285, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.36, 0.36, 0.36)}):Play() end)
  task.delay(0.2850, function() local x = find(h, "D2.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(0.2850, function() local x = find(h, "D2.A.Tw"); if not x then return end; x.Enabled = true task.delay(1.615, function() local x = find(h, "D2.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.3420, function() local x = find(h, "J1"); if not x then return end; x.Enabled = true end)
  task.delay(0.3420, function() local x = find(h, "J1"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.24}):Play() end)
  task.delay(0.3420, function() local x = find(h, "J1"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.24}):Play() end)
  task.delay(0.3515, function() local x = find(h, "D3"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.3515, function() local x = find(h, "D3"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.285, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.36, 0.36, 0.36)}):Play() end)
  task.delay(0.3515, function() local x = find(h, "D3.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(0.3515, function() local x = find(h, "D3.A.Tw"); if not x then return end; x.Enabled = true task.delay(1.5485, function() local x = find(h, "D3.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.4085, function() local x = find(h, "J2"); if not x then return end; x.Enabled = true end)
  task.delay(0.4085, function() local x = find(h, "J2"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.24}):Play() end)
  task.delay(0.4085, function() local x = find(h, "J2"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.24}):Play() end)
  task.delay(0.4180, function() local x = find(h, "D4"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.4180, function() local x = find(h, "D4"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.285, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.36, 0.36, 0.36)}):Play() end)
  task.delay(0.4180, function() local x = find(h, "D4.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(0.4180, function() local x = find(h, "D4.A.Tw"); if not x then return end; x.Enabled = true task.delay(1.482, function() local x = find(h, "D4.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.4750, function() local x = find(h, "J3"); if not x then return end; x.Enabled = true end)
  task.delay(0.4750, function() local x = find(h, "J3"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.24}):Play() end)
  task.delay(0.4750, function() local x = find(h, "J3"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.24}):Play() end)
  task.delay(0.4845, function() local x = find(h, "D5"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.4845, function() local x = find(h, "D5"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.285, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.36, 0.36, 0.36)}):Play() end)
  task.delay(0.4845, function() local x = find(h, "D5.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(0.4845, function() local x = find(h, "D5.A.Tw"); if not x then return end; x.Enabled = true task.delay(1.4155, function() local x = find(h, "D5.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.5415, function() local x = find(h, "J4"); if not x then return end; x.Enabled = true end)
  task.delay(0.5415, function() local x = find(h, "J4"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.24}):Play() end)
  task.delay(0.5415, function() local x = find(h, "J4"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.24}):Play() end)
  task.delay(0.5510, function() local x = find(h, "D6"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.5510, function() local x = find(h, "D6"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.285, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.36, 0.36, 0.36)}):Play() end)
  task.delay(0.5510, function() local x = find(h, "D6.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(0.5510, function() local x = find(h, "D6.A.Tw"); if not x then return end; x.Enabled = true task.delay(1.349, function() local x = find(h, "D6.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.6080, function() local x = find(h, "J5"); if not x then return end; x.Enabled = true end)
  task.delay(0.6080, function() local x = find(h, "J5"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.24}):Play() end)
  task.delay(0.6080, function() local x = find(h, "J5"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.24}):Play() end)
  task.delay(0.6175, function() local x = find(h, "D7"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6175, function() local x = find(h, "D7"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.285, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.36, 0.36, 0.36)}):Play() end)
  task.delay(0.6175, function() local x = find(h, "D7.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(0.6175, function() local x = find(h, "D7.A.Tw"); if not x then return end; x.Enabled = true task.delay(1.2825, function() local x = find(h, "D7.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.6745, function() local x = find(h, "J6"); if not x then return end; x.Enabled = true end)
  task.delay(0.6745, function() local x = find(h, "J6"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.24}):Play() end)
  task.delay(0.6745, function() local x = find(h, "J6"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.24}):Play() end)
  task.delay(0.6840, function() local x = find(h, "D8"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6840, function() local x = find(h, "D8"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.285, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.36, 0.36, 0.36)}):Play() end)
  task.delay(0.6840, function() local x = find(h, "D8.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(0.6840, function() local x = find(h, "D8.A.Tw"); if not x then return end; x.Enabled = true task.delay(1.216, function() local x = find(h, "D8.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.7410, function() local x = find(h, "J7"); if not x then return end; x.Enabled = true end)
  task.delay(0.7410, function() local x = find(h, "J7"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.24}):Play() end)
  task.delay(0.7410, function() local x = find(h, "J7"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.24}):Play() end)
  task.delay(0.7505, function() local x = find(h, "D9"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7505, function() local x = find(h, "D9"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.285, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.36, 0.36, 0.36)}):Play() end)
  task.delay(0.7505, function() local x = find(h, "D9.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(0.7505, function() local x = find(h, "D9.A.Tw"); if not x then return end; x.Enabled = true task.delay(1.1495, function() local x = find(h, "D9.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.7600, function() local x = find(h, "Hop1.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8075, function() local x = find(h, "J8"); if not x then return end; x.Enabled = true end)
  task.delay(0.8075, function() local x = find(h, "J8"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.24}):Play() end)
  task.delay(0.8075, function() local x = find(h, "J8"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.24}):Play() end)
  task.delay(0.8170, function() local x = find(h, "D10"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8170, function() local x = find(h, "D10"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.285, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.36, 0.36, 0.36)}):Play() end)
  task.delay(0.8170, function() local x = find(h, "D10.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(0.8170, function() local x = find(h, "D10.A.Tw"); if not x then return end; x.Enabled = true task.delay(1.083, function() local x = find(h, "D10.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.8550, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Rate = 45.17 end)
  task.delay(0.8550, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = true task.delay(0.855, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.8740, function() local x = find(h, "J9"); if not x then return end; x.Enabled = true end)
  task.delay(0.8740, function() local x = find(h, "J9"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.24}):Play() end)
  task.delay(0.8740, function() local x = find(h, "J9"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.24}):Play() end)
  task.delay(0.8835, function() local x = find(h, "D11"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8835, function() local x = find(h, "D11"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.285, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.36, 0.36, 0.36)}):Play() end)
  task.delay(0.8835, function() local x = find(h, "D11.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(0.8835, function() local x = find(h, "D11.A.Tw"); if not x then return end; x.Enabled = true task.delay(1.0165, function() local x = find(h, "D11.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.9405, function() local x = find(h, "J10"); if not x then return end; x.Enabled = true end)
  task.delay(0.9405, function() local x = find(h, "J10"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.24}):Play() end)
  task.delay(0.9405, function() local x = find(h, "J10"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.24}):Play() end)
  task.delay(0.9405, function() local x = find(h, "J11"); if not x then return end; x.Enabled = true end)
  task.delay(0.9405, function() local x = find(h, "J11"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.24}):Play() end)
  task.delay(0.9405, function() local x = find(h, "J11"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.24}):Play() end)
  task.delay(0.9500, function() local x = find(h, "D12"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9500, function() local x = find(h, "D12"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.285, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.36, 0.36, 0.36)}):Play() end)
  task.delay(0.9500, function() local x = find(h, "D12.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(0.9500, function() local x = find(h, "D12.A.Tw"); if not x then return end; x.Enabled = true task.delay(0.95, function() local x = find(h, "D12.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.0070, function() local x = find(h, "J12"); if not x then return end; x.Enabled = true end)
  task.delay(1.0070, function() local x = find(h, "J12"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.24}):Play() end)
  task.delay(1.0070, function() local x = find(h, "J12"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.24}):Play() end)
  task.delay(1.0165, function() local x = find(h, "D13"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0165, function() local x = find(h, "D13"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.285, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.36, 0.36, 0.36)}):Play() end)
  task.delay(1.0165, function() local x = find(h, "D13.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(1.0165, function() local x = find(h, "D13.A.Tw"); if not x then return end; x.Enabled = true task.delay(0.8835, function() local x = find(h, "D13.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.0735, function() local x = find(h, "J13"); if not x then return end; x.Enabled = true end)
  task.delay(1.0735, function() local x = find(h, "J13"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.24}):Play() end)
  task.delay(1.0735, function() local x = find(h, "J13"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.228, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.24}):Play() end)
  task.delay(1.2920, function() local x = find(h, "Hop2.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.5960, function() local x = find(h, "D0"); TweenService:Create(x, TweenInfo.new(0.304, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5960, function() local x = find(h, "D1"); TweenService:Create(x, TweenInfo.new(0.304, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5960, function() local x = find(h, "D2"); TweenService:Create(x, TweenInfo.new(0.304, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5960, function() local x = find(h, "D3"); TweenService:Create(x, TweenInfo.new(0.304, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5960, function() local x = find(h, "D4"); TweenService:Create(x, TweenInfo.new(0.304, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5960, function() local x = find(h, "D5"); TweenService:Create(x, TweenInfo.new(0.304, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5960, function() local x = find(h, "D6"); TweenService:Create(x, TweenInfo.new(0.304, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5960, function() local x = find(h, "D7"); TweenService:Create(x, TweenInfo.new(0.304, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5960, function() local x = find(h, "D8"); TweenService:Create(x, TweenInfo.new(0.304, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5960, function() local x = find(h, "D9"); TweenService:Create(x, TweenInfo.new(0.304, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5960, function() local x = find(h, "D10"); TweenService:Create(x, TweenInfo.new(0.304, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5960, function() local x = find(h, "D11"); TweenService:Create(x, TweenInfo.new(0.304, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5960, function() local x = find(h, "D12"); TweenService:Create(x, TweenInfo.new(0.304, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5960, function() local x = find(h, "D13"); TweenService:Create(x, TweenInfo.new(0.304, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J0"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J0"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J1"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J1"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J2"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J2"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J3"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J3"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J4"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J4"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J5"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J5"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J6"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J6"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J7"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J7"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J8"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J8"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J9"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J9"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J10"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J10"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J11"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J11"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J12"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J12"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J13"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.6150, function() local x = find(h, "J13"); TweenService:Create(x, TweenInfo.new(0.266, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.8620, function() local x = find(h, "Spin0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.8620, function() local x = find(h, "Spin1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.8620, function() local x = find(h, "Spin2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.9000, function() local x = find(h, "D0"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.9000, function() local x = find(h, "D1"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.9000, function() local x = find(h, "D2"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.9000, function() local x = find(h, "D3"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.9000, function() local x = find(h, "D4"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.9000, function() local x = find(h, "D5"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.9000, function() local x = find(h, "D6"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.9000, function() local x = find(h, "D7"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.9000, function() local x = find(h, "D8"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.9000, function() local x = find(h, "D9"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.9000, function() local x = find(h, "D10"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.9000, function() local x = find(h, "D11"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.9000, function() local x = find(h, "D12"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.9000, function() local x = find(h, "D13"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.9000, function() local x = find(h, "J0"); if not x then return end; x.Enabled = false end)
  task.delay(1.9000, function() local x = find(h, "J1"); if not x then return end; x.Enabled = false end)
  task.delay(1.9000, function() local x = find(h, "J2"); if not x then return end; x.Enabled = false end)
  task.delay(1.9000, function() local x = find(h, "J3"); if not x then return end; x.Enabled = false end)
  task.delay(1.9000, function() local x = find(h, "J4"); if not x then return end; x.Enabled = false end)
  task.delay(1.9000, function() local x = find(h, "J5"); if not x then return end; x.Enabled = false end)
  task.delay(1.9000, function() local x = find(h, "J6"); if not x then return end; x.Enabled = false end)
  task.delay(1.9000, function() local x = find(h, "J7"); if not x then return end; x.Enabled = false end)
  task.delay(1.9000, function() local x = find(h, "J8"); if not x then return end; x.Enabled = false end)
  task.delay(1.9000, function() local x = find(h, "J9"); if not x then return end; x.Enabled = false end)
  task.delay(1.9000, function() local x = find(h, "J10"); if not x then return end; x.Enabled = false end)
  task.delay(1.9000, function() local x = find(h, "J11"); if not x then return end; x.Enabled = false end)
  task.delay(1.9000, function() local x = find(h, "J12"); if not x then return end; x.Enabled = false end)
  task.delay(1.9000, function() local x = find(h, "J13"); if not x then return end; x.Enabled = false end)
  task.delay(1.9000, function() local x = find(h, "Pop.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9000, function() local x = find(h, "Pop.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9000, function() local x = find(h, "Pop.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9000, function() local x = find(h, "Pop.Bits"); if x then if x:IsA("ParticleEmitter") then x:Emit(24) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9000, function() local x = find(h, "Pop.Streaks"); if x then if x:IsA("ParticleEmitter") then x:Emit(36) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9000, function() local x = find(h, "Pop.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9000, function() local x = find(h, "Ring.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9000, function() local x = find(h, "Dome"); if not x then return end; x.Transparency = 0.1 end)
  task.delay(1.9000, function() local x = find(h, "Dome"); TweenService:Create(x, TweenInfo.new(0.62, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(16, 7.2, 16)}):Play() end)
  task.delay(1.9000, function() local x = find(h, "DomeShell"); if not x then return end; x.Transparency = 0.6 end)
  task.delay(1.9000, function() local x = find(h, "DomeShell"); TweenService:Create(x, TweenInfo.new(0.62, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(14.4, 6.48, 14.4)}):Play() end)
  task.delay(1.9000, function() local x = find(h, "EShell0"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9000, function() toss(h, "EShell0", Vector3.new(10.48, 14.16, 0.19), Vector3.new(5.890, -4.200, -4.637)) end)
  task.delay(1.9000, function() local x = find(h, "EShell1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9000, function() toss(h, "EShell1", Vector3.new(12.93, 24.42, 8.53), Vector3.new(0.405, 4.211, 2.992)) end)
  task.delay(1.9000, function() local x = find(h, "EShell2"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9000, function() toss(h, "EShell2", Vector3.new(8.36, 22.63, 11.3), Vector3.new(6.612, 3.737, 7.350)) end)
  task.delay(1.9000, function() local x = find(h, "EShell3"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9000, function() toss(h, "EShell3", Vector3.new(2.71, 16.6, 10.76), Vector3.new(8.124, -1.114, 2.210)) end)
  task.delay(1.9000, function() local x = find(h, "EShell4"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9000, function() toss(h, "EShell4", Vector3.new(-3.17, 22.18, 17.57), Vector3.new(7.487, 6.220, 8.569)) end)
  task.delay(1.9000, function() local x = find(h, "EShell5"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9000, function() toss(h, "EShell5", Vector3.new(-11.8, 16.53, 11.07), Vector3.new(5.788, 1.283, -3.753)) end)
  task.delay(1.9000, function() local x = find(h, "EShell6"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9000, function() toss(h, "EShell6", Vector3.new(-10.87, 17.53, 2.81), Vector3.new(4.691, 6.506, -7.955)) end)
  task.delay(1.9000, function() local x = find(h, "EShell7"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9000, function() toss(h, "EShell7", Vector3.new(-14.29, 25.98, -1.25), Vector3.new(-3.322, -7.383, 1.741)) end)
  task.delay(1.9000, function() local x = find(h, "EShell8"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9000, function() toss(h, "EShell8", Vector3.new(-16.07, 17.77, -7.02), Vector3.new(8.005, 6.923, -2.133)) end)
  task.delay(1.9000, function() local x = find(h, "EShell9"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9000, function() toss(h, "EShell9", Vector3.new(-10.5, 20.08, -14.84), Vector3.new(-1.201, 3.845, -4.579)) end)
  task.delay(1.9000, function() local x = find(h, "EShell10"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9000, function() toss(h, "EShell10", Vector3.new(-3.21, 14.24, -14.66), Vector3.new(2.021, 2.307, -7.678)) end)
  task.delay(1.9000, function() local x = find(h, "EShell11"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9000, function() toss(h, "EShell11", Vector3.new(2.95, 14.73, -9.66), Vector3.new(3.072, 8.086, -4.344)) end)
  task.delay(1.9000, function() local x = find(h, "EShell12"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9000, function() toss(h, "EShell12", Vector3.new(8.56, 17.6, -12.49), Vector3.new(-2.144, 4.752, -8.257)) end)
  task.delay(1.9000, function() local x = find(h, "EShell13"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9000, function() toss(h, "EShell13", Vector3.new(9.99, 19.22, -5.79), Vector3.new(3.457, -6.949, -3.107)) end)
  task.delay(1.9000, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 0.765 end)
  task.delay(1.9000, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.3 end)
  task.delay(1.9000, function() if h.screen == false then return end; camfx("shake", {amp = 0.4, freq = 24, time = 0.49}) end)
  task.delay(1.9270, function() local x = find(h, "EShoot0"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9270, function() local x = find(h, "EShoot0Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(1.9270, function() local x = find(h, "EShoot0"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(5.491152895998107, 7.187958320361341, 1.6986126428810762), Vector3.new(9.983914356360195, 3.6963874961084024, 3.088386623420138)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0521, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9270, function() local x = find(h, "EShoot0Glow"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(5.491152895998107, 7.187958320361341, 1.6986126428810762), Vector3.new(9.983914356360195, 3.6963874961084024, 3.088386623420138)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0521, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9270, function() local x = find(h, "EShoot0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.0521); local ang = math.rad(305.257 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.0521 then c:Disconnect() end end) end)
  task.delay(1.9270, function() local x = find(h, "EShoot0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.0521); local ang = math.rad(305.257 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.0521 then c:Disconnect() end end) end)
  task.delay(1.9270, function() local x = find(h, "EShoot0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.9270, function() local x = find(h, "EShoot4"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9270, function() local x = find(h, "EShoot4Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(1.9270, function() local x = find(h, "EShoot4"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(-4.839122696605151, 7.971458437512116, 3.012343499492962), Vector3.new(-8.798404902918456, 3.9314375312536347, 5.476988180896294)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1291, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9270, function() local x = find(h, "EShoot4Glow"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(-4.839122696605151, 7.971458437512116, 3.012343499492962), Vector3.new(-8.798404902918456, 3.9314375312536347, 5.476988180896294)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1291, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9270, function() local x = find(h, "EShoot4"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1291); local ang = math.rad(303.924 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1291 then c:Disconnect() end end) end)
  task.delay(1.9270, function() local x = find(h, "EShoot4Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1291); local ang = math.rad(303.924 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1291 then c:Disconnect() end end) end)
  task.delay(1.9270, function() local x = find(h, "EShoot4.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.9270, function() local x = find(h, "EShoot8"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9270, function() local x = find(h, "EShoot8Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(1.9270, function() local x = find(h, "EShoot8"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(0.9130461876501901, 9.299617571860864, -5.760246788847677), Vector3.new(1.6600839775458, 4.329885271558259, -10.473175979723049)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3937, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9270, function() local x = find(h, "EShoot8Glow"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(0.9130461876501901, 9.299617571860864, -5.760246788847677), Vector3.new(1.6600839775458, 4.329885271558259, -10.473175979723049)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3937, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9270, function() local x = find(h, "EShoot8"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.3937); local ang = math.rad(300.474 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.3937 then c:Disconnect() end end) end)
  task.delay(1.9270, function() local x = find(h, "EShoot8Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.3937); local ang = math.rad(300.474 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.3937 then c:Disconnect() end end) end)
  task.delay(1.9270, function() local x = find(h, "EShoot8.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.9500, function() local x = find(h, "Late0Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9540, function() local x = find(h, "Cloud.Cloud"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9540, function() local x = find(h, "Cloud.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(3) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9675, function() local x = find(h, "EShoot1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9675, function() local x = find(h, "EShoot1Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(1.9675, function() local x = find(h, "EShoot1"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(3.120470539579226, 8.003394648726106, 3.7077797451775245), Vector3.new(5.673582799234955, 3.941018394617832, 6.741417718504589)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1874, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9675, function() local x = find(h, "EShoot1Glow"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(3.120470539579226, 8.003394648726106, 3.7077797451775245), Vector3.new(5.673582799234955, 3.941018394617832, 6.741417718504589)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1874, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9675, function() local x = find(h, "EShoot1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1874); local ang = math.rad(300.141 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1874 then c:Disconnect() end end) end)
  task.delay(1.9675, function() local x = find(h, "EShoot1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1874); local ang = math.rad(300.141 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1874 then c:Disconnect() end end) end)
  task.delay(1.9675, function() local x = find(h, "EShoot1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.9675, function() local x = find(h, "EShoot5"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9675, function() local x = find(h, "EShoot5Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(1.9675, function() local x = find(h, "EShoot5"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(-4.469922260519038, 6.62398012985163, -0.06437431584049469), Vector3.new(-8.127131382761887, 3.527194038955489, -0.11704421061908125)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1086, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9675, function() local x = find(h, "EShoot5Glow"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(-4.469922260519038, 6.62398012985163, -0.06437431584049469), Vector3.new(-8.127131382761887, 3.527194038955489, -0.11704421061908125)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1086, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9675, function() local x = find(h, "EShoot5"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1086); local ang = math.rad(301.188 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1086 then c:Disconnect() end end) end)
  task.delay(1.9675, function() local x = find(h, "EShoot5Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1086); local ang = math.rad(301.188 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1086 then c:Disconnect() end end) end)
  task.delay(1.9675, function() local x = find(h, "EShoot5.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.9675, function() local x = find(h, "EShoot9"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9675, function() local x = find(h, "EShoot9Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(1.9675, function() local x = find(h, "EShoot9"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(3.9395953614075663, 6.355049334648437, -4.416396387619455), Vector3.new(7.162900657104665, 3.446514800394531, -8.029811613853555)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3561, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9675, function() local x = find(h, "EShoot9Glow"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(3.9395953614075663, 6.355049334648437, -4.416396387619455), Vector3.new(7.162900657104665, 3.446514800394531, -8.029811613853555)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3561, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9675, function() local x = find(h, "EShoot9"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.3561); local ang = math.rad(298.346 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.3561 then c:Disconnect() end end) end)
  task.delay(1.9675, function() local x = find(h, "EShoot9Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.3561); local ang = math.rad(298.346 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.3561 then c:Disconnect() end end) end)
  task.delay(1.9675, function() local x = find(h, "EShoot9.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.9675, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(1.865, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Brightness = 0}):Play() end)
  task.delay(1.9675, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(1.9945, function() local x = find(h, "Ring.A.Ring2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0080, function() local x = find(h, "EShoot2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0080, function() local x = find(h, "EShoot2Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(2.0080, function() local x = find(h, "EShoot2"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(0.5945743171210359, 5.965539400134603, 4.605201632530008), Vector3.new(1.0810442129473379, 3.329661820040381, 8.373093877327287)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0855, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0080, function() local x = find(h, "EShoot2Glow"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(0.5945743171210359, 5.965539400134603, 4.605201632530008), Vector3.new(1.0810442129473379, 3.329661820040381, 8.373093877327287)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0855, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0080, function() local x = find(h, "EShoot2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.0855); local ang = math.rad(298.342 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.0855 then c:Disconnect() end end) end)
  task.delay(2.0080, function() local x = find(h, "EShoot2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.0855); local ang = math.rad(298.342 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.0855 then c:Disconnect() end end) end)
  task.delay(2.0080, function() local x = find(h, "EShoot2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.0080, function() local x = find(h, "EShoot6"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0080, function() local x = find(h, "EShoot6Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(2.0080, function() local x = find(h, "EShoot6"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(-4.053259278012138, 7.105086929112935, -2.6881248804151667), Vector3.new(-7.3695623236584336, 3.671526078733881, -4.88749978257303)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1812, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0080, function() local x = find(h, "EShoot6Glow"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(-4.053259278012138, 7.105086929112935, -2.6881248804151667), Vector3.new(-7.3695623236584336, 3.671526078733881, -4.88749978257303)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1812, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0080, function() local x = find(h, "EShoot6"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1812); local ang = math.rad(297.317 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1812 then c:Disconnect() end end) end)
  task.delay(2.0080, function() local x = find(h, "EShoot6Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1812); local ang = math.rad(297.317 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1812 then c:Disconnect() end end) end)
  task.delay(2.0080, function() local x = find(h, "EShoot6.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.0080, function() local x = find(h, "EShoot10"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0080, function() local x = find(h, "EShoot10Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(2.0080, function() local x = find(h, "EShoot10"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(5.239553732965569, 7.498207660086151, -1.4568528896570938), Vector3.new(9.52646133266467, 3.789462298025845, -2.6488234357401703)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1512, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0080, function() local x = find(h, "EShoot10Glow"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(5.239553732965569, 7.498207660086151, -1.4568528896570938), Vector3.new(9.52646133266467, 3.789462298025845, -2.6488234357401703)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1512, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0080, function() local x = find(h, "EShoot10"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1512); local ang = math.rad(297.632 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1512 then c:Disconnect() end end) end)
  task.delay(2.0080, function() local x = find(h, "EShoot10Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1512); local ang = math.rad(297.632 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1512 then c:Disconnect() end end) end)
  task.delay(2.0080, function() local x = find(h, "EShoot10.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.0200, function() local x = find(h, "Late0.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(21) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0350, function() local x = find(h, "Dome"); TweenService:Create(x, TweenInfo.new(0.485, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.0350, function() local x = find(h, "DomeShell"); TweenService:Create(x, TweenInfo.new(0.485, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.0485, function() local x = find(h, "EShoot3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0485, function() local x = find(h, "EShoot3Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(2.0485, function() local x = find(h, "EShoot3"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(-2.441983896049858, 8.72813405925867, 5.14963522632246), Vector3.new(-4.43997072009065, 4.158440217777601, 9.362973138768108)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1359, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0485, function() local x = find(h, "EShoot3Glow"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(-2.441983896049858, 8.72813405925867, 5.14963522632246), Vector3.new(-4.43997072009065, 4.158440217777601, 9.362973138768108)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1359, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0485, function() local x = find(h, "EShoot3"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1359); local ang = math.rad(294.765 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1359 then c:Disconnect() end end) end)
  task.delay(2.0485, function() local x = find(h, "EShoot3Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1359); local ang = math.rad(294.765 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1359 then c:Disconnect() end end) end)
  task.delay(2.0485, function() local x = find(h, "EShoot3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.0485, function() local x = find(h, "EShoot7"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0485, function() local x = find(h, "EShoot7Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(2.0485, function() local x = find(h, "EShoot7"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(-2.3757892231418376, 6.100591756912683, -5.406978446340185), Vector3.new(-4.319616769348795, 3.370177527073805, -9.8308699024367)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4267, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0485, function() local x = find(h, "EShoot7Glow"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(-2.3757892231418376, 6.100591756912683, -5.406978446340185), Vector3.new(-4.319616769348795, 3.370177527073805, -9.8308699024367)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4267, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0485, function() local x = find(h, "EShoot7"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4267); local ang = math.rad(292.92 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.4267 then c:Disconnect() end end) end)
  task.delay(2.0485, function() local x = find(h, "EShoot7Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4267); local ang = math.rad(292.92 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.4267 then c:Disconnect() end end) end)
  task.delay(2.0485, function() local x = find(h, "EShoot7.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.0600, function() local x = find(h, "Late0Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1700, function() local x = find(h, "Twinkle.Up"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.1700, function() local x = find(h, "Twinkle.Up"); if not x then return end; x.Enabled = true task.delay(1.75, function() local x = find(h, "Twinkle.Up"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(2.2500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.4733, function() local x = find(h, "EShoot0"); TweenService:Create(x, TweenInfo.new(0.5058, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1461, 0.1388, 0.054)}):Play() end)
  task.delay(2.4733, function() local x = find(h, "EShoot0Glow"); TweenService:Create(x, TweenInfo.new(0.5058, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1519, 0.1443, 0.0562)}):Play() end)
  task.delay(2.5156, function() local x = find(h, "EShoot4"); TweenService:Create(x, TweenInfo.new(0.5405, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1433, 0.1362, 0.053)}):Play() end)
  task.delay(2.5156, function() local x = find(h, "EShoot4Glow"); TweenService:Create(x, TweenInfo.new(0.5405, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1491, 0.1416, 0.0552)}):Play() end)
  task.delay(2.5503, function() local x = find(h, "EShoot5"); TweenService:Create(x, TweenInfo.new(0.5259, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1427, 0.1355, 0.0528)}):Play() end)
  task.delay(2.5503, function() local x = find(h, "EShoot5Glow"); TweenService:Create(x, TweenInfo.new(0.5259, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1484, 0.141, 0.0549)}):Play() end)
  task.delay(2.5833, function() local x = find(h, "EShoot2"); TweenService:Create(x, TweenInfo.new(0.5101, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1281, 0.1217, 0.0474)}):Play() end)
  task.delay(2.5833, function() local x = find(h, "EShoot2Glow"); TweenService:Create(x, TweenInfo.new(0.5101, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1333, 0.1266, 0.0493)}):Play() end)
  task.delay(2.5935, function() local x = find(h, "EShoot1"); TweenService:Create(x, TweenInfo.new(0.5613, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1477, 0.1403, 0.0546)}):Play() end)
  task.delay(2.5935, function() local x = find(h, "EShoot1Glow"); TweenService:Create(x, TweenInfo.new(0.5613, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1536, 0.1459, 0.0568)}):Play() end)
  task.delay(2.6196, function() local x = find(h, "EShoot10"); TweenService:Create(x, TweenInfo.new(0.5396, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1149, 0.1092, 0.0425)}):Play() end)
  task.delay(2.6196, function() local x = find(h, "EShoot10Glow"); TweenService:Create(x, TweenInfo.new(0.5396, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1195, 0.1135, 0.0442)}):Play() end)
  task.delay(2.6360, function() local x = find(h, "EShoot6"); TweenService:Create(x, TweenInfo.new(0.5531, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1221, 0.116, 0.0452)}):Play() end)
  task.delay(2.6360, function() local x = find(h, "EShoot6Glow"); TweenService:Create(x, TweenInfo.new(0.5531, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.127, 0.1206, 0.047)}):Play() end)
  task.delay(2.6570, function() local x = find(h, "EShoot3"); TweenService:Create(x, TweenInfo.new(0.5273, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1091, 0.1036, 0.0404)}):Play() end)
  task.delay(2.6570, function() local x = find(h, "EShoot3Glow"); TweenService:Create(x, TweenInfo.new(0.5273, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1135, 0.1078, 0.042)}):Play() end)
  task.delay(2.6610, function() local x = find(h, "EShoot8"); TweenService:Create(x, TweenInfo.new(0.6596, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1229, 0.1167, 0.0455)}):Play() end)
  task.delay(2.6610, function() local x = find(h, "EShoot8Glow"); TweenService:Create(x, TweenInfo.new(0.6596, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1278, 0.1214, 0.0473)}):Play() end)
  task.delay(2.6863, function() local x = find(h, "EShoot9"); TweenService:Create(x, TweenInfo.new(0.6372, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.14, 0.133, 0.0518)}):Play() end)
  task.delay(2.6863, function() local x = find(h, "EShoot9Glow"); TweenService:Create(x, TweenInfo.new(0.6372, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1456, 0.1383, 0.0539)}):Play() end)
  task.delay(2.6950, function() local x = find(h, "Cracks"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Sine, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.8170, function() local x = find(h, "EShoot7"); TweenService:Create(x, TweenInfo.new(0.6582, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0993, 0.0943, 0.0367)}):Play() end)
  task.delay(2.8170, function() local x = find(h, "EShoot7Glow"); TweenService:Create(x, TweenInfo.new(0.6582, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1032, 0.0981, 0.0382)}):Play() end)
  task.delay(2.9790, function() local x = find(h, "EShoot0"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.9790, function() local x = find(h, "EShoot0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.9790, function() local x = find(h, "EShoot0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.0560, function() local x = find(h, "EShoot4"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.0560, function() local x = find(h, "EShoot4Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.0560, function() local x = find(h, "EShoot4.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.0762, function() local x = find(h, "EShoot5"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.0762, function() local x = find(h, "EShoot5Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.0762, function() local x = find(h, "EShoot5.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.0935, function() local x = find(h, "EShoot2"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.0935, function() local x = find(h, "EShoot2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.0935, function() local x = find(h, "EShoot2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.1549, function() local x = find(h, "EShoot1"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.1549, function() local x = find(h, "EShoot1Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.1549, function() local x = find(h, "EShoot1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.1593, function() local x = find(h, "EShoot10"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.1593, function() local x = find(h, "EShoot10Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.1593, function() local x = find(h, "EShoot10.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.1843, function() local x = find(h, "EShoot3"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.1843, function() local x = find(h, "EShoot3Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.1843, function() local x = find(h, "EShoot3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.1892, function() local x = find(h, "EShoot6"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.1892, function() local x = find(h, "EShoot6Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.1892, function() local x = find(h, "EShoot6.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.3206, function() local x = find(h, "EShoot8"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.3206, function() local x = find(h, "EShoot8Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.3206, function() local x = find(h, "EShoot8.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.3211, function() local x = find(h, "EShell7"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0324, 0.0125, 0.0389)}):Play() end)
  task.delay(3.3236, function() local x = find(h, "EShoot9"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.3236, function() local x = find(h, "EShoot9Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.3236, function() local x = find(h, "EShoot9.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.3353, function() local x = find(h, "EShell5"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0503, 0.0119, 0.0401)}):Play() end)
  task.delay(3.3355, function() local x = find(h, "EShell1"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0621, 0.009, 0.0323)}):Play() end)
  task.delay(3.4393, function() local x = find(h, "EShell3"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0748, 0.0076, 0.058)}):Play() end)
  task.delay(3.4393, function() local x = find(h, "EShell9"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.064, 0.0166, 0.0448)}):Play() end)
  task.delay(3.4535, function() local x = find(h, "EShell13"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0723, 0.0074, 0.0561)}):Play() end)
  task.delay(3.4752, function() local x = find(h, "EShoot7"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.4752, function() local x = find(h, "EShoot7Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.4752, function() local x = find(h, "EShoot7.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.4802, function() local x = find(h, "EShell2"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0518, 0.02, 0.0622)}):Play() end)
  task.delay(3.5072, function() local x = find(h, "EShell11"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.062, 0.009, 0.0323)}):Play() end)
  task.delay(3.5089, function() local x = find(h, "EShell8"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0516, 0.0053, 0.04)}):Play() end)
  task.delay(3.5565, function() local x = find(h, "EShell12"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0473, 0.0182, 0.0568)}):Play() end)
  task.delay(3.5763, function() local x = find(h, "EShell6"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0769, 0.0112, 0.04)}):Play() end)
  task.delay(3.5819, function() local x = find(h, "EShell10"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0816, 0.0194, 0.0651)}):Play() end)
  task.delay(3.6011, function() local x = find(h, "EShell4"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0635, 0.0164, 0.0445)}):Play() end)
  task.delay(3.7431, function() local x = find(h, "EShell0"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0532, 0.0126, 0.0424)}):Play() end)
  task.delay(4.3050, function() local x = find(h, "EShell0"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.3050, function() local x = find(h, "EShell1"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.3050, function() local x = find(h, "EShell2"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.3050, function() local x = find(h, "EShell3"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.3050, function() local x = find(h, "EShell4"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.3050, function() local x = find(h, "EShell5"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.3050, function() local x = find(h, "EShell6"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.3050, function() local x = find(h, "EShell7"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.3050, function() local x = find(h, "EShell8"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.3050, function() local x = find(h, "EShell9"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.3050, function() local x = find(h, "EShell10"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.3050, function() local x = find(h, "EShell11"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.3050, function() local x = find(h, "EShell12"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.3050, function() local x = find(h, "EShell13"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.32 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M