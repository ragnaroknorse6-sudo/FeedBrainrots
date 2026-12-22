--!strict
-- Free Gems (step E1): what each source pays and how the pay changes with the
-- player's total play time. New players get a generous "hook" phase, which
-- then fades to a small trickle, so Gems stay worth buying with Robux.
--
-- Pay = base x time multiplier (and sometimes a surprise multiplier).
-- Time multiplier by hours played:
--   0 .. HookHours            HookMult
--   HookHours .. FadeHours    falls in a line from HookMult to MidMult
--   FadeHours .. FloorHours   falls in a line from MidMult to FloorMult
--   after FloorHours          FloorMult

return {
	-- Base Gems per event. "PerTier" is multiplied by the rarity order (Common = 1).
	SellPerTier = 1, -- selling a creature
	RebirthBase = 25, -- 2.13, not wired yet
	IndexRowPerTier = 20, -- completing an index rarity row (4.4), not wired yet
	LoginBase = 5, -- login calendar claim, plus the reward day (1 to 7)
	QuestDaily = 5, -- claiming a daily quest
	QuestWeekly = 15, -- claiming a weekly quest

	HookHours = 24,
	HookMult = 3,
	FadeHours = 72,
	MidMult = 1,
	FloorHours = 336, -- 14 days
	FloorMult = 0.25,

	-- A surprise bonus on a grant, only while the player is in the hook phase.
	SurpriseChance = 0.1,
	SurpriseMin = 2,
	SurpriseMax = 5,

	-- Most Gems selling can pay in any rolling SellCapWindowSeconds. This is
	-- the hook-phase cap; later it shrinks with the same time curve as the pay.
	-- Sales over the cap still pay Cash. The ledger lives in memory, so a
	-- rejoin starts it again.
	SellCapPerWindow = 60,
	SellCapWindowSeconds = 3600,

	PlaytimeTickSeconds = 10, -- how often play time is added to the save
}
