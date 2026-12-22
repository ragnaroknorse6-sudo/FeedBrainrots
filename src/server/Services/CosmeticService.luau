--!strict
-- Equipping trails, jetpacks and weapon skins (step E3). The client sends an intent
-- ({ slot, id }); the server checks the player owns the item and that it fits
-- the slot, saves it, and replicates it: the trail as a player attribute
-- every client draws, skins by recolouring the weapon Tool on the server.
--
-- slot: "Trail", "Jetpack" (JetpackService flies it), or a weapon id for that weapon's skin. id "" empties it.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Skins = require(ReplicatedStorage.Shared.Math.Skins)
local DataService = require(ServerScriptService.Server.Services.DataService)

local COSMETICS = Config.Cosmetics
local BASE_COLOR = "SkinBaseColor"
local BASE_MATERIAL = "SkinBaseMaterial"

local CosmeticService = {}

local function isIntent(payload: unknown): boolean
	if typeof(payload) ~= "table" then
		return false
	end
	local intent = payload :: { [string]: unknown }
	return typeof(intent.slot) == "string"
		and #(intent.slot :: string) <= 64
		and typeof(intent.id) == "string"
		and #(intent.id :: string) <= 64
end

-- Does catalog item `id` belong in `slot`?
local function fits(slot: string, id: string): boolean
	local item = Config.Catalog[id]
	if item == nil then
		return false
	end
	if slot == COSMETICS.TrailSlot then
		return item.category == COSMETICS.TrailCategory
	elseif slot == Config.Jetpack.EquipSlot then
		return item.category == Config.Jetpack.Category
	end
	return item.category == COSMETICS.SkinCategory and item.weapon == slot
end

-- Is `slot` a real slot: "Trail", "Jetpack" or a weapon that has skins?
local function isSlot(slot: string): boolean
	return slot == COSMETICS.TrailSlot
		or slot == Config.Jetpack.EquipSlot
		or table.find(COSMETICS.SkinWeapons, slot) ~= nil
end

function CosmeticService.equip(player: Player, slot: string, id: string): boolean
	if not DataService.isLoaded(player) or not isSlot(slot) then
		return false
	end
	if id ~= COSMETICS.None then
		if not fits(slot, id) or not DataService.owns(player, id) then
			return false
		end
	end
	return DataService.setCosmetic(player, slot, id)
end

-- Dresses `tool` (a weapon Tool of `weaponId`) in the player's equipped skin,
-- or restores its own look if none. Safe to call again: each part remembers
-- its original colour and material in attributes the first time.
function CosmeticService.skinTool(player: Player, tool: Tool, weaponId: string)
	local data = DataService.getData(player)
	local skinId = if data then data.cosmetics.skins[weaponId] else nil
	local look = if skinId and DataService.owns(player, skinId)
		then Config.Catalog[skinId].look
		else nil
	for _, part in tool:GetDescendants() do
		if part:IsA("BasePart") and part:GetAttribute("NoSkin") ~= true then
			if part:GetAttribute(BASE_COLOR) == nil then
				part:SetAttribute(BASE_COLOR, part.Color)
				part:SetAttribute(BASE_MATERIAL, part.Material.Name)
			end
			local baseColor = part:GetAttribute(BASE_COLOR) :: Color3
			local baseMaterial = part:GetAttribute(BASE_MATERIAL) :: string
			if look then
				part.Color = Skins.tint(baseColor, look.color, COSMETICS.SkinStrength)
				part.Material = look.material
			else
				part.Color = baseColor
				part.Material = (Enum.Material :: any)[baseMaterial]
			end
		end
	end
end

function CosmeticService.init()
	Net.on("EquipCosmetic", {
		rate = COSMETICS.EquipRate,
		burst = COSMETICS.EquipBurst,
		validate = isIntent,
	}, function(player: Player, payload: any)
		CosmeticService.equip(player, payload.slot, payload.id)
	end)
end

return CosmeticService
