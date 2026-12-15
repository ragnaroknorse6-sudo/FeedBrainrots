--!strict
-- Shared type definitions. Types that cross the client/server boundary
-- (remote payloads, the saved player profile) live here so both sides agree.
-- This module holds types only; require it for its types.

-- One owned creature. `uid` is its identity across steals and saves; `id`
-- says which creature it is.
export type CreatureRecord = {
	uid: string, -- GUID
	id: string, -- Config.Creatures key
	level: number, -- 1..10
	xp: number,
	mutation: string?, -- Config.Mutations key, nil = none
	slot: number, -- 1..slotCount
}

export type QuestProgress = {
	id: string, -- Config.Quests key
	progress: number,
	claimed: boolean,
}

-- Everything saved per player (docs/PLAN.md section 2). Gameplay code reads
-- and changes it only through DataService. Defaults, version and migrations
-- live in server/Data/PlayerSchema.
export type PlayerData = {
	version: number,
	cash: number,
	rebirths: number,
	creatures: { CreatureRecord },
	foods: { [string]: number }, -- Config.Foods key -> count
	upgrades: {
		slots: number, -- levels bought
		lockTime: number, -- index into the lock duration track
		walkSpeed: number, -- levels bought
		carrySpeed: number, -- levels bought
	},
	passes: { [string]: boolean }, -- cache, re-verified on join
	boosts: { [string]: number }, -- effect key -> expiry (unix seconds)
	discovered: { [string]: { [string]: boolean } }, -- creatureId -> mutations found ("None" = base)
	indexRewards: { [string]: boolean }, -- rarity rows claimed
	login: { lastDay: number, streak: number, claimedDay: number },
	lastOnline: number, -- unix seconds
	playtime: { spinBankSeconds: number, spins: number },
	quests: {
		daily: { rolledDay: number, list: { QuestProgress } },
		weekly: { rolledWeek: number, list: { QuestProgress } },
	},
	stats: {
		steals: number,
		weeklySteals: number,
		weekId: number,
		defends: number,
		bossHits: number,
	},
	settings: {
		music: boolean,
		sfx: boolean,
		lowGraphics: boolean,
		hideAnnouncements: boolean,
	},
	redeemedCodes: { [string]: boolean },
	processedPurchases: { string }, -- last N receipt ids, capped
	flags: {
		starterPackShownAt: number,
		groupRewardClaimed: boolean,
		tutorialStep: number,
		lastSeenVersion: string,
	},
	firstJoin: number, -- unix seconds, set when the profile is created
}

-- What the client mirrors of its own profile (docs/PLAN.md section 3).
-- Cash, CashPerSec and Rebirths are not here: they are Player attributes.
-- The server sends the full ClientState once on join, then StateDelta
-- messages holding only the keys that changed; each key replaces the
-- client's copy whole.
export type ClientState = {
	foods: { [string]: number },
	quests: {
		daily: { QuestProgress },
		weekly: { QuestProgress },
	},
	settings: {
		music: boolean,
		sfx: boolean,
		lowGraphics: boolean,
		hideAnnouncements: boolean,
	},
	index: {
		discovered: { [string]: { [string]: boolean } },
		rewards: { [string]: boolean },
	},
	spins: number,
	boosts: { [string]: number },
	login: { streak: number, claimedDay: number },
	tutorialStep: number,
}

export type ClientStateKey =
	"foods"
	| "quests"
	| "settings"
	| "index"
	| "spins"
	| "boosts"
	| "login"
	| "tutorialStep"

-- StateDelta payload: any subset of ClientState.
export type StateDelta = { [ClientStateKey]: any }

return nil
