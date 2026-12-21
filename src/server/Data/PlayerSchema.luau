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

PlayerSchema.VERSION = 2

-- MIGRATIONS[v] upgrades a profile from version v to v + 1.
PlayerSchema.MIGRATIONS = {
	-- v1 -> v2: the capsule bag and incubators.
	[1] = function(data: any)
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
	rebirths = 0,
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
	login = { lastDay = 0, streak = 0, claimedDay = 0 },
	lastOnline = 0,
	playtime = { spinBankSeconds = 0, spins = 0 },
	quests = {
		daily = { rolledDay = 0, list = {} },
		weekly = { rolledWeek = 0, list = {} },
	},
	stats = { steals = 0, weeklySteals = 0, weekId = 0, defends = 0, bossHits = 0, pops = 0 },
	pity = 0,
	owned = {},
	weapon = Config.Weapons.Default,
	settings = { music = true, sfx = true, lowGraphics = false, hideAnnouncements = false },
	redeemedCodes = {},
	processedPurchases = {},
	flags = {
		starterPackShownAt = 0,
		groupRewardClaimed = false,
		tutorialStep = 0,
		lastSeenVersion = "",
	},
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
