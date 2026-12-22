--!strict
-- Rebirth rows (design doc 2.13, step 2.13a), indexed by rebirth number.
--   cash        needed to do this rebirth (all cash is lost)
--   incomeMult  permanent multiplier once done (not stacked with earlier rows)
--   slots       extra starting slots, kept for good and added up over rows
--   baseSkin    Config.RebirthFx.BaseSkins key
--   creatureId  an exclusive creature given after the reset; "" = none yet
--   title       shown on the base sign
-- Rows 1 to 3 are the design table. After that each costs 10x more and adds
-- 1x, with a new title: one row per entry of TITLES (PLACEHOLDER names).

local Types = require(script.Parent.Parent.Types)

local COST_GROWTH = 10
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

local Rebirths: { [number]: Types.RebirthDef } = {
	{ cash = 1_000_000, incomeMult = 1.5, slots = 2 },
	{ cash = 10_000_000, incomeMult = 2, slots = 0, baseSkin = "Neon" },
	-- TODO: set creatureId once the exclusive creature exists in Config.Creatures.
	{ cash = 100_000_000, incomeMult = 3, slots = 0, creatureId = "" },
}

for _, title in TITLES do
	local last = Rebirths[#Rebirths]
	table.insert(Rebirths, {
		cash = last.cash * COST_GROWTH,
		incomeMult = last.incomeMult + MULT_STEP,
		slots = 0,
		title = title,
	})
end

return Rebirths
