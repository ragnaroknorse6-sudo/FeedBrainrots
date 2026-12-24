--!strict
-- Raid defences (step X2): the free Foam Hammer, Goo Traps and Decoy
-- Creatures bought with Tear Tokens, and the Revenge Mark. Server:
-- DefenceService. Client: DefenceController. All numbers are placeholders to
-- tune; model ids are 0 until the art exists (plain parts are used).

return {
	-- Tear Tokens: earned when a thief gets away with one of your creatures.
	TokensPerRobbed = 3,
	TokensAttribute = "TearTokens", -- on the player, replicated

	-- Foam Hammer: free for everyone. Knocks back, never damages. A hit on a
	-- thief carrying a creature sends that creature home.
	Hammer = {
		ToolName = "Foam Hammer",
		BackpackSeconds = 20, -- longest wait for a new player's Backpack
		ToolAttribute = "FoamHammer", -- marks the Tool
		ModelId = 0, -- placeholder: a foam block handle
		HandleSize = Vector3.new(1, 1, 4),
		HandleColor = Color3.fromRGB(255, 120, 200),
		Cooldown = 1.2, -- seconds between swings
		Range = 10, -- studs from the swinger's root
		ConeDot = 0.35, -- targets must be in front (dot of look and direction)
		KnockbackSpeed = 70, -- studs per second, sideways
		KnockbackUp = 35, -- studs per second, upward
		SpeedExemptSeconds = 1.5, -- the speed check allows BurstSpeed this long
		-- Who a swing can push: thieves carrying a creature anywhere, anyone
		-- standing in the swinger's own plot, and rivals (Knock below).
	},

	-- Knocking rivals during the bubble race, with the hammer: players taking
	-- capsules home, and anyone near a bubble machine. What falls is anyone's.
	-- Never in the target's own plot, and new players (Config.Steal's
	-- NewPlayerProtectSeconds) can neither knock nor be knocked.
	Knock = {
		MachineRadius = 300, -- studs around a bubble machine where empty hands count too
		ImmuneSeconds = 4, -- after a knock, before the next one
		CartSpillShare = 0.34, -- of a cart's load falls out, at least one capsule
		VictimWaitSeconds = 2, -- before the one knocked can pick it up again
		SpillProbe = 30, -- studs down to the ground under a cart
		HitText = "You knocked %s's capsule loose! Grab it!",
		LostText = "%s bonked you! Your capsule fell. Grab it back!",
		NewText = "New players can't knock others yet.",
		SafeText = "%s is new here and can't be knocked yet.",
	},

	-- Goo Trap: placed at your feet in your own plot. A non-owner who steps in
	-- is stuck for StickSeconds; the trap is used up.
	Trap = {
		Cost = 2, -- Tear Tokens
		MaxPerPlot = 3,
		StickSeconds = 3,
		LifeSeconds = 600, -- removed after this if nobody steps in
		ModelId = 0, -- placeholder: a green disc
		Size = Vector3.new(6, 0.4, 6),
		Color = Color3.fromRGB(80, 220, 60),
		Transparency = 0.25,
		TouchRadius = 3.5, -- studs from the centre (flat)
		TouchHeight = 5,
		StuckAttribute = "GooStuckUntil", -- on the character, server time
	},

	-- Decoy Creature: a fake copy of your rarest creature that walks your base. A
	-- thief who steals it gets stuck in goo instead and is told it was a decoy.
	Decoy = {
		Cost = 4, -- Tear Tokens
		MaxPerPlot = 2,
		LifeSeconds = 900,
		PlacedText = "Decoy placed! It looks just like your rarest creature.",
	},

	-- Revenge Mark: after a successful raid the thief is marked for
	-- MarkSeconds. The victim runs SpeedBoost faster near the thief and gets
	-- one free steal-back from the thief's plot (cooldowns, lock and new-player
	-- protection ignored).
	Revenge = {
		MarkSeconds = 600,
		SpeedBoost = 1.15,
		BoostRange = 120, -- studs: the boost is "against the thief"
		BoostAttribute = "RevengeBoost", -- on the victim's character: factor
		MarkAttribute = "RevengeMarkUntil", -- on the thief's character: server time
		RightPrefix = "RevengeOn_", -- on the victim (player) + thief UserId: server time, so the client shows the prompt
		BillboardText = "REVENGE TARGET",
		BillboardColor = Color3.fromRGB(255, 70, 70),
		BillboardSize = UDim2.fromOffset(160, 36),
		BillboardOffset = Vector3.new(0, 3.5, 0),
	},

	-- How often traps, the revenge boost and mark expiry are checked.
	CheckSeconds = 0.2,

	-- DefenceAction messages per player.
	Rate = 2,
	Burst = 4,

	-- The client's Defend window.
	Ui = {
		Title = "Defend",
		PanelSize = UDim2.fromScale(0.5, 0.62),
		TokensText = "You have %d Tear Tokens",
		PlaceText = "Place (%d)",
		TrapName = "Goo Trap",
		TrapText = "Sticks a raider in place. Goes down at your feet.",
		DecoyName = "Decoy",
		DecoyText = "A fake creature that fools raiders.",
	},
}
