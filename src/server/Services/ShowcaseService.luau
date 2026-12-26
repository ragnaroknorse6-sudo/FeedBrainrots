--!strict
-- Shows a player's creature card (Config.PhotoCard) to everyone near them. The
-- client names only the creature; it must be theirs.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Collection = require(ReplicatedStorage.Shared.Math.Collection)
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local DataService = require(ServerScriptService.Server.Services.DataService)

local CARD = Config.PhotoCard

local ShowcaseService = {}

local nextShow: { [Player]: number } = {}

local function placeOf(player: Player): Vector3?
	local character = player.Character
	return if character then character:GetPivot().Position else nil
end

function ShowcaseService.show(player: Player, uid: string): boolean
	local data = DataService.getData(player)
	local from = placeOf(player)
	if data == nil or from == nil then
		return false
	end
	local onBase, inStash = Collection.find(data.creatures, uid), Collection.find(data.stash, uid)
	local record = if onBase
		then data.creatures[onBase]
		elseif inStash then data.stash[inStash]
		else nil
	if record == nil then
		return false
	end
	local wait = (nextShow[player] or 0) - os.clock()
	if wait > 0 then
		Net.fire(player, "Toast", { text = string.format(CARD.WaitText, math.ceil(wait)) })
		return false
	end
	nextShow[player] = os.clock() + CARD.Cooldown
	local payload = {
		kind = CARD.FxKind,
		userId = player.UserId,
		creatureId = record.id,
		mutation = record.mutation,
		level = record.level,
	}
	for _, other in Players:GetPlayers() do
		local at = placeOf(other)
		if at and (at - from).Magnitude <= CARD.ShowRange then
			Net.fire(other, "Fx", payload)
		end
	end
	return true
end

function ShowcaseService.init()
	Players.PlayerRemoving:Connect(function(player: Player)
		nextShow[player] = nil
	end)
end

return ShowcaseService
