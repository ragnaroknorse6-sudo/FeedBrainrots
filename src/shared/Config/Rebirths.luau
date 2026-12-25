--!strict
-- Rebirth rows (design doc 2.13, step 2.13a), indexed by rebirth number.
--   cash        needed to do this rebirth (all cash is lost)
--   trophies    or these instead (Config.Trophies); only then are they spent
--   incomeMult  permanent multiplier once done (not stacked with earlier rows)
--   slots       extra starting slots, kept for good and added up over rows
--   baseSkin    Config.RebirthFx.BaseSkins key
--   creatureId  an exclusive creature given after the reset; "" = none yet, so
--               a random one of creatureRarity
--   title       shown on the base sign
-- Rows 1 to 3 are set by hand (row 1 for a first rebirth in about an hour,
-- with its jobs: Config.RebirthJobs). After that each costs 10x more and adds
-- 1x, with a new title: one row per entry of TITLES (PLACEHOLDER names).

local Trophies = require(script.Parent.Trophies)
local Types = require(script.Parent.Parent.Types)

local COST_GROWTH = 10
local COST_FIRST = 2_000_000_000 -- row 4
local MULT_STEP = 1
local TITLES = {
	"Sky Snacker",
	"Bubble Baron",
	"Cloud Tycoon",
	"Brainrot Boss",
	"Cosmic Chef",
	"Island Emperor",
	"Brainrot Legend",
}

local function trophiesFor(rebirth: number): number
	local cost = Trophies.FirstCost * Trophies.CostGrowth ^ (rebirth - 1)
	return math.floor(cost / Trophies.CostRound + 0.5) * Trophies.CostRound
end

local Rebirths: { [number]: Types.RebirthDef } = {
	{ cash = 25_000_000, trophies = trophiesFor(1), incomeMult = 1.5, slots = 2 },
	{ cash = 125_000_000, trophies = trophiesFor(2), incomeMult = 2, slots = 0, baseSkin = "Neon" },
	-- TODO: set creatureId once the exclusive creature exists in Config.Creatures.
	{
		cash = 750_000_000,
		trophies = trophiesFor(3),
		incomeMult = 3,
		slots = 0,
		creatureId = "",
		creatureRarity = "Mythic",
	},
}

for index, title in TITLES do
	local last = Rebirths[#Rebirths]
	table.insert(Rebirths, {
		cash = COST_FIRST * COST_GROWTH ^ (index - 1),
		trophies = trophiesFor(#Rebirths + 1),
		incomeMult = last.incomeMult + MULT_STEP,
		slots = 0,
		title = title,
	})
end

return Rebirths
