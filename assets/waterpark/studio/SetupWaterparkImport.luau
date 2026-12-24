--!strict
-- Waterpark import setup. Its steps were run on the whole island in Studio on 2026-12-23.
-- 1. Import the FBX files. 2. Select the imported models in Explorer. 3. Paste this into the command bar and press Enter.
-- It makes collision shapes invisible, turns collision off on the visible parts, sets glow, glass and water,
-- and groups the pieces of each object into one model so they can be moved together. Ctrl+Z undoes it.
local Selection = game:GetService("Selection")
local ChangeHistoryService = game:GetService("ChangeHistoryService")

local NEON: { [string]: Color3 } = {
	Glow = Color3.fromRGB(255, 216, 121),
	GlowBulbA = Color3.fromRGB(255, 233, 166),
	GlowBulbB = Color3.fromRGB(255, 233, 166),
	GlowCyan = Color3.fromRGB(63, 227, 238),
	GlowFlame = Color3.fromRGB(255, 122, 34),
	GlowFlameCore = Color3.fromRGB(255, 224, 102),
	GlowFlameMid = Color3.fromRGB(255, 165, 46),
	GlowMagenta = Color3.fromRGB(240, 103, 207),
	GlowRingA = Color3.fromRGB(63, 227, 238),
	GlowRingB = Color3.fromRGB(240, 103, 207),
}
local WATER_TRANSPARENCY = 0.14
-- A little transparency makes Roblox blend the fading end smoothly; at 0 it cuts off in hard strips.
local FADE_TRANSPARENCY = 0.02
local GLASS_TRANSPARENCY = 0.6
local MIST_TRANSPARENCY = 0.7

