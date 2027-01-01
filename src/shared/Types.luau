--!strict
-- Shared type definitions. Types that cross the client/server boundary
-- (remote payloads, the saved player profile) live here so both sides agree.
-- This module holds types only; require it for its types.

export type RarityId = "Common" | "Uncommon" | "Rare" | "Epic" | "Legendary" | "Mythic" | "Secret"

-- Food ids. Config.Foods (step 2.6b) defines each one.
export type FoodId =
	"BreadCrumb"
	| "Taco"
	| "IceCream"
	| "Banana"
	| "Noodles"
	| "HotSauce"
	| "Sushi"
	| "Pizza"
	| "EnergySoda"
	| "DragonFruit"
	| "GoldenBurger"
	| "StarCandy"
	| "MoonCheese"
	| "NebulaSmoothie"
	| "BlackHoleDonut"
	| "LuckyTaco"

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
	feedXpMult: number, -- multiplies the XP of every food fed to this rarity (2.6d)
}

-- One row of Config.Foods (step 2.6b).
export type FoodDef = {
	displayName: string,
	cost: number, -- cash at the shop; 0 = free
	xp: number, -- growth XP per hit, before multipliers
	mutationChance: number, -- extra mutation chance per hit, 0..1 (rolled by 2.11a)
	mutation: string?, -- Config.Mutations key, given by a creature's first serving
	tier: ("Common" | "Rare" | "Legendary")?, -- Legendary: Config.Feed.LegendaryRarities only
	power: string?, -- Config.Powers key, given by the first serving
	weather: string?, -- Config.Events.Events key; a first serving then is empowered
	mutationMult: number?, -- every mutation chance x this (Lucky Taco, 5.2)
	speedBoost: number?, -- walk speed factor while carried (Taco, 2.6c)
	meal: MealDef?, -- the timed passive a creature gets from eating it
}

-- A food's passive. The effects are fractions added: 0.25 = +25%.
export type MealDef = {
	name: string,
	text: string, -- shop card
	seconds: number,
	income: number?, -- more cash
	steal: number?, -- a thief carries the creature this much slower
	xp: number?, -- more XP from later feeds
	luck: number?, -- likelier mutations on level-up
}

-- A creature's running meal, saved on its record.
export type Meal = {
	foodId: string, -- Config.Foods key
	secondsLeft: number, -- runs down only while the owner is online
}

-- One row of Config.Growth, by level (step 2.7a).
export type GrowthLevel = {
	xpNeeded: number, -- XP from this level to the next; 0 at the last level
	scale: number, -- model size at this level
	incomeMult: number,
}

-- One row of Config.Rebirths (step 2.13a).
export type RebirthDef = {
	cash: number, -- needed, and lost
	trophies: number, -- or these instead (Config.Trophies)
	incomeMult: number,
	slots: number, -- extra starting slots
	baseSkin: string?, -- Config.RebirthFx.BaseSkins key
	creatureId: string?, -- exclusive creature; "" = not made yet
	creatureRarity: string?, -- a random creature of this rarity until it is
	title: string?,
}

-- One job before a rebirth (Config.RebirthJobs). `type` and `tag` work as in
-- QuestDef.
export type RebirthJob = {
	id: string, -- unique in its list; saved
	type: QuestType,
	target: number,
	tag: string?,
	text: string,
}

-- `reward` is paid once, when its last job is done.
export type RebirthChapter = { name: string, jobs: { RebirthJob }, reward: Reward }

-- Rebirth (client -> server). `from` is the rebirth count the player saw, so
-- a repeated message can't rebirth twice.
export type RebirthPay = "Cash" | "Trophies"
export type RebirthPayload = {
	from: number,
	pay: RebirthPay,
}

