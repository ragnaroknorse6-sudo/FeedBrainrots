--!strict
-- Shared type definitions. Types that cross the client/server boundary
-- (remote payloads, the saved player profile) live here so both sides agree.
-- This module holds types only; require it for its types.

export type RarityId = "Common" | "Uncommon" | "Rare" | "Epic" | "Legendary" | "Mythic" | "Secret"

-- Food ids. Config.Foods (step 2.6b) defines each one.
export type FoodId = "BreadCrumb" | "Taco" | "IceCream" | "HotSauce" | "GoldenBurger"

export type Range = { min: number, max: number }

-- One row of Config.Rarities.
export type RarityDef = {
	order: number, -- 1 = Common ... 7 = Secret; higher is rarer
	displayName: string,
	spawnWeight: number, -- bubble weight; all weights sum to 100 (percent)
	color: Color3, -- label and UI colour
	glow: "None" | "Solid" | "Rainbow", -- aura around the creature (8.2c)
	glowColor: Color3?, -- for "Solid" glow
	buyable: boolean, -- false = can't be bought (a later step uses this)
	priceRange: Range?, -- nil when not buyable
	incomeRange: Range, -- base income per second
}

-- How to colour the parts of a creature model whose name starts with a prefix.
export type CreatureColour = {
	color: Color3,
	material: Enum.Material?, -- nil = Config.Gameplay.DefaultCreatureMaterial
}

-- One row of Config.Mutations.
export type MutationDef = {
	chance: number, -- 0..1, per pop
	incomeMult: number,
}

-- One row of Config.Catalog.
export type CatalogItem = {
	id: string, -- same as its key
	category: "Weapon",
	name: string,
	rarity: RarityId, -- display only
	currency: "Cash" | "Gems" | "TearTokens",
	price: number, -- 0 = everyone owns it
	limited: boolean,
}

-- One row of Config.Creatures.
export type CreatureDef = {
	id: string, -- same as its key in Config.Creatures
	displayName: string,
	rarity: RarityId,
	price: number?, -- nil = not sold (Secret)
	baseIncome: number, -- cash per second at level 1, before multipliers
	modelName: string, -- model in ServerStorage.Creatures (assets/creatures, 2.2)
	favouriteFood: FoodId, -- 2x XP when fed this
	-- Part-name prefix -> colour, applied by CreatureVisuals.applyColours.
	-- The longest matching prefix wins; unmatched parts keep their look.
	colours: { [string]: CreatureColour }?,
}

-- One look from the bubble skin pool (Config.BubbleSkins).
export type BubblePattern = "Plain" | "Stripes" | "Dots" | "Swirl" | "Stars"
export type BubbleSparkle = "Glitter" | "Twinkle" | "Fizz"
export type BubbleWobble = "Rock" | "Sway" | "Spin" | "Bounce"
export type BubbleSkin = {
	tint: Color3, -- shell colour
	accent: Color3, -- pattern and sparkle colour
	pattern: BubblePattern,
	glow: Color3, -- inner light colour
	sparkle: BubbleSparkle,
	wobble: BubbleWobble,
}

-- WaveIncoming (server -> all clients): a generator will fire a wave of
-- `count` bubbles, the first at fireAt (Workspace:GetServerTimeNow() time),
-- then one every `spacing` seconds.
export type WaveIncomingPayload = {
	generatorId: number,
	fireAt: number,
	count: number,
	spacing: number,
}

-- BubbleSpawned (server -> clients): one bubble, enough for every client to
-- work out its whole flight with BubblePath. Never carries the contents; the
-- aura (Legendary and Mythic only) is the single hint.
export type BubbleSpawnedPayload = {
	id: number,
	generatorId: number,
	skinId: string, -- Config.BubbleSkins key, random
	aura: string?, -- Config.Bubbles.Auras key
	seed: number,
	spawnTime: number, -- Workspace:GetServerTimeNow() time
	origin: CFrame, -- the generator's Nozzle when it fired
}

-- BubblePopped (server -> clients): a bubble was hit and is gone.
export type BubblePoppedPayload = {
	id: number,
}