-- Studio cuts names over 50 characters in the middle ("WATERPARK_TECH_CHARGING...V01_JETPACK__GlowMagenta").
-- These are the full names, so the script can put them back.
local LONG_NAMES = {
	"WATERPARK_BRIDGE_CROSSDECK_V01_BUNTING_001__Palette",
	"WATERPARK_BRIDGE_CROSSDECK_V01_LANTERN_001__Palette",
	"WATERPARK_BRIDGE_CROSSDECK_V01_LANTERN_002__Palette",
	"WATERPARK_BRIDGE_CROSSDECK_V01_LANTERN_003__Palette",
	"WATERPARK_BRIDGE_CROSSDECK_V01_ROPE_RAILS__WoodDark",
	"WATERPARK_CAMPFIRE_SET_V01_FLAME_CORE__GlowFlameCore",
	"WATERPARK_DIVING_HIGH_BOARD_V01_BOARD_MOUNT__Palette",
	"WATERPARK_DIVING_PLATFORM_V01_STAIRS_RAILS__Palette",
	"WATERPARK_DIVING_PLATFORM_V01_STAIRS_RAILS__WoodDark",
	"WATERPARK_DOCK_FISHING_PLATFORM_V01_ROPES_FITTINGS__Palette",
	"WATERPARK_DOCK_FISHING_PLATFORM_V01_ROPES_FITTINGS__Wood",
	"WATERPARK_ENV_CLIFF_TIER_V01_CORNER_ROCK__RockLight",
	"WATERPARK_ENV_CLIFF_TIER_V01_FALLS_CLIFF__RockLight",
	"WATERPARK_ENV_CLIFF_TIER_V01_FALLS_GRASS__GrassHigh",
	"WATERPARK_ENV_CLIFF_TIER_V01_FALLS_STUDS_01__Palette",
	"WATERPARK_ENV_CLIFF_TIER_V01_FALLS_STUDS_02__Palette",
	"WATERPARK_ENV_CLIFF_TIER_V01_FALLS_STUDS_03__Palette",
	"WATERPARK_ENV_CLIFF_TIER_V01_GROVE_CLIFF__RockLight",
	"WATERPARK_ENV_CLIFF_TIER_V01_GROVE_GRASS__GrassHigh",
	"WATERPARK_ENV_CLIFF_TIER_V01_GROVE_STUDS_01__Palette",
	"WATERPARK_ENV_CLIFF_TIER_V01_GROVE_STUDS_02__Palette",
	"WATERPARK_ENV_CLIFF_TIER_V01_LOOKOUT_CLIFF__RockDark",
	"WATERPARK_ENV_CLIFF_TIER_V01_LOOKOUT_CLIFF__RockLight",
	"WATERPARK_ENV_CLIFF_TIER_V01_LOOKOUT_CORE__RockDark",
	"WATERPARK_ENV_CLIFF_TIER_V01_LOOKOUT_GRASS__GrassHigh",
	"WATERPARK_ENV_CLIFF_TIER_V01_LOOKOUT_STUDS_01__Palette",
	"WATERPARK_ENV_CLIFF_TIER_V01_LOWER_LEDGE_CLIFF__Rock",
	"WATERPARK_ENV_CLIFF_TIER_V01_LOWER_LEDGE_CLIFF__RockDark",
	"WATERPARK_ENV_CLIFF_TIER_V01_LOWER_LEDGE_CLIFF__RockLight",
	"WATERPARK_ENV_CLIFF_TIER_V01_LOWER_LEDGE_CORE__RockDark",
	"WATERPARK_ENV_CLIFF_TIER_V01_LOWER_LEDGE_GRASS__Grass",
	"WATERPARK_ENV_CLIFF_TIER_V01_LOWER_LEDGE_STUDS_01__Palette",
	"WATERPARK_ENV_CLIFF_TIER_V01_LOWER_LEDGE_STUDS_02__Palette",
	"WATERPARK_ENV_CLIFF_TIER_V01_LOWER_LEDGE_STUDS_03__Palette",
	"WATERPARK_ENV_CLIFF_TIER_V01_LOWER_LEDGE_STUDS_04__Palette",
	"WATERPARK_ENV_CLIFF_TIER_V01_OVERLOOK_CLIFF__RockDark",
	"WATERPARK_ENV_CLIFF_TIER_V01_OVERLOOK_CLIFF__RockLight",
	"WATERPARK_ENV_CLIFF_TIER_V01_OVERLOOK_CORE__RockDark",
	"WATERPARK_ENV_CLIFF_TIER_V01_OVERLOOK_GRASS__GrassHigh",
	"WATERPARK_ENV_CLIFF_TIER_V01_OVERLOOK_STUDS_01__Palette",
	"WATERPARK_ENV_CLIFF_TIER_V01_OVERLOOK_STUDS_02__Palette",
	"WATERPARK_ENV_CLIFF_TIER_V01_STRAIGHT_ROCK__RockDark",
	"WATERPARK_ENV_CLIFF_TIER_V01_STRAIGHT_ROCK__RockLight",
	"WATERPARK_ENV_CLIFF_TIER_V01_STRAIGHT_TOP__GrassHigh",
	"WATERPARK_ENV_CLIFF_TIER_V01_TERRACE_CLIFF__RockDark",
	"WATERPARK_ENV_CLIFF_TIER_V01_TERRACE_CLIFF__RockLight",
	"WATERPARK_ENV_CLIFF_TIER_V01_TERRACE_CORE__RockDark",
	"WATERPARK_ENV_CLIFF_TIER_V01_TERRACE_GRASS__GrassHigh",
	"WATERPARK_ENV_CLIFF_TIER_V01_TERRACE_STUDS_01__Palette",
	"WATERPARK_ENV_CLIFF_TIER_V01_TERRACE_STUDS_02__Palette",
	"WATERPARK_ENV_CLIFF_TIER_V01_TERRACE_STUDS_03__Palette",
	"WATERPARK_ENV_CLIFF_TIER_V01_TERRACE_STUDS_04__Palette",
	"WATERPARK_ENV_CLIFF_TIER_V01_TERRACE_STUDS_05__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_EAST_CLIFF__RockLight",
	"WATERPARK_ENV_ISLAND_BASE_V01_EAST_STUDS_01__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_EAST_STUDS_02__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_EAST_STUDS_03__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_EAST_STUDS_04__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_EAST_STUDS_05__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_EAST_STUDS_06__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_FOOTBRIDGE_CLIFF__Rock",
	"WATERPARK_ENV_ISLAND_BASE_V01_FOOTBRIDGE_CLIFF__RockDark",
	"WATERPARK_ENV_ISLAND_BASE_V01_FOOTBRIDGE_CLIFF__RockLight",
	"WATERPARK_ENV_ISLAND_BASE_V01_FOOTBRIDGE_CORE__RockDark",
	"WATERPARK_ENV_ISLAND_BASE_V01_FOOTBRIDGE_GRASS__Grass",
	"WATERPARK_ENV_ISLAND_BASE_V01_FOOTBRIDGE_STUDS_01__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_FOOTBRIDGE_STUDS_02__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_FRONT_CLIFF__RockDark",
	"WATERPARK_ENV_ISLAND_BASE_V01_FRONT_CLIFF__RockLight",
	"WATERPARK_ENV_ISLAND_BASE_V01_FRONT_STUDS_01__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_FRONT_STUDS_02__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_FRONT_STUDS_03__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_FRONT_STUDS_04__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_FRONT_STUDS_05__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_ISLET_CLIFF__RockDark",
	"WATERPARK_ENV_ISLAND_BASE_V01_ISLET_CLIFF__RockLight",
	"WATERPARK_ENV_ISLAND_BASE_V01_ISLET_STUDS_01__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_UNDERSIDE_CORE__RockDark",
	"WATERPARK_ENV_ISLAND_BASE_V01_UNDERSIDE_ROCKS_01__Rock",
	"WATERPARK_ENV_ISLAND_BASE_V01_UNDERSIDE_ROCKS_01__RockDark",
	"WATERPARK_ENV_ISLAND_BASE_V01_UNDERSIDE_ROCKS_01__RockLight",
	"WATERPARK_ENV_ISLAND_BASE_V01_UNDERSIDE_ROCKS_02__Rock",
	"WATERPARK_ENV_ISLAND_BASE_V01_UNDERSIDE_ROCKS_02__RockDark",
	"WATERPARK_ENV_ISLAND_BASE_V01_UNDERSIDE_ROCKS_02__RockLight",
	"WATERPARK_ENV_ISLAND_BASE_V01_UNDERSIDE_ROCKS_03__Rock",
	"WATERPARK_ENV_ISLAND_BASE_V01_UNDERSIDE_ROCKS_03__RockDark",
	"WATERPARK_ENV_ISLAND_BASE_V01_UNDERSIDE_ROCKS_03__RockLight",
	"WATERPARK_ENV_ISLAND_BASE_V01_UNDERSIDE_ROCKS_04__Rock",
	"WATERPARK_ENV_ISLAND_BASE_V01_UNDERSIDE_ROCKS_04__RockDark",
	"WATERPARK_ENV_ISLAND_BASE_V01_UNDERSIDE_ROCKS_04__RockLight",
	"WATERPARK_ENV_ISLAND_BASE_V01_UNDERSIDE_ROCKS_05__Rock",
	"WATERPARK_ENV_ISLAND_BASE_V01_UNDERSIDE_ROCKS_05__RockDark",
	"WATERPARK_ENV_ISLAND_BASE_V01_UNDERSIDE_ROCKS_05__RockLight",
	"WATERPARK_ENV_ISLAND_BASE_V01_UNDERSIDE_ROCKS_06__Rock",
	"WATERPARK_ENV_ISLAND_BASE_V01_UNDERSIDE_ROCKS_06__RockDark",
	"WATERPARK_ENV_ISLAND_BASE_V01_UNDERSIDE_ROCKS_06__RockLight",
	"WATERPARK_ENV_ISLAND_BASE_V01_WEST_CLIFF__RockLight",
	"WATERPARK_ENV_ISLAND_BASE_V01_WEST_STUDS_01__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_WEST_STUDS_02__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_WEST_STUDS_03__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_WEST_STUDS_04__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_WEST_STUDS_05__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_WEST_STUDS_06__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_WEST_STUDS_07__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_WEST_STUDS_08__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_WEST_STUDS_09__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_WHEEL_SIDE_CLIFF__Rock",
	"WATERPARK_ENV_ISLAND_BASE_V01_WHEEL_SIDE_CLIFF__RockDark",
	"WATERPARK_ENV_ISLAND_BASE_V01_WHEEL_SIDE_CLIFF__RockLight",
	"WATERPARK_ENV_ISLAND_BASE_V01_WHEEL_SIDE_CORE__RockDark",
	"WATERPARK_ENV_ISLAND_BASE_V01_WHEEL_SIDE_GRASS__Grass",
	"WATERPARK_ENV_ISLAND_BASE_V01_WHEEL_SIDE_STUDS_01__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_WHEEL_SIDE_STUDS_02__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_WHEEL_SIDE_STUDS_03__Palette",
	"WATERPARK_ENV_ISLAND_BASE_V01_WHEEL_SIDE_STUDS_04__Palette",
	"WATERPARK_ENV_MINI_ISLAND_V01_ROCK_1_000__RockLight",
	"WATERPARK_ENV_MINI_ISLAND_V01_ROCK_1_001__RockLight",
	"WATERPARK_ENV_MINI_ISLAND_V01_ROCK_1_002__RockLight",
	"WATERPARK_ENV_WATERFALL_MODULE_V01_CLIFF__RockLight",
	"WATERPARK_ENV_WATERFALL_MODULE_V01_DROPS_1__Palette",
	"WATERPARK_ENV_WATERFALL_MODULE_V01_DROPS_2__Palette",
	"WATERPARK_ENV_WATERFALL_MODULE_V01_DROPS_3__Palette",
	"WATERPARK_ENV_WATERFALL_MODULE_V01_DROPS_4__Palette",
	"WATERPARK_ENV_WATERFALL_MODULE_V01_DROPS_5__Palette",
	"WATERPARK_ENV_WATERFALL_MODULE_V01_DROPS_6__Palette",
	"WATERPARK_ENV_WATERFALL_MODULE_V01_GRASS__GrassHigh",
	"WATERPARK_ENV_WATERFALL_MODULE_V01_POOL_ROCKS__Palette",
	"WATERPARK_ENV_WATERFALL_MODULE_V01_POOL_ROCKS__Rock",
	"WATERPARK_ENV_WATERFALL_MODULE_V01_POOL_ROCKS__RockDark",
	"WATERPARK_ENV_WATERFALL_MODULE_V01_POOL_ROCKS__RockLight",
	"WATERPARK_ENV_WATERFALL_MODULE_V01_ROCKS__RockLight",
	"WATERPARK_ENV_WATERFALL_MODULE_V01_WATER_FALL__Fall",
	"WATERPARK_ENV_WATERFALL_MODULE_V01_WATER_POOL__Water",
	"WATERPARK_OBBY_TRAMPOLINE_CIRCULAR_V01_CHAINS__Palette",
	"WATERPARK_OBBY_TRAMPOLINE_CIRCULAR_V01_LADDER__Palette",
	"WATERPARK_OBBY_TRAMPOLINE_OCTAGONAL_V01_CHAINS__Palette",
	"WATERPARK_OBBY_TRAMPOLINE_OCTAGONAL_V01_LADDER__Palette",
	"WATERPARK_SLIDE_TOWER_DUAL_V01_STAIRS_RAILS__Palette",
	"WATERPARK_SLIDE_TOWER_DUAL_V01_STAIRS_RAILS__WoodDark",
	"WATERPARK_SOCIAL_PICNIC_BENCH_V01_TABLEWARE_001__Palette",
	"WATERPARK_SOCIAL_PICNIC_BENCH_V01_TABLEWARE__Palette",
	"WATERPARK_TECH_CHARGING_ARM_V01_JETPACK__GlowMagenta",
	"WATERPARK_TECH_FUEL_INDICATOR_V01_LEVEL__GlowMagenta",
	"WATERPARK_TECH_LAUNCH_PAD_V01_RING_MAGENTA__GlowRingB",
	"WATERPARK_WATER_RIVER_SURFACE_V01_SHORE_FOAM__Palette",
	"WATERPARK_WATER_WHEEL_AFRAME_V01_PADDLE_01__Palette",
	"WATERPARK_WATER_WHEEL_AFRAME_V01_PADDLE_01__WoodDark",
	"WATERPARK_WATER_WHEEL_AFRAME_V01_PADDLE_02__Palette",
	"WATERPARK_WATER_WHEEL_AFRAME_V01_PADDLE_02__WoodDark",
	"WATERPARK_WATER_WHEEL_AFRAME_V01_PADDLE_03__Palette",
	"WATERPARK_WATER_WHEEL_AFRAME_V01_PADDLE_03__WoodDark",
	"WATERPARK_WATER_WHEEL_AFRAME_V01_PADDLE_04__Palette",
	"WATERPARK_WATER_WHEEL_AFRAME_V01_PADDLE_04__WoodDark",
	"WATERPARK_WATER_WHEEL_AFRAME_V01_PADDLE_05__Palette",
	"WATERPARK_WATER_WHEEL_AFRAME_V01_PADDLE_05__WoodDark",
	"WATERPARK_WATER_WHEEL_AFRAME_V01_PADDLE_06__Palette",
	"WATERPARK_WATER_WHEEL_AFRAME_V01_PADDLE_06__WoodDark",
	"WATERPARK_WATER_WHEEL_AFRAME_V01_PADDLE_07__Palette",
	"WATERPARK_WATER_WHEEL_AFRAME_V01_PADDLE_07__WoodDark",
	"WATERPARK_WATER_WHEEL_AFRAME_V01_PADDLE_08__Palette",
	"WATERPARK_WATER_WHEEL_AFRAME_V01_PADDLE_08__WoodDark",
}
local fullName: { [string]: string } = {}
for _, name in LONG_NAMES do
	fullName[string.sub(name, 1, 23) .. "..." .. string.sub(name, -24)] = name
