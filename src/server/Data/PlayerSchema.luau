--!strict
-- Saved player profile: current version, defaults and migrations.
-- Server-only; DataService (step 7.1a) is the only user.
--
-- Changing the schema:
--   1. Edit PlayerData in shared/Types and DEFAULTS below.
--   2. Bump VERSION.
--   3. Add MIGRATIONS[oldVersion], which turns a profile saved at oldVersion
--      into one valid for oldVersion + 1. Never delete or rename a field
--      without a migration: old and new servers run side by side while an
--      update rolls out.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Types = require(ReplicatedStorage.Shared.Types)

type PlayerData = Types.PlayerData

local PlayerSchema = {}

PlayerSchema.VERSION = 21

-- v20: the mutation each food gave before the food and power wipe. Written out
-- so later changes to Config.Foods can't change an old save.
local FOOD_MUTATIONS_V20: { [string]: string } = {
	BreadCrumb = "Overgrown",
	Taco = "Gilded",
	Banana = "Toxic",
	Noodles = "Ancient",
	IceCream = "Frozen",
	HotSauce = "Mecha",
	Sushi = "Voidtouched",
	Pizza = "Cosmic",
	EnergySoda = "Prismatic",
	DragonFruit = "Celestial",
	GoldenBurger = "Genesis",
	StarCandy = "Supernova",
	MoonCheese = "Eclipse",
	NebulaSmoothie = "Nebula",
	BlackHoleDonut = "Singularity",
}

-- Takes a creature's food progress away. The shown mutation is settled first:
-- with `eaten` gone, a food mutation would look lucky and earn uncapped.
local function wipeFoodProgress(record: any)
	local rolled = record.rolled or {}
	local shown = record.mutation
	local fromFood = false
	for foodId in record.eaten or {} do
		fromFood = fromFood or (shown ~= nil and FOOD_MUTATIONS_V20[foodId] == shown)
	end
	if fromFood and not rolled[shown] then
		local best: string? = nil
		local bestMult = 0
		for id in rolled do
			local row = Config.Mutations[id]
			local mult = if row then row.incomeMult else 0
			if mult > bestMult or (mult == bestMult and best ~= nil and id < best) then
				best, bestMult = id, mult
			end
		end
		record.mutation = best
	end
	record.eaten = nil
	record.combos = nil
	record.equipped = nil
	record.meal = nil
end

-- v17: what each old mutation became. Each earns the same as before.
local MUTATIONS_V17 = { Golden = "Gilded", Blazing = "Mecha", Rainbow = "Prismatic" }

local function renameMutation(record: any)
	record.mutation = MUTATIONS_V17[record.mutation] or record.mutation
end

