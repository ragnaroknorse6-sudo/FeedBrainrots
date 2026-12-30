-- GravityUp: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "GravityUp", DURATION = 4.09}
M.NEEDS = {textures = {"sim:beam_paint__vt", "sim:flame_tongue", "sim:glow_falloff", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:ring_cel_4x4", "sim:ring_paint_4x4", "sim:sigil_band", "sim:sigil_band__em", "sim:sigil_core", "sim:sigil_core__em", "sim:sigil_inner", "sim:sigil_inner__em", "sim:sigil_outer", "sim:sigil_outer__em", "sim:smoke_wisp_4x4", "sim:spark_needle"}, meshes = {"sim:dome", "sim:plane", "sim:rock_0", "sim:rock_1", "sim:rock_2", "sim:rock_3", "sim:rock_4"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[GravityUp] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[GravityUp] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[GravityUp] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[GravityUp] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[GravityUp] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  I[1] = meshPart(assets, "sim:plane"); I[1].Name = "Floor_outer"
  I[1]:SetAttribute("SimPath", "Floor_outer")
  soft(I[1], "CFrame", CFrame.new(0, 0.15, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[1], "Color", Color3.new(1, 1, 1))
  soft(I[1], "Material", Enum.Material.SmoothPlastic)
  soft(I[1], "Transparency", 0.02)
  pcall(function() I[1].DoubleSided = true end)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("SurfaceAppearance"); I[2].Name = "Look"
  I[2]:SetAttribute("SimPath", "Floor_outer.Look")
  soft(I[2], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[2], "Color", Color3.new(0.56, 0.3, 1))
  I[2].ColorMap = tex(assets, "sim:sigil_outer")
  emissiveMask(I[2], tex(assets, "sim:sigil_outer__em"))
  soft(I[2], "EmissiveStrength", 2.2)
  soft(I[2], "EmissiveTint", Color3.new(0.56, 0.3, 1))
  I[2].Parent = I[1]
  I[3] = meshPart(assets, "sim:plane"); I[3].Name = "Floor_band"
  I[3]:SetAttribute("SimPath", "Floor_band")
  soft(I[3], "CFrame", CFrame.new(0, 0.185, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[3], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[3], "Color", Color3.new(1, 1, 1))
  soft(I[3], "Material", Enum.Material.SmoothPlastic)
  soft(I[3], "Transparency", 1)
  pcall(function() I[3].DoubleSided = true end)
  I[3].Anchored = true; I[3].CanCollide = false; I[3].CanQuery = false; I[3].CanTouch = false; I[3].CastShadow = false
  I[3].Parent = folder
  I[4] = Instance.new("SurfaceAppearance"); I[4].Name = "Look"
  I[4]:SetAttribute("SimPath", "Floor_band.Look")
  soft(I[4], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[4], "Color", Color3.new(0.56, 0.3, 1))
  I[4].ColorMap = tex(assets, "sim:sigil_band")
  emissiveMask(I[4], tex(assets, "sim:sigil_band__em"))
  soft(I[4], "EmissiveStrength", 2.2)
  soft(I[4], "EmissiveTint", Color3.new(0.56, 0.3, 1))
  I[4].Parent = I[3]
  I[5] = meshPart(assets, "sim:plane"); I[5].Name = "Floor_inner"
  I[5]:SetAttribute("SimPath", "Floor_inner")
  soft(I[5], "CFrame", CFrame.new(0, 0.22, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[5], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[5], "Color", Color3.new(1, 1, 1))
  soft(I[5], "Material", Enum.Material.SmoothPlastic)
  soft(I[5], "Transparency", 1)
  pcall(function() I[5].DoubleSided = true end)
  I[5].Anchored = true; I[5].CanCollide = false; I[5].CanQuery = false; I[5].CanTouch = false; I[5].CastShadow = false
  I[5].Parent = folder
  I[6] = Instance.new("SurfaceAppearance"); I[6].Name = "Look"
  I[6]:SetAttribute("SimPath", "Floor_inner.Look")
  soft(I[6], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[6], "Color", Color3.new(0.56, 0.3, 1))
  I[6].ColorMap = tex(assets, "sim:sigil_inner")
  emissiveMask(I[6], tex(assets, "sim:sigil_inner__em"))
  soft(I[6], "EmissiveStrength", 2.2)
  soft(I[6], "EmissiveTint", Color3.new(0.56, 0.3, 1))
  I[6].Parent = I[5]
  I[7] = meshPart(assets, "sim:plane"); I[7].Name = "Floor_core"
  I[7]:SetAttribute("SimPath", "Floor_core")
  soft(I[7], "CFrame", CFrame.new(0, 0.255, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[7], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[7], "Color", Color3.new(1, 1, 1))
  soft(I[7], "Material", Enum.Material.SmoothPlastic)
  soft(I[7], "Transparency", 1)
  pcall(function() I[7].DoubleSided = true end)
  I[7].Anchored = true; I[7].CanCollide = false; I[7].CanQuery = false; I[7].CanTouch = false; I[7].CastShadow = false
  I[7].Parent = folder
  I[8] = Instance.new("SurfaceAppearance"); I[8].Name = "Look"
  I[8]:SetAttribute("SimPath", "Floor_core.Look")
  soft(I[8], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[8], "Color", Color3.new(0.56, 0.3, 1))
  I[8].ColorMap = tex(assets, "sim:sigil_core")
  emissiveMask(I[8], tex(assets, "sim:sigil_core__em"))
  soft(I[8], "EmissiveStrength", 2.2)
  soft(I[8], "EmissiveTint", Color3.new(0.56, 0.3, 1))
  I[8].Parent = I[7]
  I[9] = Instance.new("Part"); I[9].Name = "Core"
  I[9]:SetAttribute("SimPath", "Core")
  soft(I[9], "CFrame", CFrame.new(0, 3.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[9], "Size", Vector3.new(0.1, 0.1, 0.1))
  soft(I[9], "Color", Color3.new(0.01, 0, 0.03))
  soft(I[9], "Material", Enum.Material.SmoothPlastic)
  soft(I[9], "Transparency", 1)
  soft(I[9], "Shape", Enum.PartType.Ball)
  I[9].Anchored = true; I[9].CanCollide = false; I[9].CanQuery = false; I[9].CanTouch = false; I[9].CastShadow = false
  I[9].Parent = folder
  I[10] = Instance.new("Attachment"); I[10].Name = "A"
  I[10]:SetAttribute("SimPath", "Core.A")
  soft(I[10], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[10].Parent = I[9]
  I[11] = Instance.new("ParticleEmitter"); I[11].Name = "Rim"
  I[11]:SetAttribute("SimPath", "Core.A.Rim")
  soft(I[11], "Brightness", 3)
  soft(I[11], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[11], "Enabled", true)
  soft(I[11], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[11], "LightEmission", 1)
  soft(I[11], "LightInfluence", 0)
  soft(I[11], "LockedToPart", true)
  soft(I[11], "Rate", 0)
  soft(I[11], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.21, 0), NumberSequenceKeypoint.new(1, 1.87, 0)}))
  soft(I[11], "Speed", NumberRange.new(0, 0))
  I[11].Texture = tex(assets, "sim:glow_soft")
  soft(I[11], "ZOffset", -1)
  I[11].Rate = 0
  I[11].Parent = I[10]
  I[12] = Instance.new("ParticleEmitter"); I[12].Name = "Edge"
  I[12]:SetAttribute("SimPath", "Core.A.Edge")
  soft(I[12], "Brightness", 5)
  soft(I[12], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[12], "Enabled", true)
  soft(I[12], "Lifetime", NumberRange.new(0.3, 0.3))
  soft(I[12], "LightEmission", 1)
  soft(I[12], "LightInfluence", 0)
  soft(I[12], "LockedToPart", true)
  soft(I[12], "Rate", 0)
  soft(I[12], "RotSpeed", NumberRange.new(200, 280))
  soft(I[12], "Rotation", NumberRange.new(0, 360))
  soft(I[12], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.275, 0), NumberSequenceKeypoint.new(1, 1.105, 0)}))
  soft(I[12], "Speed", NumberRange.new(0, 0))
  I[12].Texture = tex(assets, "sim:sigil_outer")
  soft(I[12], "ZOffset", 1)
  I[12].Rate = 0
  I[12].Parent = I[10]
  I[13] = meshPart(assets, "sim:plane"); I[13].Name = "Sink0"
  I[13]:SetAttribute("SimPath", "Sink0")
  soft(I[13], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[13], "Size", Vector3.new(11, 0.05, 11))
  soft(I[13], "Color", Color3.new(1, 1, 1))
  soft(I[13], "Material", Enum.Material.SmoothPlastic)
  soft(I[13], "Transparency", 1)
  pcall(function() I[13].DoubleSided = true end)
  I[13].Anchored = true; I[13].CanCollide = false; I[13].CanQuery = false; I[13].CanTouch = false; I[13].CastShadow = false
  I[13].Parent = folder
  I[14] = Instance.new("SurfaceAppearance"); I[14].Name = "Look"
  I[14]:SetAttribute("SimPath", "Sink0.Look")
  soft(I[14], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[14], "Color", Color3.new(0.56, 0.3, 1))
  I[14].ColorMap = tex(assets, "sim:sigil_outer")
  emissiveMask(I[14], tex(assets, "sim:sigil_outer__em"))
  soft(I[14], "EmissiveStrength", 4)
  soft(I[14], "EmissiveTint", Color3.new(0.56, 0.3, 1))
  I[14].Parent = I[13]
  I[15] = meshPart(assets, "sim:plane"); I[15].Name = "Sink1"
  I[15]:SetAttribute("SimPath", "Sink1")
  soft(I[15], "CFrame", CFrame.new(0, 0.4, 0, 0.766, 0, 0.6428, 0, 1, 0, -0.6428, 0, 0.766))
  soft(I[15], "Size", Vector3.new(11, 0.05, 11))
  soft(I[15], "Color", Color3.new(1, 1, 1))
  soft(I[15], "Material", Enum.Material.SmoothPlastic)
  soft(I[15], "Transparency", 1)
  pcall(function() I[15].DoubleSided = true end)
  I[15].Anchored = true; I[15].CanCollide = false; I[15].CanQuery = false; I[15].CanTouch = false; I[15].CastShadow = false
  I[15].Parent = folder
  I[16] = Instance.new("SurfaceAppearance"); I[16].Name = "Look"
  I[16]:SetAttribute("SimPath", "Sink1.Look")
  soft(I[16], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[16], "Color", Color3.new(0.28, 0.52, 1))
  I[16].ColorMap = tex(assets, "sim:sigil_outer")
  emissiveMask(I[16], tex(assets, "sim:sigil_outer__em"))
  soft(I[16], "EmissiveStrength", 4)
  soft(I[16], "EmissiveTint", Color3.new(0.28, 0.52, 1))
  I[16].Parent = I[15]
  I[17] = meshPart(assets, "sim:plane"); I[17].Name = "Sink2"
  I[17]:SetAttribute("SimPath", "Sink2")
  soft(I[17], "CFrame", CFrame.new(0, 0.4, 0, 0.1736, 0, 0.9848, 0, 1, 0, -0.9848, 0, 0.1736))
  soft(I[17], "Size", Vector3.new(11, 0.05, 11))
  soft(I[17], "Color", Color3.new(1, 1, 1))
  soft(I[17], "Material", Enum.Material.SmoothPlastic)
  soft(I[17], "Transparency", 1)
  pcall(function() I[17].DoubleSided = true end)
  I[17].Anchored = true; I[17].CanCollide = false; I[17].CanQuery = false; I[17].CanTouch = false; I[17].CastShadow = false
  I[17].Parent = folder
  I[18] = Instance.new("SurfaceAppearance"); I[18].Name = "Look"
  I[18]:SetAttribute("SimPath", "Sink2.Look")
  soft(I[18], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[18], "Color", Color3.new(0.56, 0.3, 1))
  I[18].ColorMap = tex(assets, "sim:sigil_outer")
  emissiveMask(I[18], tex(assets, "sim:sigil_outer__em"))
  soft(I[18], "EmissiveStrength", 4)
  soft(I[18], "EmissiveTint", Color3.new(0.56, 0.3, 1))
  I[18].Parent = I[17]
  I[19] = meshPart(assets, "sim:plane"); I[19].Name = "Sink3"
  I[19]:SetAttribute("SimPath", "Sink3")
  soft(I[19], "CFrame", CFrame.new(0, 0.4, 0, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5))
  soft(I[19], "Size", Vector3.new(11, 0.05, 11))
  soft(I[19], "Color", Color3.new(1, 1, 1))
  soft(I[19], "Material", Enum.Material.SmoothPlastic)
  soft(I[19], "Transparency", 1)
  pcall(function() I[19].DoubleSided = true end)
  I[19].Anchored = true; I[19].CanCollide = false; I[19].CanQuery = false; I[19].CanTouch = false; I[19].CastShadow = false
  I[19].Parent = folder
  I[20] = Instance.new("SurfaceAppearance"); I[20].Name = "Look"
  I[20]:SetAttribute("SimPath", "Sink3.Look")
  soft(I[20], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[20], "Color", Color3.new(0.28, 0.52, 1))
  I[20].ColorMap = tex(assets, "sim:sigil_outer")
  emissiveMask(I[20], tex(assets, "sim:sigil_outer__em"))
  soft(I[20], "EmissiveStrength", 4)
  soft(I[20], "EmissiveTint", Color3.new(0.28, 0.52, 1))
  I[20].Parent = I[19]
  I[21] = meshPart(assets, "sim:rock_0"); I[21].Name = "Stone0"
  I[21]:SetAttribute("SimPath", "Stone0")
  soft(I[21], "CFrame", CFrame.new(5.4995, 0.2, -0.5262, 0.0161, 0, 0.9999, 0.51, 0.8601, -0.0082, -0.86, 0.51, 0.0138))
  soft(I[21], "Size", Vector3.new(0.9137, 0.7227, 0.857))
  soft(I[21], "Color", Color3.new(0.48, 0.44, 0.72))
  soft(I[21], "Material", Enum.Material.SmoothPlastic)
  soft(I[21], "Transparency", 1)
  pcall(function() I[21].DoubleSided = true end)
  I[21].Anchored = true; I[21].CanCollide = false; I[21].CanQuery = false; I[21].CanTouch = false; I[21].CastShadow = false
  I[21].Parent = folder
  I[22] = meshPart(assets, "sim:rock_1"); I[22].Name = "Stone1"
  I[22]:SetAttribute("SimPath", "Stone1")
  soft(I[22], "CFrame", CFrame.new(3.8253, 0.2, 2.3819, 0.8458, 0, 0.5335, -0.4667, 0.4846, 0.7398, -0.2586, -0.8747, 0.4099))
  soft(I[22], "Size", Vector3.new(1.2455, 0.6036, 0.7629))
  soft(I[22], "Color", Color3.new(0.48, 0.44, 0.72))
  soft(I[22], "Material", Enum.Material.SmoothPlastic)
  soft(I[22], "Transparency", 1)
  pcall(function() I[22].DoubleSided = true end)
  I[22].Anchored = true; I[22].CanCollide = false; I[22].CanQuery = false; I[22].CanTouch = false; I[22].CastShadow = false
  I[22].Parent = folder
  I[23] = meshPart(assets, "sim:rock_2"); I[23].Name = "Stone2"
  I[23]:SetAttribute("SimPath", "Stone2")
  soft(I[23], "CFrame", CFrame.new(2.4022, 0.2, 4.8409, 0.9986, 0, -0.0527, -0.0527, -0.0525, -0.9972, -0.0028, 0.9986, -0.0524))
  soft(I[23], "Size", Vector3.new(0.8075, 1.0374, 1.1412))
  soft(I[23], "Color", Color3.new(0.48, 0.44, 0.72))
  soft(I[23], "Material", Enum.Material.SmoothPlastic)
  soft(I[23], "Transparency", 1)
  pcall(function() I[23].DoubleSided = true end)
  I[23].Anchored = true; I[23].CanCollide = false; I[23].CanQuery = false; I[23].CanTouch = false; I[23].CastShadow = false
  I[23].Parent = folder
  I[24] = meshPart(assets, "sim:rock_3"); I[24].Name = "Stone3"
  I[24]:SetAttribute("SimPath", "Stone3")
  soft(I[24], "CFrame", CFrame.new(-0.8453, 0.2, 4.1925, 0.8141, 0, -0.5808, 0.4693, -0.5892, 0.6578, -0.3422, -0.808, -0.4796))
  soft(I[24], "Size", Vector3.new(1.4222, 0.483, 1.2972))
  soft(I[24], "Color", Color3.new(0.48, 0.44, 0.72))
  soft(I[24], "Material", Enum.Material.SmoothPlastic)
  soft(I[24], "Transparency", 1)
  pcall(function() I[24].DoubleSided = true end)
  I[24].Anchored = true; I[24].CanCollide = false; I[24].CanQuery = false; I[24].CanTouch = false; I[24].CastShadow = false
  I[24].Parent = folder
  I[25] = meshPart(assets, "sim:rock_4"); I[25].Name = "Stone4"
  I[25]:SetAttribute("SimPath", "Stone4")
  soft(I[25], "CFrame", CFrame.new(-3.4977, 0.2, 2.9526, -0.1319, 0, -0.9913, 0.4719, -0.8794, -0.0628, -0.8717, -0.476, 0.116))
  soft(I[25], "Size", Vector3.new(0.9745, 0.841, 0.8023))
  soft(I[25], "Color", Color3.new(0.48, 0.44, 0.72))
  soft(I[25], "Material", Enum.Material.SmoothPlastic)
  soft(I[25], "Transparency", 1)
  pcall(function() I[25].DoubleSided = true end)
  I[25].Anchored = true; I[25].CanCollide = false; I[25].CanQuery = false; I[25].CanTouch = false; I[25].CastShadow = false
  I[25].Parent = folder
  I[26] = meshPart(assets, "sim:rock_0"); I[26].Name = "Stone5"
  I[26]:SetAttribute("SimPath", "Stone5")
  soft(I[26], "CFrame", CFrame.new(-3.8244, 0.2, 0.5922, -0.2962, 0, -0.9551, 0.8885, -0.3671, -0.2755, -0.3506, -0.9302, 0.1087))
  soft(I[26], "Size", Vector3.new(1.4879, 1.1769, 1.3956))
  soft(I[26], "Color", Color3.new(0.48, 0.44, 0.72))
  soft(I[26], "Material", Enum.Material.SmoothPlastic)
  soft(I[26], "Transparency", 1)
  pcall(function() I[26].DoubleSided = true end)
  I[26].Anchored = true; I[26].CanCollide = false; I[26].CanQuery = false; I[26].CanTouch = false; I[26].CastShadow = false
  I[26].Parent = folder
  I[27] = meshPart(assets, "sim:rock_1"); I[27].Name = "Stone6"
  I[27]:SetAttribute("SimPath", "Stone6")
  soft(I[27], "CFrame", CFrame.new(-3.8373, 0.2, -0.6985, 0.8207, 0, -0.5713, -0.2479, 0.901, -0.3561, 0.5147, 0.4338, 0.7395))
  soft(I[27], "Size", Vector3.new(1.2758, 0.6183, 0.7815))
  soft(I[27], "Color", Color3.new(0.48, 0.44, 0.72))
  soft(I[27], "Material", Enum.Material.SmoothPlastic)
  soft(I[27], "Transparency", 1)
  pcall(function() I[27].DoubleSided = true end)
  I[27].Anchored = true; I[27].CanCollide = false; I[27].CanQuery = false; I[27].CanTouch = false; I[27].CastShadow = false
  I[27].Parent = folder
  I[28] = meshPart(assets, "sim:rock_2"); I[28].Name = "Stone7"
  I[28]:SetAttribute("SimPath", "Stone7")
  soft(I[28], "CFrame", CFrame.new(-2.6081, 0.2, -2.5159, -0.7156, 0, 0.6985, 0.3233, -0.8864, 0.3313, 0.6192, 0.4629, 0.6343))
  soft(I[28], "Size", Vector3.new(0.7847, 1.008, 1.1089))
  soft(I[28], "Color", Color3.new(0.48, 0.44, 0.72))
  soft(I[28], "Material", Enum.Material.SmoothPlastic)
  soft(I[28], "Transparency", 1)
  pcall(function() I[28].DoubleSided = true end)
  I[28].Anchored = true; I[28].CanCollide = false; I[28].CanQuery = false; I[28].CanTouch = false; I[28].CastShadow = false
  I[28].Parent = folder
  I[29] = meshPart(assets, "sim:rock_3"); I[29].Name = "Stone8"
  I[29]:SetAttribute("SimPath", "Stone8")
  soft(I[29], "CFrame", CFrame.new(-0.7002, 0.2, -3.8695, 0.1033, 0, -0.9946, -0.9494, 0.2982, -0.0986, 0.2966, 0.9545, 0.0308))
  soft(I[29], "Size", Vector3.new(1.3969, 0.4744, 1.2741))
  soft(I[29], "Color", Color3.new(0.48, 0.44, 0.72))
  soft(I[29], "Material", Enum.Material.SmoothPlastic)
  soft(I[29], "Transparency", 1)
  pcall(function() I[29].DoubleSided = true end)
  I[29].Anchored = true; I[29].CanCollide = false; I[29].CanQuery = false; I[29].CanTouch = false; I[29].CastShadow = false
  I[29].Parent = folder
  I[30] = meshPart(assets, "sim:rock_4"); I[30].Name = "Stone9"
  I[30]:SetAttribute("SimPath", "Stone9")
  soft(I[30], "CFrame", CFrame.new(1.4366, 0.2, -3.6691, -0.9431, 0, 0.3325, 0.178, -0.8447, 0.5048, 0.2809, 0.5353, 0.7966))
  soft(I[30], "Size", Vector3.new(1.192, 1.0287, 0.9814))
  soft(I[30], "Color", Color3.new(0.48, 0.44, 0.72))
  soft(I[30], "Material", Enum.Material.SmoothPlastic)
  soft(I[30], "Transparency", 1)
  pcall(function() I[30].DoubleSided = true end)
  I[30].Anchored = true; I[30].CanCollide = false; I[30].CanQuery = false; I[30].CanTouch = false; I[30].CastShadow = false
  I[30].Parent = folder
  I[31] = meshPart(assets, "sim:rock_0"); I[31].Name = "Stone10"
  I[31]:SetAttribute("SimPath", "Stone10")
  soft(I[31], "CFrame", CFrame.new(2.8532, 0.2, -2.465, 0.3546, 0, -0.935, -0.7198, -0.6382, -0.273, -0.5967, 0.7699, -0.2263))
  soft(I[31], "Size", Vector3.new(0.8959, 0.7086, 0.8403))
  soft(I[31], "Color", Color3.new(0.48, 0.44, 0.72))
  soft(I[31], "Material", Enum.Material.SmoothPlastic)
  soft(I[31], "Transparency", 1)
  pcall(function() I[31].DoubleSided = true end)
  I[31].Anchored = true; I[31].CanCollide = false; I[31].CanQuery = false; I[31].CanTouch = false; I[31].CastShadow = false
  I[31].Parent = folder
  I[32] = Instance.new("Part"); I[32].Name = "Rib0"
  I[32]:SetAttribute("SimPath", "Rib0")
  soft(I[32], "CFrame", CFrame.new(5.4, 1.552, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[32], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[32], "Transparency", 1)
  I[32].Anchored = true; I[32].CanCollide = false; I[32].CanQuery = false; I[32].CanTouch = false; I[32].CastShadow = false
  I[32].Parent = folder
  I[33] = Instance.new("Attachment"); I[33].Name = "T0"
  I[33]:SetAttribute("SimPath", "Rib0.T0")
  soft(I[33], "CFrame", CFrame.new(0, 0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[33].Parent = I[32]
  I[34] = Instance.new("Attachment"); I[34].Name = "T1"
  I[34]:SetAttribute("SimPath", "Rib0.T1")
  soft(I[34], "CFrame", CFrame.new(0, -0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[34].Parent = I[32]
  I[35] = Instance.new("Trail"); I[35].Name = "Trail"
  I[35]:SetAttribute("SimPath", "Rib0.Trail")
  soft(I[35], "Brightness", 5)
  soft(I[35], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[35], "Enabled", true)
  soft(I[35], "FaceCamera", true)
  soft(I[35], "Lifetime", 0.425)
  soft(I[35], "LightEmission", 0.4)
  soft(I[35], "LightInfluence", 0)
  soft(I[35], "MinLength", 0.05)
  I[35].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[35], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[35], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[35].Parent = I[32]
  I[36] = Instance.new("Part"); I[36].Name = "Rib1"
  I[36]:SetAttribute("SimPath", "Rib1")
  soft(I[36], "CFrame", CFrame.new(-2.7, 0.424, 4.677, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[36], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[36], "Transparency", 1)
  I[36].Anchored = true; I[36].CanCollide = false; I[36].CanQuery = false; I[36].CanTouch = false; I[36].CastShadow = false
  I[36].Parent = folder
  I[37] = Instance.new("Attachment"); I[37].Name = "T0"
  I[37]:SetAttribute("SimPath", "Rib1.T0")
  soft(I[37], "CFrame", CFrame.new(0, 0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[37].Parent = I[36]
  I[38] = Instance.new("Attachment"); I[38].Name = "T1"
  I[38]:SetAttribute("SimPath", "Rib1.T1")
  soft(I[38], "CFrame", CFrame.new(0, -0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[38].Parent = I[36]
  I[39] = Instance.new("Trail"); I[39].Name = "Trail"
  I[39]:SetAttribute("SimPath", "Rib1.Trail")
  soft(I[39], "Brightness", 5)
  soft(I[39], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[39], "Enabled", true)
  soft(I[39], "FaceCamera", true)
  soft(I[39], "Lifetime", 0.425)
  soft(I[39], "LightEmission", 0.4)
  soft(I[39], "LightInfluence", 0)
  soft(I[39], "MinLength", 0.05)
  I[39].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[39], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[39], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[39].Parent = I[36]
  I[40] = Instance.new("Part"); I[40].Name = "Rib2"
  I[40]:SetAttribute("SimPath", "Rib2")
  soft(I[40], "CFrame", CFrame.new(-2.7, 0.424, -4.677, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[40], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[40], "Transparency", 1)
  I[40].Anchored = true; I[40].CanCollide = false; I[40].CanQuery = false; I[40].CanTouch = false; I[40].CastShadow = false
  I[40].Parent = folder
  I[41] = Instance.new("Attachment"); I[41].Name = "T0"
  I[41]:SetAttribute("SimPath", "Rib2.T0")
  soft(I[41], "CFrame", CFrame.new(0, 0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[41].Parent = I[40]
  I[42] = Instance.new("Attachment"); I[42].Name = "T1"
  I[42]:SetAttribute("SimPath", "Rib2.T1")
  soft(I[42], "CFrame", CFrame.new(0, -0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[42].Parent = I[40]
  I[43] = Instance.new("Trail"); I[43].Name = "Trail"
  I[43]:SetAttribute("SimPath", "Rib2.Trail")
  soft(I[43], "Brightness", 5)
  soft(I[43], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[43], "Enabled", true)
  soft(I[43], "FaceCamera", true)
  soft(I[43], "Lifetime", 0.425)
  soft(I[43], "LightEmission", 0.4)
  soft(I[43], "LightInfluence", 0)
  soft(I[43], "MinLength", 0.05)
  I[43].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[43], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[43], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[43].Parent = I[40]
  I[44] = Instance.new("Part"); I[44].Name = "Pull"
  I[44]:SetAttribute("SimPath", "Pull")
  soft(I[44], "CFrame", CFrame.new(0, 3.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[44], "Size", Vector3.new(10, 10, 10))
  soft(I[44], "Transparency", 1)
  soft(I[44], "Shape", Enum.PartType.Ball)
  I[44].Anchored = true; I[44].CanCollide = false; I[44].CanQuery = false; I[44].CanTouch = false; I[44].CastShadow = false
  I[44].Parent = folder
  I[45] = Instance.new("ParticleEmitter"); I[45].Name = "Pull"
  I[45]:SetAttribute("SimPath", "Pull.Pull")
  soft(I[45], "Brightness", 6)
  soft(I[45], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[45], "Enabled", true)
  soft(I[45], "Lifetime", NumberRange.new(0.33, 0.51))
  soft(I[45], "LightEmission", 1)
  soft(I[45], "LightInfluence", 0)
  soft(I[45], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[45], "Rate", 0)
  soft(I[45], "Rotation", NumberRange.new(90, 90))
  soft(I[45], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[45], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[45], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[45], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.45, 0.15), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[45], "Speed", NumberRange.new(8.1157, 11.0668))
  I[45].Texture = tex(assets, "sim:spark_needle")
  I[45].Rate = 0
  I[45].Parent = I[44]
  I[46] = Instance.new("Part"); I[46].Name = "Bloom"
  I[46]:SetAttribute("SimPath", "Bloom")
  soft(I[46], "CFrame", CFrame.new(0, 3.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[46], "Size", Vector3.new(1.35, 1.35, 1.35))
  soft(I[46], "Transparency", 1)
  soft(I[46], "Shape", Enum.PartType.Ball)
  I[46].Anchored = true; I[46].CanCollide = false; I[46].CanQuery = false; I[46].CanTouch = false; I[46].CastShadow = false
  I[46].Parent = folder
  I[47] = Instance.new("Attachment"); I[47].Name = "A"
  I[47]:SetAttribute("SimPath", "Bloom.A")
  soft(I[47], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[47].Parent = I[46]
  I[48] = Instance.new("ParticleEmitter"); I[48].Name = "Flash"
  I[48]:SetAttribute("SimPath", "Bloom.A.Flash")
  soft(I[48], "Brightness", 5)
  soft(I[48], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[48], "Enabled", true)
  soft(I[48], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[48], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[48], "FlipbookStartRandom", true)
  soft(I[48], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[48], "LightEmission", 1)
  soft(I[48], "LightInfluence", 0)
  soft(I[48], "Rate", 0)
  soft(I[48], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.375, 0), NumberSequenceKeypoint.new(1, 5.0625, 0)}))
  soft(I[48], "Speed", NumberRange.new(0, 0))
  I[48].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[48], "ZOffset", 4)
  I[48].Rate = 0
  I[48].Parent = I[47]
  I[49] = Instance.new("ParticleEmitter"); I[49].Name = "Burst"
  I[49]:SetAttribute("SimPath", "Bloom.A.Burst")
  soft(I[49], "Brightness", 9)
  soft(I[49], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.6, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[49], "Enabled", true)
  soft(I[49], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[49], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[49], "FlipbookBlendFrames", false)
  soft(I[49], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[49], "LightInfluence", 0)
  soft(I[49], "Rate", 0)
  soft(I[49], "Rotation", NumberRange.new(0, 360))
  soft(I[49], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.295, 0), NumberSequenceKeypoint.new(1, 4.455, 0)}))
  soft(I[49], "Speed", NumberRange.new(0, 0))
  I[49].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[49], "ZOffset", 2)
  I[49].Rate = 0
  I[49].Parent = I[47]
  I[50] = Instance.new("ParticleEmitter"); I[50].Name = "Dark"
  I[50]:SetAttribute("SimPath", "Bloom.A.Dark")
  soft(I[50], "Brightness", 3)
  soft(I[50], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.05, 0.03, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.03, 0.14))}))
  soft(I[50], "Enabled", true)
  soft(I[50], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[50], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[50], "FlipbookBlendFrames", false)
  soft(I[50], "Lifetime", NumberRange.new(0.54, 0.54))
  soft(I[50], "LightInfluence", 0)
  soft(I[50], "Rate", 0)
  soft(I[50], "Rotation", NumberRange.new(0, 360))
  soft(I[50], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.835, 0), NumberSequenceKeypoint.new(1, 5.4, 0)}))
  soft(I[50], "Speed", NumberRange.new(0, 0))
  I[50].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[50], "ZOffset", 1)
  I[50].Rate = 0
  I[50].Parent = I[47]
  I[51] = Instance.new("ParticleEmitter"); I[51].Name = "Bits"
  I[51]:SetAttribute("SimPath", "Bloom.Bits")
  soft(I[51], "Acceleration", Vector3.new(0, -7.318, 0))
  soft(I[51], "Brightness", 5)
  soft(I[51], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[51], "Drag", 2.213)
  soft(I[51], "Enabled", true)
  soft(I[51], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[51], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[51], "FlipbookStartRandom", true)
  soft(I[51], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[51], "LightEmission", 0.6)
  soft(I[51], "LightInfluence", 0)
  soft(I[51], "Rate", 0)
  soft(I[51], "RotSpeed", NumberRange.new(-173.3333, 173.3333))
  soft(I[51], "Rotation", NumberRange.new(0, 360))
  soft(I[51], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[51], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7425, 0.2025), NumberSequenceKeypoint.new(0.6, 0.54, 0.135), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[51], "Speed", NumberRange.new(8.9641, 19.9203))
  I[51].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[51], "ZOffset", 3)
  I[51].Rate = 0
  I[51].Parent = I[46]
  I[52] = Instance.new("ParticleEmitter"); I[52].Name = "Streaks"
  I[52]:SetAttribute("SimPath", "Bloom.Streaks")
  soft(I[52], "Brightness", 5)
  soft(I[52], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[52], "Drag", 2.951)
  soft(I[52], "Enabled", true)
  soft(I[52], "Lifetime", NumberRange.new(0.24, 0.48))
  soft(I[52], "LightEmission", 1)
  soft(I[52], "LightInfluence", 0)
  soft(I[52], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[52], "Rate", 0)
  soft(I[52], "Rotation", NumberRange.new(90, 90))
  soft(I[52], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[52], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.675, 0.2025), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[52], "Speed", NumberRange.new(23.9043, 41.8326))
  soft(I[52], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4, 0), NumberSequenceKeypoint.new(1, 1.4, 0)}))
  I[52].Texture = tex(assets, "sim:spark_needle")
  I[52].Rate = 0
  I[52].Parent = I[46]
  I[53] = Instance.new("ParticleEmitter"); I[53].Name = "Puffs"
  I[53]:SetAttribute("SimPath", "Bloom.Puffs")
  soft(I[53], "Brightness", 4)
  soft(I[53], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.8, 0.78, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.42, 0.36, 0.75))}))
  soft(I[53], "Drag", 2.951)
  soft(I[53], "Enabled", true)
  soft(I[53], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[53], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[53], "FlipbookBlendFrames", false)
  soft(I[53], "Lifetime", NumberRange.new(0.525, 0.9))
  soft(I[53], "LightInfluence", 0.1)
  soft(I[53], "Rate", 0)
  soft(I[53], "Rotation", NumberRange.new(0, 360))
  soft(I[53], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[53], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[53], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.54, 0), NumberSequenceKeypoint.new(1, 1.485, 0)}))
  soft(I[53], "Speed", NumberRange.new(6.9721, 11.9522))
  I[53].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[53], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0), NumberSequenceKeypoint.new(0.6, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[53].Rate = 0
  I[53].Parent = I[46]
  I[54] = Instance.new("Part"); I[54].Name = "Ring"
  I[54]:SetAttribute("SimPath", "Ring")
  soft(I[54], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[54], "Size", Vector3.new(1, 0.1, 1))
  soft(I[54], "Transparency", 1)
  I[54].Anchored = true; I[54].CanCollide = false; I[54].CanQuery = false; I[54].CanTouch = false; I[54].CastShadow = false
  I[54].Parent = folder
  I[55] = Instance.new("Attachment"); I[55].Name = "A"
  I[55]:SetAttribute("SimPath", "Ring.A")
  soft(I[55], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[55].Parent = I[54]
  I[56] = Instance.new("ParticleEmitter"); I[56].Name = "Ring"
  I[56]:SetAttribute("SimPath", "Ring.A.Ring")
  soft(I[56], "Brightness", 7)
  soft(I[56], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[56], "Enabled", true)
  soft(I[56], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[56], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[56], "FlipbookBlendFrames", false)
  soft(I[56], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[56], "LightEmission", 0.5)
  soft(I[56], "LightInfluence", 0)
  soft(I[56], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[56], "Rate", 0)
  soft(I[56], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(1, 10, 0)}))
  soft(I[56], "Speed", NumberRange.new(0.0074, 0.0074))
  I[56].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[56], "ZOffset", 0.3)
  I[56].Rate = 0
  I[56].Parent = I[55]
  I[57] = Instance.new("ParticleEmitter"); I[57].Name = "Ring2"
  I[57]:SetAttribute("SimPath", "Ring.A.Ring2")
  soft(I[57], "Brightness", 7)
  soft(I[57], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[57], "Enabled", true)
  soft(I[57], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[57], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[57], "FlipbookBlendFrames", false)
  soft(I[57], "Lifetime", NumberRange.new(0.8775, 0.8775))
  soft(I[57], "LightEmission", 0.2)
  soft(I[57], "LightInfluence", 0)
  soft(I[57], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[57], "Rate", 0)
  soft(I[57], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 7, 0)}))
  soft(I[57], "Speed", NumberRange.new(0.0074, 0.0074))
  I[57].Texture = tex(assets, "sim:ring_cel_4x4")
  soft(I[57], "ZOffset", 0.2)
  I[57].Rate = 0
  I[57].Parent = I[55]
  I[58] = meshPart(assets, "sim:dome"); I[58].Name = "Dome"
  I[58]:SetAttribute("SimPath", "Dome")
  soft(I[58], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[58], "Size", Vector3.new(2, 1, 2))
  soft(I[58], "Color", Color3.new(1, 1, 1))
  soft(I[58], "Material", Enum.Material.SmoothPlastic)
  soft(I[58], "Transparency", 1)
  pcall(function() I[58].DoubleSided = true end)
  I[58].Anchored = true; I[58].CanCollide = false; I[58].CanQuery = false; I[58].CanTouch = false; I[58].CastShadow = false
  I[58].Parent = folder
  I[59] = Instance.new("SurfaceAppearance"); I[59].Name = "Look"
  I[59]:SetAttribute("SimPath", "Dome.Look")
  soft(I[59], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[59], "Color", Color3.new(0.28, 0.52, 1))
  I[59].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[59], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[59], "EmissiveStrength", 3)
  soft(I[59], "EmissiveTint", Color3.new(0.7, 0.8, 1))
  I[59].Parent = I[58]
  I[60] = meshPart(assets, "sim:dome"); I[60].Name = "DomeShell"
  I[60]:SetAttribute("SimPath", "DomeShell")
  soft(I[60], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[60], "Size", Vector3.new(2, 1, 2))
  soft(I[60], "Color", Color3.new(0.12, 0.2, 0.7))
  soft(I[60], "Material", Enum.Material.Neon)
  soft(I[60], "Transparency", 1)
  pcall(function() I[60].DoubleSided = true end)
  I[60].Anchored = true; I[60].CanCollide = false; I[60].CanQuery = false; I[60].CanTouch = false; I[60].CastShadow = false
  I[60].Parent = folder
  I[61] = Instance.new("Part"); I[61].Name = "Aura"
  I[61]:SetAttribute("SimPath", "Aura")
  soft(I[61], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[61], "Size", Vector3.new(6.5, 0.3, 6.5))
  soft(I[61], "Transparency", 1)
  I[61].Anchored = true; I[61].CanCollide = false; I[61].CanQuery = false; I[61].CanTouch = false; I[61].CastShadow = false
  I[61].Parent = folder
  I[62] = Instance.new("ParticleEmitter"); I[62].Name = "Fire"
  I[62]:SetAttribute("SimPath", "Aura.Fire")
  soft(I[62], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[62], "Brightness", 3)
  soft(I[62], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.1, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[62], "Enabled", true)
  soft(I[62], "Lifetime", NumberRange.new(0.45, 0.825))
  soft(I[62], "LightEmission", 0.4)
  soft(I[62], "LightInfluence", 0)
  soft(I[62], "Orientation", Enum.ParticleOrientation.FacingCameraWorldUp)
  soft(I[62], "Rate", 0)
  soft(I[62], "Rotation", NumberRange.new(-14, 14))
  soft(I[62], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[62], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[62], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7, 0), NumberSequenceKeypoint.new(0.3, 2, 0.5), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[62], "Speed", NumberRange.new(0.1476, 0.7378))
  soft(I[62], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.7, 0)}))
  I[62].Texture = tex(assets, "sim:flame_tongue")
  soft(I[62], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.6, 0.25, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[62], "ZOffset", 1)
  I[62].Rate = 0
  I[62].Parent = I[61]
  I[63] = Instance.new("Part"); I[63].Name = "Rise"
  I[63]:SetAttribute("SimPath", "Rise")
  soft(I[63], "CFrame", CFrame.new(0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[63], "Size", Vector3.new(6, 0.4, 6))
  soft(I[63], "Transparency", 1)
  I[63].Anchored = true; I[63].CanCollide = false; I[63].CanQuery = false; I[63].CanTouch = false; I[63].CastShadow = false
  I[63].Parent = folder
  I[64] = Instance.new("ParticleEmitter"); I[64].Name = "Up"
  I[64]:SetAttribute("SimPath", "Rise.Up")
  soft(I[64], "Brightness", 5)
  soft(I[64], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[64], "Enabled", true)
  soft(I[64], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[64], "LightEmission", 1)
  soft(I[64], "LightInfluence", 0)
  soft(I[64], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[64], "Rate", 0)
  soft(I[64], "Rotation", NumberRange.new(90, 90))
  soft(I[64], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[64], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[64], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.3, 0.6, 0.2), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[64], "Speed", NumberRange.new(8.8535, 17.7069))
  soft(I[64], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.6, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[64].Texture = tex(assets, "sim:spark_needle")
  I[64].Rate = 0
  I[64].Parent = I[63]
  I[65] = Instance.new("Part"); I[65].Name = "Twinkle"
  I[65]:SetAttribute("SimPath", "Twinkle")
  soft(I[65], "CFrame", CFrame.new(0, 3.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[65], "Size", Vector3.new(6, 5, 6))
  soft(I[65], "Transparency", 1)
  soft(I[65], "Shape", Enum.PartType.Ball)
  I[65].Anchored = true; I[65].CanCollide = false; I[65].CanQuery = false; I[65].CanTouch = false; I[65].CastShadow = false
  I[65].Parent = folder
  I[66] = Instance.new("ParticleEmitter"); I[66].Name = "Up"
  I[66]:SetAttribute("SimPath", "Twinkle.Up")
  soft(I[66], "Acceleration", Vector3.new(0, 1.045, 0))
  soft(I[66], "Brightness", 5)
  soft(I[66], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[66], "Enabled", false)
  soft(I[66], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[66], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[66], "FlipbookStartRandom", true)
  soft(I[66], "Lifetime", NumberRange.new(1.05, 1.95))
  soft(I[66], "LightEmission", 0.7)
  soft(I[66], "LightInfluence", 0)
  soft(I[66], "Rate", 0)
  soft(I[66], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[66], "Rotation", NumberRange.new(-20, 20))
  soft(I[66], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[66], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.25, 0.45, 0.1575), NumberSequenceKeypoint.new(0.5, 0.225, 0.09), NumberSequenceKeypoint.new(0.7, 0.405, 0.135), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[66], "Speed", NumberRange.new(0.2951, 1.1805))
  I[66].Texture = tex(assets, "sim:impact_star4_2x2")
  I[66].Rate = 0
  I[66].Parent = I[65]
  I[67] = Instance.new("Part"); I[67].Name = "Lamp"
  I[67]:SetAttribute("SimPath", "Lamp")
  soft(I[67], "CFrame", CFrame.new(0, 3.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[67], "Size", Vector3.new(1, 1, 1))
  soft(I[67], "Transparency", 1)
  I[67].Anchored = true; I[67].CanCollide = false; I[67].CanQuery = false; I[67].CanTouch = false; I[67].CastShadow = false
  I[67].Parent = folder
  I[68] = Instance.new("PointLight"); I[68].Name = "L"
  I[68]:SetAttribute("SimPath", "Lamp.L")
  soft(I[68], "Brightness", 0)
  soft(I[68], "Color", Color3.new(0.62, 0.66, 1))
  soft(I[68], "Enabled", true)
  soft(I[68], "Range", 22)
  I[68].Parent = I[67]
  I[69] = Instance.new("Part"); I[69].Name = "Late0"
  I[69]:SetAttribute("SimPath", "Late0")
  soft(I[69], "CFrame", CFrame.new(0, 1.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[69], "Size", Vector3.new(9, 2.4, 9))
  soft(I[69], "Transparency", 1)
  I[69].Anchored = true; I[69].CanCollide = false; I[69].CanQuery = false; I[69].CanTouch = false; I[69].CastShadow = false
  I[69].Parent = folder
  I[70] = Instance.new("ParticleEmitter"); I[70].Name = "Mote"
  I[70]:SetAttribute("SimPath", "Late0.Mote")
  soft(I[70], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[70], "Brightness", 6)
  soft(I[70], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.5, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[70], "Drag", 0.6)
  soft(I[70], "Enabled", true)
  soft(I[70], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[70], "LightEmission", 1)
  soft(I[70], "LightInfluence", 0)
  soft(I[70], "Rate", 0)
  soft(I[70], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[70], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.21, 0.08), NumberSequenceKeypoint.new(0.7, 0.15, 0.06), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[70], "Speed", NumberRange.new(0.4, 1.6))
  I[70].Texture = tex(assets, "sim:glow_soft")
  I[70].Rate = 0
  I[70].Parent = I[69]
  I[71] = Instance.new("ParticleEmitter"); I[71].Name = "Wink"
  I[71]:SetAttribute("SimPath", "Late0.Wink")
  soft(I[71], "Brightness", 4)
  soft(I[71], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[71], "Enabled", true)
  soft(I[71], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[71], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[71], "FlipbookStartRandom", true)
  soft(I[71], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[71], "LightEmission", 0.9)
  soft(I[71], "LightInfluence", 0)
  soft(I[71], "Rate", 0)
  soft(I[71], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[71], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[71], "Speed", NumberRange.new(0.1, 0.1))
  I[71].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[71], "ZOffset", 2)
  I[71].Rate = 0
  I[71].Parent = I[69]
  I[72] = Instance.new("Part"); I[72].Name = "Late0Floor"
  I[72]:SetAttribute("SimPath", "Late0Floor")
  soft(I[72], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[72], "Size", Vector3.new(1, 1, 1))
  soft(I[72], "Transparency", 1)
  I[72].Anchored = true; I[72].CanCollide = false; I[72].CanQuery = false; I[72].CanTouch = false; I[72].CastShadow = false
  I[72].Parent = folder
  I[73] = Instance.new("Attachment"); I[73].Name = "A"
  I[73]:SetAttribute("SimPath", "Late0Floor.A")
  soft(I[73], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[73].Parent = I[72]
  I[74] = Instance.new("ParticleEmitter"); I[74].Name = "Ring"
  I[74]:SetAttribute("SimPath", "Late0Floor.A.Ring")
  soft(I[74], "Brightness", 4)
  soft(I[74], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[74], "Enabled", true)
  soft(I[74], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[74], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[74], "FlipbookBlendFrames", false)
  soft(I[74], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[74], "LightEmission", 0.4)
  soft(I[74], "LightInfluence", 0)
  soft(I[74], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[74], "Rate", 0)
  soft(I[74], "Rotation", NumberRange.new(0, 360))
  soft(I[74], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(0.4, 8.5, 0), NumberSequenceKeypoint.new(1, 12, 0)}))
  soft(I[74], "Speed", NumberRange.new(0.01, 0.01))
  I[74].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[74], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[74].Rate = 0
  I[74].Parent = I[73]
  I[75] = Instance.new("ParticleEmitter"); I[75].Name = "Pool"
  I[75]:SetAttribute("SimPath", "Late0Floor.A.Pool")
  soft(I[75], "Brightness", 2)
  soft(I[75], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[75], "Enabled", true)
  soft(I[75], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[75], "LightEmission", 0.8)
  soft(I[75], "LightInfluence", 0)
  soft(I[75], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[75], "Rate", 0)
  soft(I[75], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6, 0), NumberSequenceKeypoint.new(1, 8.5, 0)}))
  soft(I[75], "Speed", NumberRange.new(0.01, 0.01))
  I[75].Texture = tex(assets, "sim:glow_falloff")
  soft(I[75], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[75].Rate = 0
  I[75].Parent = I[73]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rib0.T0" then I[35].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rib0.T1" then I[35].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rib1.T0" then I[39].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rib1.T1" then I[39].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rib2.T0" then I[43].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rib2.T1" then I[43].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(6.5, 7.5, 13), Vector3.new(0, 3, 0)); cam.FieldOfView = 50 end
  task.delay(0.0000, function() local x = find(h, "Floor_outer"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.0000, function() local x = find(h, "Floor_outer"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.432, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(12, 0.05, 12)}):Play() end)
  task.delay(0.0000, function() local x = find(h, "Floor_outer"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.9025); local ang = math.rad(63.863 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.9025 then c:Disconnect() end end) end)
  task.delay(0.0170, function() local x = find(h, "Stone2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0170, function() local x = find(h, "Stone2"); x.Size = Vector3.new(0.0808, 0.1037, 0.1141); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.8075, 1.0374, 1.1412)}):Play() end)
  task.delay(0.0170, function() local x = find(h, "Stone2"); local P = {Vector3.new(2.4022047770134387, 0.2, 4.840869564812683), Vector3.new(1.0947506504935847, 1.09647711273696, 5.120405299167695), Vector3.new(-0.2127034760262695, 2.7411927818423996, 5.399941033522706)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.928, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, -0.7168, 0, 0.6972, -0.4778, -0.7282, -0.4913, 0.5078, -0.6853, 0.522) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0632, function() local x = find(h, "Stone1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0632, function() local x = find(h, "Stone1"); x.Size = Vector3.new(0.1245, 0.0604, 0.0763); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(1.2455, 0.6036, 0.7629)}):Play() end)
  task.delay(0.0632, function() local x = find(h, "Stone1"); local P = {Vector3.new(3.825277776965714, 0.2, 2.3819472995929525), Vector3.new(3.020154240691708, 1.1906770106912186, 3.153119285795033), Vector3.new(2.215030704417703, 2.9766925267280464, 3.9242912719971144)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.8818, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, -0.1052, 0, 0.9945, 0.1246, 0.9921, 0.0132, -0.9866, 0.1253, -0.1043) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0675, function() local x = find(h, "Floor_band"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.0675, function() local x = find(h, "Floor_band"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.432, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(11.16, 0.05, 11.16)}):Play() end)
  task.delay(0.0675, function() local x = find(h, "Floor_band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.835); local ang = math.rad(-89.264 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.835 then c:Disconnect() end end) end)
  task.delay(0.0810, function() local x = find(h, "Stone8"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0810, function() local x = find(h, "Stone8"); x.Size = Vector3.new(0.1397, 0.0474, 0.1274); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(1.3969, 0.4744, 1.2741)}):Play() end)
  task.delay(0.0810, function() local x = find(h, "Stone8"); local P = {Vector3.new(-0.7001803128154961, 0.2, -3.869525643231234), Vector3.new(0.2702515350637938, 2.1298146345523, -3.8005190970551106), Vector3.new(1.2406833829430837, 5.32453658638075, -3.7315125508789873)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.864, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.0897, 0, -0.996, -0.0826, 0.9966, -0.0074, 0.9925, 0.083, 0.0894) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1129, function() local x = find(h, "Stone9"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.1129, function() local x = find(h, "Stone9"); x.Size = Vector3.new(0.1192, 0.1029, 0.0981); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(1.192, 1.0287, 0.9814)}):Play() end)
  task.delay(0.1129, function() local x = find(h, "Stone9"); local P = {Vector3.new(1.4365619700137515, 0.2, -3.669109487772031), Vector3.new(2.228164248172799, 1.2380631077799655, -3.1001657478475626), Vector3.new(3.0197665263318463, 3.0951577694499135, -2.5312220079230943)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.8322, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, -0.241, 0, 0.9705, -0.5123, -0.8493, -0.1272, 0.8243, -0.5279, 0.2047) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1350, function() local x = find(h, "Floor_inner"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.1350, function() local x = find(h, "Floor_inner"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.432, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(10.32, 0.05, 10.32)}):Play() end)
  task.delay(0.1350, function() local x = find(h, "Floor_inner"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.7675); local ang = math.rad(63.649 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.7675 then c:Disconnect() end end) end)
  task.delay(0.1350, function() local x = find(h, "Core"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.1350, function() local x = find(h, "Core"); x.Size = Vector3.new(0.1, 0.1, 0.1); TweenService:Create(x, TweenInfo.new(0.405, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(1.7, 1.7, 1.7)}):Play() end)
  task.delay(0.1350, function() local x = find(h, "Core.A.Rim"); if not x then return end; x.Rate = 18.07 end)
  task.delay(0.1350, function() local x = find(h, "Core.A.Rim"); if not x then return end; x.Enabled = true task.delay(1.1475, function() local x = find(h, "Core.A.Rim"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.1350, function() local x = find(h, "Core.A.Edge"); if not x then return end; x.Rate = 12.05 end)
  task.delay(0.1350, function() local x = find(h, "Core.A.Edge"); if not x then return end; x.Enabled = true task.delay(1.1475, function() local x = find(h, "Core.A.Edge"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.1350, function() local x = find(h, "Sink0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.1350, function() local x = find(h, "Sink0"); x.Size = Vector3.new(11, 0.05, 11); TweenService:Create(x, TweenInfo.new(0.567, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.6, 0.05, 0.6)}):Play() end)
  task.delay(0.1350, function() local x = find(h, "Sink0"); TweenService:Create(x, TweenInfo.new(0.567, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3.6, 0, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5) or CFrame.new(0, 3.6, 0, -0.5, 0, 0.866, 0, 1, 0, -0.866, 0, -0.5)}):Play() end)
  task.delay(0.1364, function() local x = find(h, "Stone10"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.1364, function() local x = find(h, "Stone10"); x.Size = Vector3.new(0.0896, 0.0709, 0.084); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.8959, 0.7086, 0.8403)}):Play() end)
  task.delay(0.1364, function() local x = find(h, "Stone10"); local P = {Vector3.new(2.8531818248426446, 0.2, -2.464977142141613), Vector3.new(3.269428717122697, 1.5851334386523133, -1.6301549322162758), Vector3.new(3.6856756094027485, 3.962833596630783, -0.7953327222909387)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.8087, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9922, 0, -0.1249, 0.1206, -0.2598, 0.9581, -0.0324, -0.9657, -0.2577) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1370, function() local x = find(h, "Stone6"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.1370, function() local x = find(h, "Stone6"); x.Size = Vector3.new(0.1276, 0.0618, 0.0782); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(1.2758, 0.6183, 0.7815)}):Play() end)
  task.delay(0.1370, function() local x = find(h, "Stone6"); local P = {Vector3.new(-3.8372640275518615, 0.2, -0.698497551944219), Vector3.new(-3.4349512292230093, 1.571748984370138, -1.5755845981145826), Vector3.new(-3.0326384308941576, 3.929372460925345, -2.4526716442849463)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.808, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.1877, 0, 0.9822, -0.9366, -0.3013, 0.1789, 0.2959, -0.9535, -0.0565) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1570, function() local x = find(h, "Stone3"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.1570, function() local x = find(h, "Stone3"); x.Size = Vector3.new(0.1422, 0.0483, 0.1297); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(1.4222, 0.483, 1.2972)}):Play() end)
  task.delay(0.1570, function() local x = find(h, "Stone3"); local P = {Vector3.new(-0.8452596970279436, 0.2, 4.1925188620422045), Vector3.new(-1.7985227404756357, 1.5570966419880865, 3.733280610129433), Vector3.new(-2.7517857839233275, 3.892741604970216, 3.274042358216661)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.788, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9193, 0, 0.3935, 0.3066, 0.627, -0.7161, -0.2468, 0.779, 0.5764) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1620, function() local x = find(h, "Rib0"); local P = {Vector3.new(5.4, 1.552, 0), Vector3.new(4.999, 1.583, 1.624), Vector3.new(4.136, 1.551, 3.005), Vector3.new(2.921, 1.469, 4.02), Vector3.new(1.491, 1.358, 4.589), Vector3.new(0, 1.238, 4.681), Vector3.new(-1.402, 1.13, 4.315), Vector3.new(-2.583, 1.053, 3.555), Vector3.new(-3.438, 1.021, 2.498), Vector3.new(-3.905, 1.044, 1.269), Vector3.new(-3.963, 1.124, 0), Vector3.new(-3.632, 1.257, -1.18), Vector3.new(-2.973, 1.436, -2.16), Vector3.new(-2.076, 1.649, -2.857), Vector3.new(-1.047, 1.879, -3.222), Vector3.new(0, 2.112, -3.244), Vector3.new(0.958, 2.333, -2.948), Vector3.new(1.738, 2.529, -2.392), Vector3.new(2.275, 2.692, -1.653), Vector3.new(2.538, 2.816, -0.825), Vector3.new(2.525, 2.901, 0), Vector3.new(2.265, 2.953, 0.736), Vector3.new(1.81, 2.977, 1.315), Vector3.new(1.231, 2.984, 1.694), Vector3.new(0.603, 2.984, 1.855), Vector3.new(0, 2.987, 1.806), Vector3.new(-0.514, 3.004, 1.581), Vector3.new(-0.893, 3.038, 1.229), Vector3.new(-1.112, 3.095, 0.808), Vector3.new(-1.171, 3.175, 0.38), Vector3.new(-1.087, 3.274, 0), Vector3.new(-0.898, 3.388, -0.292), Vector3.new(-0.647, 3.51, -0.47)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0125, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1620, function() local x = find(h, "Rib0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.2025, function() local x = find(h, "Floor_core"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.2025, function() local x = find(h, "Floor_core"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.432, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(9.48, 0.05, 9.48)}):Play() end)
  task.delay(0.2025, function() local x = find(h, "Floor_core"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.7); local ang = math.rad(-88.941 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.7 then c:Disconnect() end end) end)
  task.delay(0.2253, function() local x = find(h, "Stone7"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.2253, function() local x = find(h, "Stone7"); x.Size = Vector3.new(0.0785, 0.1008, 0.1109); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.7847, 1.008, 1.1089)}):Play() end)
  task.delay(0.2253, function() local x = find(h, "Stone7"); local P = {Vector3.new(-2.6081445031746524, 0.2, -2.5158980882435493), Vector3.new(-1.8454104210107543, 1.280210758152487, -2.987108730585757), Vector3.new(-1.082676338846856, 3.2005268953812176, -3.4583193729279644)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.7197, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.4526, 0, 0.8917, -0.562, 0.7764, 0.2853, -0.6923, -0.6303, 0.3514) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.2295, function() local x = find(h, "Rib1"); local P = {Vector3.new(-2.7, 0.424, 4.677), Vector3.new(-3.906, 0.344, 3.517), Vector3.new(-4.671, 0.325, 2.079), Vector3.new(-4.942, 0.375, 0.519), Vector3.new(-4.72, 0.493, -1.003), Vector3.new(-4.054, 0.673, -2.341), Vector3.new(-3.036, 0.902, -3.372), Vector3.new(-1.787, 1.164, -4.014), Vector3.new(-0.444, 1.438, -4.227), Vector3.new(0.854, 1.706, -4.017), Vector3.new(1.981, 1.951, -3.432), Vector3.new(2.838, 2.157, -2.555), Vector3.new(3.357, 2.317, -1.495), Vector3.new(3.512, 2.426, -0.369), Vector3.new(3.313, 2.486, 0.704), Vector3.new(2.809, 2.503, 1.622), Vector3.new(2.074, 2.489, 2.304), Vector3.new(1.202, 2.455, 2.701), Vector3.new(0.294, 2.416, 2.797), Vector3.new(-0.555, 2.385, 2.61), Vector3.new(-1.262, 2.374, 2.187), Vector3.new(-1.77, 2.391, 1.593), Vector3.new(-2.044, 2.441, 0.91), Vector3.new(-2.082, 2.523, 0.219), Vector3.new(-1.907, 2.635, -0.405), Vector3.new(-1.564, 2.77, -0.903), Vector3.new(-1.112, 2.92, -1.235), Vector3.new(-0.618, 3.077, -1.387), Vector3.new(-0.144, 3.23, -1.367), Vector3.new(0.256, 3.373, -1.204), Vector3.new(0.544, 3.501, -0.942), Vector3.new(0.701, 3.61, -0.631), Vector3.new(0.731, 3.702, -0.325)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.945, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.2295, function() local x = find(h, "Rib1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.2379, function() local x = find(h, "Stone4"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.2379, function() local x = find(h, "Stone4"); x.Size = Vector3.new(0.0974, 0.0841, 0.0802); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.9745, 0.841, 0.8023)}):Play() end)
  task.delay(0.2379, function() local x = find(h, "Stone4"); local P = {Vector3.new(-3.4977019146510964, 0.2, 2.952636915596402), Vector3.new(-3.9913968326009623, 2.09525318974536, 1.933465980004513), Vector3.new(-4.485091750550828, 5.238132974363399, 0.9142950444126245)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.7071, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, -0.6213, 0, 0.7836, 0.764, -0.2221, 0.6058, 0.1741, 0.975, 0.138) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.2565, function() local x = find(h, "Stone5"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.2565, function() local x = find(h, "Stone5"); x.Size = Vector3.new(0.1488, 0.1177, 0.1396); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(1.4879, 1.1769, 1.3956)}):Play() end)
  task.delay(0.2565, function() local x = find(h, "Stone5"); local P = {Vector3.new(-3.824374105514574, 0.2, 0.592188351231426), Vector3.new(-3.7322441749517594, 1.0771397882563591, -0.3608100468667776), Vector3.new(-3.6401142443889443, 2.6928494706408976, -1.3138084449649812)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.6885, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, -0.9997, 0, -0.0228, 0.0189, 0.5542, -0.8322, 0.0126, -0.8324, -0.5541) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.2697, function() local x = find(h, "Stone0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.2697, function() local x = find(h, "Stone0"); x.Size = Vector3.new(0.0914, 0.0723, 0.0857); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.9137, 0.7227, 0.857)}):Play() end)
  task.delay(0.2697, function() local x = find(h, "Stone0"); local P = {Vector3.new(5.499470279615369, 0.2, -0.5262338867921276), Vector3.new(5.288999730623644, 1.8057803074459295, 0.8242694657628569), Vector3.new(5.078529181631919, 4.514450768614823, 2.1747728183178414)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.6752, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, -0.6283, 0, -0.7779, -0.7528, 0.2524, 0.608, 0.1963, 0.9676, -0.1586) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.2700, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Rate = 52.7 end)
  task.delay(0.2700, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = true task.delay(0.8775, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.2970, function() local x = find(h, "Rib2"); local P = {Vector3.new(-2.7, 0.424, -4.677), Vector3.new(-1.093, 0.735, -5.141), Vector3.new(0.534, 1.049, -5.084), Vector3.new(2.021, 1.344, -4.539), Vector3.new(3.229, 1.599, -3.586), Vector3.new(4.054, 1.802, -2.341), Vector3.new(4.438, 1.943, -0.943), Vector3.new(4.37, 2.021, 0.459), Vector3.new(3.883, 2.04, 1.729), Vector3.new(3.052, 2.012, 2.748), Vector3.new(1.981, 1.951, 3.432), Vector3.new(0.794, 1.873, 3.735), Vector3.new(-0.384, 1.797, 3.655), Vector3.new(-1.436, 1.738, 3.226), Vector3.new(-2.267, 1.71, 2.517), Vector3.new(-2.809, 1.722, 1.622), Vector3.new(-3.032, 1.778, 0.645), Vector3.new(-2.94, 1.878, -0.309), Vector3.new(-2.569, 2.017, -1.144), Vector3.new(-1.983, 2.186, -1.786), Vector3.new(-1.263, 2.374, -2.187), Vector3.new(-0.495, 2.569, -2.329), Vector3.new(0.234, 2.758, -2.225), Vector3.new(0.852, 2.931, -1.913), Vector3.new(1.305, 3.082, -1.449), Vector3.new(1.564, 3.205, -0.903), Vector3.new(1.626, 3.301, -0.346), Vector3.new(1.51, 3.373, 0.159), Vector3.new(1.256, 3.425, 0.559), Vector3.new(0.915, 3.465, 0.824), Vector3.new(0.544, 3.501, 0.942), Vector3.new(0.196, 3.54, 0.923), Vector3.new(-0.084, 3.588, 0.796)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.8775, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.2970, function() local x = find(h, "Rib2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.3645, function() local x = find(h, "Sink1"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.3645, function() local x = find(h, "Sink1"); x.Size = Vector3.new(11, 0.05, 11); TweenService:Create(x, TweenInfo.new(0.567, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.6, 0.05, 0.6)}):Play() end)
  task.delay(0.3645, function() local x = find(h, "Sink1"); TweenService:Create(x, TweenInfo.new(0.567, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3.6, 0, -0.9397, 0, 0.342, 0, 1, 0, -0.342, 0, -0.9397) or CFrame.new(0, 3.6, 0, -0.9397, 0, 0.342, 0, 1, 0, -0.342, 0, -0.9397)}):Play() end)
  task.delay(0.5940, function() local x = find(h, "Sink2"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.5940, function() local x = find(h, "Sink2"); x.Size = Vector3.new(11, 0.05, 11); TweenService:Create(x, TweenInfo.new(0.567, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.6, 0.05, 0.6)}):Play() end)
  task.delay(0.5940, function() local x = find(h, "Sink2"); TweenService:Create(x, TweenInfo.new(0.567, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3.6, 0, -0.9397, 0, -0.342, 0, 1, 0, 0.342, 0, -0.9397) or CFrame.new(0, 3.6, 0, -0.9397, 0, -0.342, 0, 1, 0, 0.342, 0, -0.9397)}):Play() end)
  task.delay(0.7020, function() local x = find(h, "Sink0"); if not x then return end; x.Transparency = 1 end)
  task.delay(0.8235, function() local x = find(h, "Sink3"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.8235, function() local x = find(h, "Sink3"); x.Size = Vector3.new(11, 0.05, 11); TweenService:Create(x, TweenInfo.new(0.567, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.6, 0.05, 0.6)}):Play() end)
  task.delay(0.8235, function() local x = find(h, "Sink3"); TweenService:Create(x, TweenInfo.new(0.567, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3.6, 0, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5) or CFrame.new(0, 3.6, 0, -0.5, 0, -0.866, 0, 1, 0, 0.866, 0, -0.5)}):Play() end)
  task.delay(0.9315, function() local x = find(h, "Sink1"); if not x then return end; x.Transparency = 1 end)
  task.delay(0.9855, function() local x = find(h, "Stone0"); local P = {Vector3.new(5.078529181631919, 4.514450768614823, 2.1747728183178414), Vector3.new(1.1868952961491812, 4.2, 3.0949755930495058), Vector3.new(0, 3.6, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.297, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9855, function() local x = find(h, "Stone1"); local P = {Vector3.new(2.215030704417703, 2.9766925267280464, 3.9242912719971144), Vector3.new(-0.7631324959519049, 4.2, 2.5938274955858462), Vector3.new(0, 3.6, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.297, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9855, function() local x = find(h, "Stone2"); local P = {Vector3.new(-0.2127034760262695, 2.7411927818423996, 5.399941033522706), Vector3.new(-2.4131235178468455, 4.2, 2.165754608430834), Vector3.new(0, 3.6, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.297, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9855, function() local x = find(h, "Stone3"); local P = {Vector3.new(-2.7517857839233275, 3.892741604970216, 3.274042358216661), Vector3.new(-2.559505107525174, 4.2, 0.18422219082494826), Vector3.new(0, 3.6, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.297, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9855, function() local x = find(h, "Stone4"); local P = {Vector3.new(-4.485091750550828, 5.238132974363399, 0.9142950444126245), Vector3.new(-2.268401180181019, 4.2, -1.5482474362414194), Vector3.new(0, 3.6, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.297, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9855, function() local x = find(h, "Stone5"); local P = {Vector3.new(-3.6401142443889443, 2.6928494706408976, -1.3138084449649812), Vector3.new(-0.9561741159510624, 4.2, -2.115958369911955), Vector3.new(0, 3.6, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.297, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9855, function() local x = find(h, "Stone6"); local P = {Vector3.new(-3.0326384308941576, 3.929372460925345, -2.4526716442849463), Vector3.new(-0.21205235929419916, 4.2, -2.330564664178057), Vector3.new(0, 3.6, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.297, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9855, function() local x = find(h, "Stone7"); local P = {Vector3.new(-1.082676338846856, 3.2005268953812176, -3.4583193729279644), Vector3.new(1.0359231582717978, 4.2, -1.9116592657972697), Vector3.new(0, 3.6, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.297, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9855, function() local x = find(h, "Stone8"); local P = {Vector3.new(1.2406833829430837, 5.32453658638075, -3.7315125508789873), Vector3.new(2.124729416227825, 4.2, -1.0258548291471004), Vector3.new(0, 3.6, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.297, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9855, function() local x = find(h, "Stone9"); local P = {Vector3.new(3.0197665263318463, 3.0951577694499135, -2.5312220079230943), Vector3.new(2.35180747461596, 4.2, 0.24163713299485168), Vector3.new(0, 3.6, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.297, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9855, function() local x = find(h, "Stone10"); local P = {Vector3.new(3.6856756094027485, 3.962833596630783, -0.7953327222909387), Vector3.new(1.8830230189051207, 4.2, 1.2538969222208574), Vector3.new(0, 3.6, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.297, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.0800, function() local x = find(h, "Stone0"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1371, 0.1084, 0.1286)}):Play() end)
  task.delay(1.0800, function() local x = find(h, "Stone1"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1868, 0.0905, 0.1144)}):Play() end)
  task.delay(1.0800, function() local x = find(h, "Stone2"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1211, 0.1556, 0.1712)}):Play() end)
  task.delay(1.0800, function() local x = find(h, "Stone3"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.2133, 0.0724, 0.1946)}):Play() end)
  task.delay(1.0800, function() local x = find(h, "Stone4"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1462, 0.1261, 0.1203)}):Play() end)
  task.delay(1.0800, function() local x = find(h, "Stone5"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.2232, 0.1765, 0.2093)}):Play() end)
  task.delay(1.0800, function() local x = find(h, "Stone6"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1914, 0.0927, 0.1172)}):Play() end)
  task.delay(1.0800, function() local x = find(h, "Stone7"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1177, 0.1512, 0.1663)}):Play() end)
  task.delay(1.0800, function() local x = find(h, "Stone8"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.2095, 0.0712, 0.1911)}):Play() end)
  task.delay(1.0800, function() local x = find(h, "Stone9"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1788, 0.1543, 0.1472)}):Play() end)
  task.delay(1.0800, function() local x = find(h, "Stone10"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1344, 0.1063, 0.126)}):Play() end)
  task.delay(1.1475, function() local x = find(h, "Core"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.05, 0.05, 0.05)}):Play() end)
  task.delay(1.1610, function() local x = find(h, "Sink2"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.1745, function() local x = find(h, "Rib0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.1745, function() local x = find(h, "Rib1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.1745, function() local x = find(h, "Rib2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.2825, function() local x = find(h, "Core"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.2825, function() local x = find(h, "Stone0"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.2825, function() local x = find(h, "Stone1"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.2825, function() local x = find(h, "Stone2"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.2825, function() local x = find(h, "Stone3"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.2825, function() local x = find(h, "Stone4"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.2825, function() local x = find(h, "Stone5"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.2825, function() local x = find(h, "Stone6"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.2825, function() local x = find(h, "Stone7"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.2825, function() local x = find(h, "Stone8"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.2825, function() local x = find(h, "Stone9"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.2825, function() local x = find(h, "Stone10"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.2825, function() local x = find(h, "Bloom.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2825, function() local x = find(h, "Bloom.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2825, function() local x = find(h, "Bloom.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2825, function() local x = find(h, "Bloom.Bits"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2825, function() local x = find(h, "Bloom.Streaks"); if x then if x:IsA("ParticleEmitter") then x:Emit(34) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2825, function() local x = find(h, "Ring.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2825, function() local x = find(h, "Dome"); if not x then return end; x.Transparency = 0.1 end)
  task.delay(1.2825, function() local x = find(h, "Dome"); TweenService:Create(x, TweenInfo.new(0.62, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(14, 6.3, 14)}):Play() end)
  task.delay(1.2825, function() local x = find(h, "DomeShell"); if not x then return end; x.Transparency = 0.6 end)
  task.delay(1.2825, function() local x = find(h, "DomeShell"); TweenService:Create(x, TweenInfo.new(0.62, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(12.6, 5.67, 12.6)}):Play() end)
  task.delay(1.2825, function() local x = find(h, "Aura.Fire"); if not x then return end; x.Rate = 60.23 end)
  task.delay(1.2825, function() local x = find(h, "Aura.Fire"); if not x then return end; x.Enabled = true task.delay(1.2325, function() local x = find(h, "Aura.Fire"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.2825, function() local x = find(h, "Rise.Up"); if not x then return end; x.Rate = 45.17 end)
  task.delay(1.2825, function() local x = find(h, "Rise.Up"); if not x then return end; x.Enabled = true task.delay(1.145, function() local x = find(h, "Rise.Up"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.2825, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 0.72 end)
  task.delay(1.2825, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.2 end)
  task.delay(1.2825, function() if h.screen == false then return end; camfx("shake", {amp = 0.3, freq = 24, time = 0.42}) end)
  task.delay(1.3275, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(1.3325, function() local x = find(h, "Late0Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3500, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(1.34, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Brightness = 0}):Play() end)
  task.delay(1.3770, function() local x = find(h, "Ring.A.Ring2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3905, function() local x = find(h, "Sink3"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.4025, function() local x = find(h, "Late0.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4175, function() local x = find(h, "Floor_outer"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.4175, function() local x = find(h, "Floor_outer"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(15, 0.05, 15)}):Play() end)
  task.delay(1.4175, function() local x = find(h, "Floor_band"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.4175, function() local x = find(h, "Floor_band"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(13.95, 0.05, 13.95)}):Play() end)
  task.delay(1.4175, function() local x = find(h, "Floor_inner"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.4175, function() local x = find(h, "Floor_inner"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(12.9, 0.05, 12.9)}):Play() end)
  task.delay(1.4175, function() local x = find(h, "Floor_core"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.4175, function() local x = find(h, "Floor_core"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(11.85, 0.05, 11.85)}):Play() end)
  task.delay(1.4175, function() local x = find(h, "Dome"); TweenService:Create(x, TweenInfo.new(0.485, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.4175, function() local x = find(h, "DomeShell"); TweenService:Create(x, TweenInfo.new(0.485, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.4175, function() local x = find(h, "Twinkle.Up"); if not x then return end; x.Rate = 18.07 end)
  task.delay(1.4175, function() local x = find(h, "Twinkle.Up"); if not x then return end; x.Enabled = true task.delay(1.36, function() local x = find(h, "Twinkle.Up"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.4425, function() local x = find(h, "Late0Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.6325, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(1.6325, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(4.09 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M