end

local failed: { [string]: number } = {}
local function set(part: Instance, property: string, value: any)
	local ok = pcall(function()
		(part :: any)[property] = value
	end)
	if not ok then
		failed[property] = (failed[property] or 0) + 1
	end
end

local function plain(part: MeshPart)
	for _, child in part:GetChildren() do
		if child:IsA("SurfaceAppearance") then
			child:Destroy()
		end
	end
	set(part, "TextureID", "")
end

local function setUpCollider(part: MeshPart)
	part.Transparency = 1
	part.CastShadow = false
	part.CanCollide = true
	set(part, "CollisionFidelity", Enum.CollisionFidelity.PreciseConvexDecomposition)
end

local function setUpVisible(part: MeshPart, material: string)
	part.CanCollide = false
	part.CanTouch = false
	part.CanQuery = false
	set(part, "CollisionFidelity", Enum.CollisionFidelity.Box)
	local neon = NEON[material]
	if neon then
		plain(part)
		part.Material = Enum.Material.Neon
		part.Color = neon
	elseif material == "Glass" then
		plain(part)
		part.Material = Enum.Material.Glass
		part.Color = Color3.fromRGB(169, 220, 232)
		part.Transparency = GLASS_TRANSPARENCY
	elseif material == "Mist" then
		plain(part)
		part.Material = Enum.Material.SmoothPlastic
		part.Color = Color3.fromRGB(241, 250, 254)
		part.Transparency = MIST_TRANSPARENCY
		part.CastShadow = false
	elseif material == "Water" or material == "Fall" or material == "FallFade" then
		set(part, "DoubleSided", true)
		part.CastShadow = false
		if material == "Water" then
			part.Transparency = WATER_TRANSPARENCY
		elseif material == "FallFade" then
			part.Transparency = FADE_TRANSPARENCY
		end
		local surface = part:FindFirstChildOfClass("SurfaceAppearance")
		if surface and material == "FallFade" then
			set(surface, "AlphaMode", Enum.AlphaMode.Transparency)
		end
	end
