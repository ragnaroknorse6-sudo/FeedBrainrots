--!strict
-- Food combos (step 2.12a). Remembers the last foods each creature ate; when
-- they complete a secret recipe (server/Data/ComboRecipes) in time, the
-- creature becomes that recipe's Secret creature, with an effect and an
-- announcement for everyone. FeedService reports every bite the server saw, so
-- a client can't fake one. The memory isn't saved: it only spans 30 seconds.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Combo = require(ReplicatedStorage.Shared.Math.Combo)
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local ComboRecipes = require(ServerScriptService.Server.Data.ComboRecipes)
local PlotService = require(ServerScriptService.Server.Services.PlotService)

local COMBOS = Config.Combos

local ComboService = {}

local bites: { [Player]: { [string]: { Combo.Bite } } } = {} -- by creature uid

-- Records a bite. True if it finished a recipe and the creature transformed.
function ComboService.fed(
	owner: Player,
	record: Types.CreatureRecord,
	foodId: Types.FoodId,
	position: Vector3
): boolean
	local mine = bites[owner]
	if mine == nil then
		return false
	end
	local history = mine[record.uid]
	if history == nil then
		history = {}
		mine[record.uid] = history
	end
	local now = Workspace:GetServerTimeNow()
	Combo.push(history, foodId, now, COMBOS.History)
	local def = Config.Creatures[record.id]
	local recipe = if def
		then Combo.match(history, ComboRecipes, now, COMBOS.WindowSeconds, def.rarity)
		else nil
	if recipe == nil or recipe.creatureId == record.id then
		return false
	end
	if not PlotService.transformCreature(owner, record.uid, recipe.creatureId) then
		return false
	end
	mine[record.uid] = nil
	Net.fireAll("Fx", { kind = COMBOS.FxKind, position = position })
	Net.fireAll("Announcement", {
		playerName = owner.DisplayName,
		userId = owner.UserId,
		creatureId = recipe.creatureId,
		how = "Combo",
	})
	return true
end

function ComboService.init()
	for _, recipe in ComboRecipes do
		assert(
			#recipe.foods <= COMBOS.History
				and Config.Creatures[recipe.creatureId]
				and Config.Rarities[recipe.rarity :: any],
			`[ComboService] bad recipe for {recipe.creatureId}`
		)
	end
	local function watch(player: Player)
		bites[player] = {}
	end
	Players.PlayerAdded:Connect(watch)
	for _, player in Players:GetPlayers() do
		watch(player)
	end
	Players.PlayerRemoving:Connect(function(player: Player)
		bites[player] = nil
	end)
end

return ComboService
