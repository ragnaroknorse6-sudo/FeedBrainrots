--!strict
-- Player plots (steps W4, W5): the slot layout, the 60x60 fit and the dissolve.
-- Positions are relative to the template's pivot, before Scale is applied. The
-- template's front (gate, sign) is -Z.

return {
	TemplateName = "BaseTemplate", -- in ServerStorage

	-- Shrinks the template so its sign stays inside the 60x60 socket.
	Scale = 0.97,

	-- 30 slots: 5 rows, and 3 columns on each side of a clear middle aisle
	-- (launch pad and gate). Slots fill row by row from the back, in mirrored
	-- pairs from the aisle outwards, so each upgrade adds one pair.
	SlotColumnsX = { 11, 18, 25 }, -- mirrored to -X
	SlotRowsZ = { 24, 16.5, 9, 1.5, -6 }, -- back to front
	SlotHeight = 1, -- a pad's centre

	SpawnHeight = 3.5, -- HumanoidRootPart above the SpawnPoint
	StreamTimeoutSeconds = 5, -- wait for a plot to stream in before spawning there

	DissolveSeconds = 1.2,

	DebugDummyName = "Test Player", -- Studio fill commands
}