-- ShotResult (server -> shooter and nearby players). The shooter's copy also
-- carries the charge.
export type ShotResultPayload = {
	shooterId: number, -- UserId
	weapon: string, -- Config.Catalog id
	done: boolean?, -- Sky Bow: the arrow has ended
	time: number, -- the shot's own time, echoed
	origin: Vector3,
	hitPoint: Vector3?, -- where the shot ended; nil = refused, nothing fired
	bubbleId: number?, -- the bubble it popped
	charge: number?, -- shooter only: shots left
	refillAt: number?, -- shooter only: server time of the next refill, 0 if full
}

-- ArrowShot (server -> players near): someone loosed an arrow.
export type ArrowShotPayload = {
	shooterId: number,
	time: number,
	origin: Vector3,
	velocity: Vector3,
}

-- PopReveal (server -> whoever registered a capsule): what was in it.
export type PopRevealPayload = {
	creatureId: string,
	rarity: string,
	mutation: string?,
	stashed: boolean, -- the base was full
	stashCount: number,
}

-- CapsuleSpawned (server -> clients): a mystery capsule. Never its contents.
export type CapsuleSpawnedPayload = {
	id: number,
	origin: Vector3, -- where its fall starts
	landing: Vector3,
	spawnTime: number, -- server time
	claimerId: number, -- UserId with first claim
	claimUntil: number,
	expiresAt: number,
	aura: string?, -- Config.Bubbles.Auras key, Legendary and Mythic only
}

export type CapsuleRemovedPayload = {
	id: number,
}

-- Announcement (server -> everyone): a rare pop.
export type AnnouncementPayload = {
	playerName: string,
	userId: number,
	creatureId: string,
}

-- Toast (server -> one player): a short message.
export type ToastPayload = {
	text: string,
}

-- CreatureAction (client -> server).
export type CreatureActionPayload = {
	action: "Sell",
	uid: string,
}

-- Keys of PlayerData.upgrades.
export type UpgradeKey = "slots" | "lockTime" | "walkSpeed" | "carrySpeed"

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

-- An unopened mystery capsule in the base's bag. Contents were rolled at the
-- pop; clients never see them.
export type CapsuleRecord = {
	uid: string,
	creatureId: string,
	rarity: string,
	mutation: string?,
}

-- An egg in an incubator (opened from a capsule). hatchAt is server time
-- (unix seconds), so it keeps counting while the player is offline.
export type EggRecord = {
	uid: string,
	creatureId: string,
	rarity: string,
	mutation: string?,
	hatchAt: number,
}

-- What the client may know of a capsule: an aura style at most.
export type CapsuleView = {
	uid: string,
	aura: string?,
}

-- ItemAction (client -> server): equip or unequip a capsule from the bag.
export type ItemActionPayload = {
	action: string, -- "Equip" | "Unequip"
	uid: string?,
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
	stash: { CreatureRecord }, -- popped while the base was full; slot = 0
	capsules: { CapsuleRecord }, -- unopened, in the base's bag
	incubators: { [string]: EggRecord }, -- incubator number (as text) -> its egg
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
		pops: number,
	},
	pity: number, -- pops in a row without Config.Pop.PityRarity or better
	owned: { [string]: boolean }, -- Config.Catalog ids bought or granted
	weapon: string, -- Config.Catalog id of the weapon last held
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
	creatures: { CreatureRecord },
	stash: { CreatureRecord },
	capsules: { CapsuleView },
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
	| "creatures"
	| "stash"
	| "capsules"
	| "quests"
	| "settings"
	| "index"
	| "spins"
	| "boosts"
	| "login"
	| "tutorialStep"

-- StateDelta payload: any subset of ClientState.
export type StateDelta = { [ClientStateKey]: any }

-- Creature animation data (Config.CreatureAnimations).
export type AnimationClip = {
	animationId: string, -- "rbxassetid://0" until the clip is uploaded
	looped: boolean,
	priority: Enum.AnimationPriority,
	speed: number,
	sound: string?, -- key of Config.Sounds
}

export type OrbEffect = {
	bone: string, -- Bone the glow and sparkles follow
	color: Color3,
	brightness: number,
	range: number,
	pulse: number, -- brightness swing either side
	pulsePeriod: number, -- seconds
	sparkleRate: number, -- particles per second
	burst: number, -- extra particles when a burst clip starts
}

export type AnimationSet = {
	clips: { [string]: AnimationClip },
	-- state name -> clips played in order. A looped clip holds until the state
	-- changes; after a last one-shot clip the default state takes over.
	states: { [string]: { string } },
	orbs: { OrbEffect },
	burstClips: { [string]: boolean },
}

return nil