-- MIGRATIONS[v] upgrades a profile from version v to v + 1.
PlayerSchema.MIGRATIONS = {
	-- v19 -> v20: the food and power wipe (build spec section 9).
	[19] = function(data: any)
		for _, record in data.creatures or {} do
			wipeFoodProgress(record)
		end
		for _, record in data.stash or {} do
			wipeFoodProgress(record)
		end
		for _, trip in data.expeditions or {} do
			if trip.creature then
				wipeFoodProgress(trip.creature)
			end
		end
		data.foods = table.clone(Config.Gameplay.StartingFoods)
		return data
	end,
	-- v1 -> v2 (E1): the Gems balance.
	[1] = function(data: any)
		data.gems = data.gems or 0
		return data
	end,
	-- v2 -> v3 (E1): total play time, for the free-Gems curve.
	[2] = function(data: any)
		data.playtime.totalSeconds = data.playtime.totalSeconds or 0
		return data
	end,
	-- v18 -> v19: food powers and mutations on creatures. All optional.
	[18] = function(data: any)
		return data
	end,
	-- v17 -> v18: trophies.
	[17] = function(data: any)
		data.trophies = data.trophies or 0
		return data
	end,
	-- v16 -> v17: the 10 mutations replace the first four; Frozen stays.
	[16] = function(data: any)
		for _, key in { "creatures", "stash", "capsules", "incubators" } do
			for _, record in data[key] or {} do
				renameMutation(record)
			end
		end
		for _, trip in data.expeditions or {} do
			renameMutation(trip.creature)
		end
		for _, found in data.discovered or {} do
			for old, new in MUTATIONS_V17 do
				if found[old] then
					found[old] = nil
					found[new] = true
				end
			end
		end
		return data
	end,
	-- v20 -> v21: the ranked record. Only adds.
	[20] = function(data: any)
		data.ranked = data.ranked or { rating = 1000, matches = 0, wins = 0, banUntil = 0 }
		return data
	end,
	-- v15 -> v16 (DU2): duel XP matches today. Creatures also get restUntil,
	-- which is optional, so old ones are ready to fight.
	[15] = function(data: any)
		data.duel = data.duel or { xpDay = 0, xpMatches = 0 }
		return data
	end,
	-- v14 -> v15: orders filled this period.
	[14] = function(data: any)
		data.orders = data.orders or { period = 0, done = {} }
		return data
	end,
	-- v13 -> v14: rebirth skills, expeditions and auto-sell.
	[13] = function(data: any)
		data.mastery = data.mastery or {}
		data.expeditions = data.expeditions or {}
		for _, key in { "autoSellCommon", "autoSellUncommon" } do
			data.settings[key] = data.settings[key] or false
		end
		return data
	end,
	-- v12 -> v13: progress on the jobs before the next rebirth.
	[12] = function(data: any)
		data.rebirthJobs = data.rebirthJobs or {}
		return data
	end,
	-- v11 -> v12: cosmetics.jetpack. Optional: nil flies the best one owned.
	[11] = function(data: any)
		return data
	end,
	-- v10 -> v11: creatures may hold a meal. Optional, so old ones have none.
	[10] = function(data: any)
		return data
	end,
	-- v9 -> v10 (5.3, 6.6e): Starter Pack, daily perks and weekly rewards.
	[9] = function(data: any)
		data.perks = data.perks
			or { starterBought = false, vipDay = 0, premiumDay = 0, weeklyPaid = 0 }
		return data
	end,
	-- v8 -> v9 (6.1, 6.2): the savable streak and uncollected offline cash.
	[8] = function(data: any)
		data.login.lostStreak = data.login.lostStreak or 0
		data.offline = data.offline or { cash = 0, seconds = 0 }
		return data
	end,
	-- v7 -> v8 (X2): Tear Tokens.
	[7] = function(data: any)
		data.tearTokens = data.tearTokens or 0
		return data
	end,
	-- v6 -> v7 (S1): Speed Points and the speed tier.
	[6] = function(data: any)
		data.speedPoints = data.speedPoints or 0
		data.speedTier = data.speedTier or 0
		return data
	end,
	-- v5 -> v6 (E2): the item chosen before a Robux prompt.
	[5] = function(data: any)
		data.robuxIntent = data.robuxIntent or { id = "", productId = 0, at = 0 }
		return data
	end,
	-- v4 -> v5 (E3): equipped trail and weapon skins.
	[4] = function(data: any)
		data.cosmetics = data.cosmetics or { trail = "", skins = {} }
		return data
	end,
	-- v3 -> v4: the capsule bag and incubators.
	[3] = function(data: any)
		data.capsules = data.capsules or {}
		data.incubators = data.incubators or {}
		return data
	end,
} :: { [number]: (data: any) -> any }

local function deepCopy<T>(value: T): T
	if typeof(value) ~= "table" then
		return value
	end
	local copy = {}
	for key, child in value :: any do
		copy[deepCopy(key)] = deepCopy(child)
	end
	return copy :: any
end