end

local recording = ChangeHistoryService:TryBeginRecording("Waterpark import setup")
local parts, colliders, groups = 0, 0, 0
for _, root in Selection:Get() do
	local models: { [string]: Model } = {}
	local found: { MeshPart } = {}
	for _, item in root:GetDescendants() do
		if item:IsA("MeshPart") then
			table.insert(found, item)
		end
	end
	for _, part in found do
		part.Anchored = true
		part.Name = fullName[part.Name] or part.Name
		local object, material = string.match(part.Name, "^(.-)__(%w+)$")
		if not object then
			object = string.match(part.Name, "^(.-)_COL[_%d]*$")
			if not object then
				continue
			end
			setUpCollider(part)
			colliders += 1
			-- A numbered copy such as TREE_A_004_COL already carries its number before _COL.
		else
			setUpVisible(part, material :: string)
			parts += 1
		end
		local name = object :: string
		local model = models[name]
		if not model then
			model = Instance.new("Model")
			model.Name = name
			model.Parent = root
			models[name] = model
			groups += 1
		end
		part.Parent = model
	end
	for _, model in models do
		-- Every piece of one object shares the object's own pivot, so any piece can be the primary part.
		model.PrimaryPart = model:FindFirstChildWhichIsA("MeshPart")
	end
end
if recording then
	ChangeHistoryService:FinishRecording(recording, Enum.FinishRecordingOperation.Commit)
end
print(`Waterpark setup: {parts} visible parts, {colliders} collision shapes, {groups} objects`)
for property, count in failed do
	warn(
		`{property} could not be set by script on {count} parts: select them and set it in Properties`
	)
end