-- The login calendar (6.1). Days are UTC day numbers (unix seconds // 86400).
export type LoginState = {
	lastDay: number, -- the last day the player was seen
	streak: number, -- days in a row; its place in the week is the reward day
	claimedDay: number, -- the day the last reward was claimed; == lastDay when done
	lostStreak: number, -- today only: the streak a Streak Saver would restore; 0 = none
}

export type OfflineCash = { cash: number, seconds: number }

-- Something RewardService can give: a calendar day (Config.LoginRewards.Days), a
-- wheel slice (Config.Spin.Slices), a playtime gift (Config.Gifts.Gifts) or a
-- quest reward (Config.Quests). `kind` says which fields count.
export type Reward = {
	kind: "Income" | "Food" | "Boost" | "Creature" | "Gems" | "Spins",
	text: string, -- shown to the player
	minutes: number?, -- Income: minutes of cash per second. Boost: how long
	minCash: number?, -- Income: never pays less
	foodId: FoodId?,
	count: number?, -- Food, Gems and Spins
	boost: string?, -- PlayerData.boosts key
	rarity: RarityId?, -- Creature: a random one of this rarity
	monthly: boolean?, -- Creature, calendar only: this month's exclusive, if any
}

-- One slice of the spin wheel (6.3).
export type SpinSlice = {
	reward: Reward,
	label: string, -- short text on the wheel
	weight: number, -- its chance is weight / the sum of all weights
	color: Color3,
}

-- A playtime gift (6.4): unlocks after `minutes` of this session.
export type Gift = { minutes: number, reward: Reward }

-- Spins ready to use, and play time banked towards the next free one.
export type SpinState = { count: number, bankSeconds: number }

-- SpinResult (server -> client): the slice the server chose, already paid.
export type SpinResultPayload = { index: number, text: string }

-- A one-use thing sold for Robux through an ItemTiers product.
-- A game pass (Config.Passes, 5.3).
export type PassDef = {
	passId: number, -- 0 = not created yet
	order: number, -- in the shop
	name: string,
	robux: number,
	text: string,
	incomeMult: number?,
	slots: number?,
	stealHoldSeconds: number?,
}

-- `order`: its place in the shop's Boosts tab; nil = sold elsewhere.
export type Consumable = { name: string, robux: number, order: number? }

-- BuyFood (client -> server): count is one of Config.Feed.Shop.Packs.
export type BuyFoodPayload = {
	foodId: string,
	count: number,
}

-- ThrowFood (client -> server): where the player aims; the server flies the food.
export type ThrowFoodPayload = {
	foodId: string,
	direction: Vector3, -- aim direction, any length
}

-- How to colour the parts of a creature model whose name starts with a prefix.
export type CreatureColour = {
	color: Color3,
	material: Enum.Material?, -- nil = Config.Gameplay.DefaultCreatureMaterial
}

-- One row of Config.Mutations.
export type MutationDef = {
	chance: number, -- 0..1, per pop and per level-up
	incomeMult: number,
}

-- One row of Config.Catalog.
export type CatalogItem = {
	id: string, -- same as its key
	category: string, -- "Weapon", "Trail", "Treadmill", "Egg" ... one shop tab each
	name: string,
	rarity: RarityId, -- display, and the price tier of the E1 formula
	currency: "Cash" | "Gems" | "TearTokens",
	price: number, -- 0 = everyone owns it
	limited: boolean,
	-- E1 economy (all optional, so older items are unchanged):
	robux: number?, -- the Robux price; Cash and Gems prices derive from it
	access: ItemAccess?, -- nil = "Standard"
	weapon: string?, -- a Skin: the weapon it dresses (a Config.Catalog id)
	look: SkinLook?, -- a Skin: how it looks
	requires: string?, -- a Config.Catalog id that must be owned first (2.10c lock tiers)
}

-- A weapon skin's look (Config.Cosmetics.SkinLooks).
export type SkinLook = {
	color: Color3,
	material: Enum.Material,
}

-- A movement trail's look (Config.Cosmetics.Trails). Static, no animation.
export type TrailDef = {
	name: string,
	rarity: RarityId,
	from: Color3, -- at the character
	to: Color3, -- at the tail
	width: number, -- studs
	lifetime: number, -- seconds
	transparency: number,
}

-- What a player has equipped. "" = nothing.
export type Cosmetics = {
	trail: string, -- a Config.Catalog id
	skins: { [string]: string }, -- weapon id -> skin id
	jetpack: string?, -- a Config.Catalog id; "" = none, nil = the best owned
}

-- Standard: bought with Robux, Gems or Cash. Free: everyone owns it.
-- RobuxOnly: sold for Robux alone.
export type ItemAccess = "Standard" | "Free" | "RobuxOnly"

-- The catalog item a player chose before the Robux prompt opened. The
-- receipt grants it. id "" = none.
export type RobuxIntent = {
	id: string,
	productId: number,
	at: number, -- unix seconds
}

-- One Robux price tier: every item at this Robux price is sold through this
-- developer product.
export type ItemTier = {
	robux: number,
	productId: number, -- 0 = not created yet
}

-- StealAlert (server -> the owner): a thief took one of their creatures.
export type StealAlertPayload = {
	thiefId: number,
	thiefName: string,
	creatureName: string,
}

-- One Robux Gem pack (Config.Monetization.GemPacks).
export type GemPack = {
	id: string,
	productId: number, -- developer product id; 0 = not created yet
	robux: number,
	gems: number,
}

-- What one item costs in each currency; nil = not sold for that currency.
export type PriceQuote = {
	free: boolean,
	cash: number?,
	gems: number?,
	robux: number?,
}

-- Battle elements (docs/DUEL_PLAN.md). Config.Duel.Elements defines each one.
export type ElementId =
	"Fire"
	| "Water"
	| "Nature"
	| "Earth"
	| "Electric"
	| "Ice"
	| "Wind"
	| "Metal"
	| "Magma"
	| "Poison"
	| "Light"
	| "Shadow"
	| "Sound"
	| "Mind"
	| "Cosmic"

export type DuelClip = "Free" | "Melee" | "Ranged" | "AoE" -- the Ability_ animations
export type DuelEffect = "Burn" | "Stun" | "Shield" | "Heal"

-- One row of Config.Powers.
export type PowerDef = {
	name: string,
	element: ElementId?, -- nil = the attacker's, unless neutral
	neutral: boolean?, -- never strong, weak or helped by weather (Bonk)
	power: number, -- 0 = no hit
	cooldown: number, -- seconds; 0 = no timer
	effect: DuelEffect?,
	clip: DuelClip,
	share: number?, -- Shield and Heal: of max HP
	seconds: number?, -- Stun
	cleanse: boolean?,
	once: boolean?, -- usable once a battle
	combo: boolean?, -- a food combo's power
	starter: boolean?, -- a combo everyone has
}

-- What a player's save remembers of duels (DU2).
export type DuelState = {
	xpDay: number, -- UTC day xpMatches counts
	xpMatches: number, -- matches that gave XP that day
}

-- A player's ranked record.
export type RankedState = {
	rating: number,
	matches: number,
	wins: number,
	banUntil: number, -- unix seconds
}

-- One creature in a battle (Shared.Math.Duel). Never saved. Times are on the
-- caller's clock, in seconds.
export type DuelFighter = {
	uid: string,
	creatureId: string,
	level: number,
	element: ElementId,
	maxHp: number,
	hp: number, -- 0 = fainted
	atk: number,
	def: number,
	powers: { string }, -- Config.Powers keys, the basic attack first
	burnFrom: number, -- burn damage is paid up to here
	burnUntil: number,
	stunUntil: number,
	stunImmuneUntil: number,
	shield: number, -- HP it still absorbs
	shieldUntil: number,
	empowered: { [string]: boolean }, -- power ids that hit harder
	healsUsed: number,
}

-- DuelCommand (client -> server), during a fight. `at` is the server time of
-- the press as the client saw it; the server believes only a little of it.
export type DuelCommandPayload = {
	kind: "Ability" | "Ultimate" | "Swap" | "Dodge" | "Counter" | "Dash" | "Charge" | "Tap",
	index: number?, -- Ability: into powers; Swap: into the team
	side: number?, -- Dodge: -1 left, 1 right; Dash: 1 forward, -1 back
	on: boolean?, -- Charge
	at: number,
}

-- DuelLobby (client -> server): everything outside the fight.
export type DuelMode = "Casual" | "Ranked"
export type DuelLobbyPayload = {
	action: "Open" | "Join" | "Leave" | "Pick" | "Forfeit",
	mode: DuelMode?, -- Join
	uids: { string }?, -- Pick: the team, in the order they fight
}

-- DuelQueue (server -> client): the arena window.
export type DuelQueuePayload = {
	mode: DuelMode?, -- waiting for this
	since: number?, -- server time
	busy: boolean, -- every arena has a match
	rating: number,
	wins: number,
	matches: number,
	rankedLock: string?, -- why ranked is closed for them
	message: string?,
}

export type DuelOutcome = "Win" | "Loss" | "Draw"
export type DuelSide = "Blue" | "Red"

-- A creature on the pick screen.
export type DuelOption = {
	uid: string,
	id: string,
	level: number,
	maxHp: number,
	atk: number,
	def: number,
	powers: { string },
	blocked: string?, -- why it can't be picked
}

-- DuelState (server -> client), to the two fighters. Times are server time.
export type DuelFighterView = {
	id: string, -- Config.Creatures key
	level: number,
	hp: number,
	maxHp: number,
	stunUntil: number,
	burnUntil: number,
	shieldUntil: number,
	restUntil: number, -- can't come back in before then
	-- Your own side only:
	powers: { string }?,
	readyAt: { number }?, -- same order as powers
	ultimateUsed: boolean?,
}
export type DuelSideView = {
	name: string,
	active: number,
	fighters: { DuelFighterView },
	-- Your own side only:
	energy: number?,
	gauge: number?, -- 1 = full
	charging: boolean?,
	lockUntil: number?, -- no new attack before then
}
-- The ultimate's timing bar or the clash bar, for one player.
export type DuelBarView = {
	kind: "Defend" | "Attack" | "Clash",
	round: number,
	startedAt: number,
	seconds: number, -- how long it runs
	sweep: number?, -- seconds from end to end (Defend, Attack)
	seed: number?, -- Clash
	jitter: number?,
	speed: number?,
	tapped: number?, -- where your tick stopped
	results: { number }, -- Defend: damage taken away per finished round
	theirs: number?, -- Clash: the foe's result, once both are done
	won: boolean?,
}
export type DuelStatePayload = {
	stage: "Pick" | "Countdown" | "Fight" | "Over" | "Closed",
	mode: DuelMode?,
	side: DuelSide?,
	tier: number?, -- Config.Arena.Tiers row
	weather: string?, -- Config.Events.Events key, fixed for the match
	foe: string?,
	island: Model?, -- the arena it is on
	endsAt: number?, -- of this stage
	options: { DuelOption }?, -- Pick
	picked: boolean?,
	me: DuelSideView?,
	them: DuelSideView?,
	pausedAt: number?, -- the clocks stand still from here
	bar: DuelBarView?,
	outcome: DuelOutcome?,
	reason: string?,
	rating: { before: number, after: number }?,
	xp: number?,
}

-- DuelScene (server -> client), to everyone: what the creatures on an arena's
-- floor do. It never names an ability.
export type DuelSceneEvent = {
	kind: "Start"
		| "Attack"
		| "Hit"
		| "Dodge"
		| "Counter"
		| "Effect"
		| "Dash"
		| "Step"
		| "Swap"
		| "Down"
		| "Drop"
		| "Ultimate"
		| "Strike"
		| "Clash"
		| "Resume"
		| "End",
	side: DuelSide?, -- who does it; Hit: who is hit
	at: number?, -- server time it lands
	clip: DuelClip?,
	power: string?, -- Attack: the Config.Powers key
	trick: ("Delay" | "Feint")?,
	element: ElementId?,
	amount: number?, -- HP lost
	mult: number?, -- of the element
	effect: DuelEffect?,
	dir: number?,
	far: boolean?,
	launch: boolean?, -- Down: off the island
}
export type DuelScenePayload = { island: Model?, events: { DuelSceneEvent } }

-- One row of Config.Creatures.
export type CreatureDef = {
	id: string, -- same as its key in Config.Creatures
	displayName: string,
	rarity: RarityId,
	price: number?, -- nil = not sold (Secret)
	baseIncome: number, -- cash per second at level 1, before multipliers
	modelName: string, -- model in ServerStorage.Creatures (assets/creatures, 2.2)
	favouriteFood: FoodId, -- 2x XP when fed this
	element: ElementId, -- in duels
	-- Part-name prefix -> colour, applied by CreatureVisuals.applyColours.
	-- The longest matching prefix wins; unmatched parts keep their look.
	colours: { [string]: CreatureColour }?,
	-- Limited-time creatures (6.7b), "2027-03-01" in UTC. Outside these dates no
	-- bubble or random reward holds it.
	availableFrom: string?,
	availableTo: string?, -- the first day it is gone
	-- Given only by an admin: never in bubbles, rewards, the Index or the Creature
	-- of the Hour.
	adminOnly: boolean?,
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
	uid: string,
	creatureId: string,
	rarity: string,
	mutation: string?,
	stashed: boolean, -- the base was full
	stashCount: number,
}

-- The waterpark games (Config.ParkGames). Places are from the island's origin.
export type ParkZone = {
	spots: { Vector3 }, -- any of them
	radius: number,
	dry: boolean?, -- standing on it, not swimming beside it
}
export type ParkMedal = { name: string, color: Color3, reward: Reward }
export type ParkGame = {
	id: string,
	name: string,
	kind: "Race" | "Dive",
	start: ParkZone,
	spots: { ParkZone },
	wander: Vector2?,
	limits: { number },
	help: string,
}

-- ParkGame (server -> player): their run now; empty when it is over.
export type ParkGamePayload = {
	id: string?,
	step: number?, -- the spot to touch next
	since: number?, -- server time the clock started; nil in the start
	target: Vector3?, -- where to dive
}

-- LuckState (server -> popper): their luck after a pop (Config.Luck).
export type LuckStatePayload = {
	streak: number, -- pops in a row
	mult: number, -- luck from the streak alone
	endsAt: number, -- server time the streak runs out
	untilLucky: number, -- 1 = the next pop is guaranteed
	lucky: boolean, -- this pop was
	position: Vector3, -- of the bubble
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

-- CodeResult (server -> one player): the answer to RedeemCode.
export type CodeResultPayload = { ok: boolean, text: string }

-- Saved switches of the Settings panel (step 4.7).
export type Settings = {
	music: boolean,
	sfx: boolean,
	lowGraphics: boolean, -- no particles
	hideAnnouncements: boolean, -- other players' only
	-- What is on screen, switched in the main menu.
	hudQuests: boolean,
	hudPlot: boolean,
	hudBoosts: boolean,
	hudWave: boolean,
	hudEvent: boolean,
	hudSpeed: boolean,
	hudTears: boolean,
	hudLuck: boolean,
	hudMap: boolean,
	-- Hatched creatures to sell at once on a full base (Config.Collection.AutoSell).
	autoSellCommon: boolean,
	autoSellUncommon: boolean,
	uiStyle: string, -- Config.UiStyles.List id
}

-- A stashed creature sent away (Config.Expeditions).
export type ExpeditionRecord = {
	creature: CreatureRecord,
	trip: string, -- Config.Expeditions.Trips id
	endsAt: number, -- unix seconds
}

-- The orders filled in one period (Config.Orders).
export type OrdersRecord = {
	period: number,
	done: { [string]: boolean }, -- by order id
}

-- Expedition (client -> server).
export type ExpeditionPayload = {
	action: "Send" | "Claim",
	uid: string, -- the creature
	trip: string?, -- Send only
}

-- Announcement (server -> everyone): a rare catch, mutation or food combo.
export type AnnouncementPayload = {
	playerName: string,
	userId: number,
	creatureId: string,
	mutation: string?, -- Config.Mutations key
	how: ("Caught" | "Mutated" | "Combo")?, -- nil = Caught
}

-- Toast (server -> one player): a short message.
-- BossState (server -> all): the boss hunger bar and top feeders (3.5d).
export type BossStatePayload = {
	active: boolean,
	hunger: number,
	max: number,
	top: { { name: string, amount: number } },
}

export type ToastPayload = {
	text: string,
}

-- CreatureAction (client -> server).
export type CreatureActionPayload = {
	action: "Sell" | "Feed" | "Place" | "Fuse" | "Show" | "Equip" | "Mutation", -- Place: from the stash onto the base; Show: its photo card to players nearby
	uid: string,
	foodId: string?, -- Feed: the food picked; nil = the best one held
	powers: { string }?, -- Equip: Config.Powers keys for the slots
	mutation: string?, -- Mutation: the owned one to show
}

-- SendGift (client -> server): something of theirs for a friend here.
export type SendGiftPayload = {
	to: number, -- the friend's UserId
	kind: "Creature" | "Capsule" | "Food" | "Item" | "Cash",
	id: string, -- a creature or capsule uid, a FoodId, a Config.Catalog id or "Cash"
	count: number?, -- Food and Cash only
}

-- Who a player gave Cash to (UserId as text), in this life and the one before
-- their latest rebirth (FriendGift.mayTakeCash).
export type CashGiven = {
	now: { [string]: boolean },
	before: { [string]: boolean },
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
	mutation: string?, -- Config.Mutations key shown, nil = none
	-- Food, powers and mutations (v19). All optional: nil = none yet.
	eaten: { [string]: boolean }?, -- by FoodId; true = first eaten in its weather
	rolled: { [string]: boolean }?, -- mutations won by luck, which earn in full
	combos: { [string]: boolean }?, -- unlocked combo powers; true = empowered, false = plain
	equipped: { string }?, -- powers picked for battle; nil = filled automatically
	slot: number, -- 1..slotCount
	acquiredAt: number?, -- unix seconds the owner got it (X1: new Secrets are safe)
	meal: Meal?, -- nil = none
	-- Past owners: UserId (as text) -> their rebirths when they lost it. It can't go
	-- back to one who has rebirthed since (FriendGift.mayOwn).
	pastOwners: { [string]: number }?,
	restUntil: number?, -- unix seconds; no duels before then (DU2)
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

-- What a quest counts (6.5); see Config.Quests.
export type QuestType =
	"Pop"
	| "Feed"
	| "LevelUp"
	| "Level"
	| "Hatch"
	| "Deliver"
	| "Incubate" -- a capsule put in an incubator; only the tutorial uses it
	| "Collect"
	| "SpeedPoints"
	| "Play"
	| "Steal"
	| "Defend"
	| "BossHit"
	| "Spin"
	| "Visit" -- rebirth jobs only; tag = a Config.Places key

export type QuestDef = {
	id: string,
	type: QuestType,
	target: number,
	tag: string?, -- Pop: only this rarity. Feed: only this food
	text: string,
	reward: Reward,
}

export type QuestProgress = {
	id: string, -- a QuestDef.id
	progress: number,
	claimed: boolean,
}

-- Everything saved per player (docs/PLAN.md section 2). Gameplay code reads
-- and changes it only through DataService. Defaults, version and migrations
-- live in server/Data/PlayerSchema.
export type PlayerData = {
	version: number,
	cash: number,
	speedPoints: number, -- earned on treadmills, spent on speed tiers (S2)
	speedTier: number, -- permanent speed level; treadmills need a minimum
	gems: number, -- premium currency: bought with Robux, a slow free drip in play
	tearTokens: number, -- earned when robbed; buys Goo Traps and Decoys (X2)
	trophies: number, -- earned by playing; pays for a rebirth instead of cash
	rebirths: number,
	cashGiven: CashGiven?, -- nil = never gave any
	rebirthJobs: { [string]: number }, -- job id -> count, for the next rebirth
	mastery: { [string]: number }, -- Config.Mastery skill -> level, kept for good
	expeditions: { ExpeditionRecord },
	orders: OrdersRecord,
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
	login: LoginState,
	offline: OfflineCash, -- earned while away, waiting to be collected (6.2)
	lastOnline: number, -- unix seconds
	playtime: { spinBankSeconds: number, spins: number, totalSeconds: number },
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
	cosmetics: Cosmetics, -- equipped trail and skins (E3)
	weapon: string, -- Config.Catalog id of the weapon last held
	settings: Settings,
	redeemedCodes: { [string]: boolean },
	processedPurchases: { string }, -- last N receipt ids, capped
	robuxIntent: RobuxIntent, -- the item last sent to a Robux prompt (E2)
	flags: {
		starterPackShownAt: number,
		groupRewardClaimed: boolean,
		tutorialStep: number,
		lastSeenVersion: string,
	},
	perks: {
		starterBought: boolean,
		vipDay: number, -- UTC day of the last VIP gift
		premiumDay: number, -- UTC day of the last Premium gift
		weeklyPaid: number, -- last leaderboard week checked for a reward (6.6e)
	},
	duel: DuelState,
	ranked: RankedState,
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
	settings: Settings,
	index: {
		discovered: { [string]: { [string]: boolean } },
		rewards: { [string]: boolean },
	},
	owned: { [string]: boolean }, -- Config.Catalog ids bought or granted
	cosmetics: Cosmetics,
	spins: SpinState,
	boosts: { [string]: number },
	login: LoginState,
	offline: OfflineCash,
	rebirthJobs: { [string]: number },
	mastery: { [string]: number },
	expeditions: { ExpeditionRecord },
	orders: OrdersRecord,
	tutorialStep: number,
	passes: { [string]: boolean },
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
	| "offline"
	| "rebirthJobs"
	| "mastery"
	| "expeditions"
	| "orders"
	| "tutorialStep"
	| "passes"
	| "owned"
	| "cosmetics"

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