local function deepFreeze<T>(value: T): T
	if typeof(value) == "table" and not table.isfrozen(value :: any) then
		for _, child in value :: any do
			deepFreeze(child)
		end
		table.freeze(value :: any)
	end
	return value
end

-- Frozen template; never handed out directly. Use newProfile().
local DEFAULTS: PlayerData = deepFreeze({
	version = PlayerSchema.VERSION,
	cash = Config.Gameplay.StartingCash,
	gems = 0,
	tearTokens = 0,
	trophies = 0,
	speedPoints = 0,
	speedTier = 0,
	rebirths = 0,
	rebirthJobs = {},
	mastery = {},
	expeditions = {},
	orders = { period = 0, done = {} },
	creatures = {},
	stash = {},
	capsules = {},
	incubators = {},
	foods = deepCopy(Config.Gameplay.StartingFoods) :: { [string]: number },
	upgrades = {
		slots = 0,
		lockTime = 0,
		walkSpeed = 0,
		carrySpeed = 0,
	},
	passes = {},
	boosts = {},
	discovered = {},
	indexRewards = {},
	login = { lastDay = 0, streak = 0, claimedDay = 0, lostStreak = 0 },
	offline = { cash = 0, seconds = 0 },
	lastOnline = 0,
	playtime = { spinBankSeconds = 0, spins = 0, totalSeconds = 0 },
	quests = {
		daily = { rolledDay = 0, list = {} },
		weekly = { rolledWeek = 0, list = {} },
	},
	stats = { steals = 0, weeklySteals = 0, weekId = 0, defends = 0, bossHits = 0, pops = 0 },
	pity = 0,
	owned = {},
	cosmetics = { trail = "", skins = {} },
	weapon = Config.Weapons.Default,
	settings = {
		music = true,
		sfx = true,
		lowGraphics = false,
		hideAnnouncements = false,
		hudQuests = false,
		hudPlot = false,
		hudBoosts = false,
		hudWave = false,
		hudEvent = false,
		hudSpeed = false,
		hudTears = false,
		hudLuck = true,
		hudMap = true,
		autoSellCommon = false,
		autoSellUncommon = false,
		uiStyle = Config.UiStyles.Default, -- older saves get it from Reconcile
	},
	redeemedCodes = {},
	processedPurchases = {},
	robuxIntent = { id = "", productId = 0, at = 0 },
	flags = {
		starterPackShownAt = 0,
		groupRewardClaimed = false,
		tutorialStep = 0,
		lastSeenVersion = "",
	},
	perks = { starterBought = false, vipDay = 0, premiumDay = 0, weeklyPaid = 0 },
	duel = { xpDay = 0, xpMatches = 0 },
	ranked = { rating = 1000, matches = 0, wins = 0, banUntil = 0 },
	firstJoin = 0,
})

PlayerSchema.DEFAULTS = DEFAULTS

-- A fresh, writable profile for a new player. Every call returns new tables,
-- so players never share state. The caller sets firstJoin.
function PlayerSchema.newProfile(): PlayerData
	return deepCopy(DEFAULTS)
end

-- Upgrades a loaded profile to VERSION, one step at a time. Errors if a
-- migration is missing or the profile comes from a newer server; DataService
-- must then refuse to load it rather than overwrite it.
function PlayerSchema.migrate(data: any): PlayerData
	local version = data.version
	if typeof(version) ~= "number" then
		error("[PlayerSchema] profile has no version number", 0)
	end
	if version > PlayerSchema.VERSION then
		error(
			`[PlayerSchema] profile is version {version}, newer than this server's {PlayerSchema.VERSION}`,
			0
		)
	end
	while data.version < PlayerSchema.VERSION do
		local step = PlayerSchema.MIGRATIONS[data.version]
		if step == nil then
			error(`[PlayerSchema] missing migration from version {data.version}`, 0)
		end
		data = step(data)
		data.version += 1
	end
	return data :: PlayerData
end

return PlayerSchema
