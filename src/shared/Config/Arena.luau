--!strict
-- The arena fight, 1v1 in real time (docs/COMBAT_DECISIONS.md). The rules that
-- use these are Shared.Math.Arena and server/Duel/Battle. Elements, effects,
-- stats and weather are in Config.Duel. Seconds unless said; numbers to tune.

return {
	-- Fighter.powers: the basic attack, 2 element powers, 2 food combos.
	Slots = { Basic = 1, SecondElement = 3, Count = 5 },

	Energy = {
		Max = 100,
		Start = 100,
		PerSecond = 5,
		ChargeMult = 2, -- while charging
		-- An ability's cost: the first row its power fits in. Support powers are 0.
		Costs = {
			{ power = 100, energy = 25 },
			{ power = 140, energy = 35 },
			{ power = math.huge, energy = 45 },
		},
	},

	Cooldown = {
		DifferentMult = 0.75, -- not the same ability as the one before
		RepeatMult = 1.25,
		HitCut = 0.5, -- off every timer for a landed hit
		CounterCut = 1.5,
	},

	Attack = {
		Windup = { Free = 0.6, Melee = 0.7, Ranged = 0.75, AoE = 0.8 } :: { [string]: number },
		FarSeconds = 0.25, -- longer on the way when the creatures stand far apart
		MoveSeconds = 0.8, -- no new attack sooner than this after the last
		AfterHit = 0.15, -- nor sooner than this after it lands
		-- From this rank on, an ability may be held back or feinted first.
		TrickTier = 3,
		TrickChance = 0.25,
		DelaySeconds = 0.35,
		FeintSeconds = 0.6,
	},

	MaxLag = 0.15, -- a late press is moved back at most this much; hits wait for it
	Dodge = { Energy = 15, Refund = 25, Every = 0.6 },
	Counter = { Share = 0.5, StunSeconds = 0.8, Every = 1 },
	DashEvery = 1,
	-- A landed hit is worth more...
	Bonus = {
		DodgeSeconds = 1.2, -- this soon after a perfect dodge:
		DodgeMult = 1.2, -- damage
		MissSeconds = 1, -- this soon after the foe pressed for nothing:
		MissEnergy = 10,
		WindupGauge = 0.05, -- while the foe winds up
	},

	Swap = { Rest = 10, CoverMult = 0.5 },

	Gauge = { Counter = 0.25, StrongHit = 0.12, PerHpLost = 0.4 }, -- 1 = full

	Match = {
		TeamSize = 3,
		Seconds = 240,
		LateSeconds = 90, -- the end phase: energy comes faster, windows shrink
		LateEnergyMult = 2,
		LateWindowMult = 0.8,
		DropSeconds = 2.4, -- the pause after a knockout
	},

	Ultimate = {
		Power = 240,
		ClashSeconds = 0.4, -- both pressing within this is a clash
		IntroSeconds = 1.6,
		StrikeSeconds = 1.4,
		Rounds = 4,
		GapSeconds = 0.7, -- between rounds
		RoundScale = { 1, 0.85, 0.7, 0.55 }, -- of the zone widths
		-- From the middle out: how far each zone reaches (share of the bar) and
		-- the damage it takes away.
		Zones = {
			{ id = "Green", reach = 0.05, cut = 1 },
			{ id = "Orange", reach = 0.15, cut = 0.75 },
			{ id = "Yellow", reach = 0.27, cut = 0.5, lastTier = 2 }, -- Bronze and Silver
		},
		AttackerHurry = 0.3, -- a perfect press speeds up the foe's next tick by this
	},

	-- Both press their ultimate: one tap on an uneven bar, the higher % wins.
	Clash = {
		Seconds = 4.5,
		RematchSeconds = 1.5,
		RematchSpeed = 1.4,
		TieShare = 0.005,
		LatePenalty = 0.2, -- taken off where the tick is when time runs out
		SlowSpeed = 0.35, -- of the bar per second, below SlowUntil
		SlowUntil = 0.6,
		FastSpeed = 1.15, -- from FastFrom on
		FastFrom = 0.75,
		Jitter = 0.35, -- at full health
		JitterHurt = 0.6, -- at no health
		JitterFrequency = 6,
		Noise = 0.2,
		NoiseFrequency = 3,
		StepSeconds = 1 / 60,
		ShowSeconds = 1.6, -- both results on screen
		IntroSeconds = 1.2,
	},

	-- Lowest rating first. `order` is the highest rarity order allowed; the
	-- windows are how early a press may be. Casual plays by the first row.
	Tiers = {
		{ name = "Bronze", from = 0, order = 3, dodge = 0.5, counter = 0.35, sweep = 1.8 },
		{ name = "Silver", from = 1100, order = 4, dodge = 0.45, counter = 0.31, sweep = 1.6 },
		{ name = "Gold", from = 1250, order = 6, dodge = 0.4, counter = 0.27, sweep = 1.45 },
		{ name = "Diamond", from = 1400, order = 7, dodge = 0.35, counter = 0.23, sweep = 1.3 },
		{ name = "Champion", from = 1600, order = 99, dodge = 0.3, counter = 0.2, sweep = 1.2 },
	},
	CueLastTier = 2, -- attacks show a cue up to this rank

	Flow = {
		PickSeconds = 30,
		CountdownSeconds = 3,
		ResultSeconds = 6,
		StepSeconds = 0.05,
		SyncSeconds = 0.5, -- the longest a fighter goes without news
		LoanLevel = 1, -- of creatures lent to a small collection (casual)
		CreatureScale = 2, -- creatures stand taller on the arena than at home
		SeatHeight = 3, -- studs above a podium marker
	},
	Command = { Rate = 15, Burst = 20 },

	Queue = {
		Rate = 3,
		Burst = 6,
		TickSeconds = 1,
		StudioBotAfter = 5, -- alone in Studio, a bot joins; never in the live game
		Range = 50, -- ranked: rating difference, growing by this...
		RangeEvery = 10, -- ...every so many seconds
		RangeMax = 400,
	},

	Ranked = {
		Start = 1000,
		KNew = 40,
		K = 24,
		NewMatches = 10,
		NeedOwned = 10,
		NeedMaxLevel = 3,
		SameFoePerDay = 3, -- later matches against them change no rating
		NoPickBan = 180,
		LeaveBan = 900,
		IdleSeconds = 20, -- without any input: a loss
		IdleBan = 600,
	},

	Xp = { Win = 80, Loss = 50 },
	Rest = {
		Base = 2, -- minutes
		PerLevel = 0.1,
		PerStage = 0.5,
		PerPower = 0.5,
		HelpMult = 0.8,
		HurtMult = 1.2,
		Min = 2,
		Max = 12,
	},

	-- The practice opponent.
	Bot = {
		ThinkMin = 0.7,
		ThinkMax = 1.6,
		BasicShare = 0.4,
		DodgeChance = 0.25,
		CounterChance = 0.15,
		PressEarly = 0.12, -- before the hit
		ShortSeconds = 20, -- the quick test match
		-- Lent in this order, leaving out what the player already has.
		Loans = {
			"SneakeroToastini",
			"MuggloSippito",
			"BananitoBallerino",
			"LampadinoFlickero",
			"SockitoStinko",
			"CactoniHuggini",
		},
	},
}
