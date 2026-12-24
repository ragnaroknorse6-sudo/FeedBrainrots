--!strict
-- Eating a held food yourself (throwing it feeds a creature; this feeds you).
-- The speed boost is Config.Speed.Boosts, started by any use of the food.

return {
	-- Only these foods can be eaten. `energy` refills the jetpack: 0..1 of a
	-- full tank. PLACEHOLDER 0 (off) until the user sets it.
	Foods = {
		Taco = { energy = 0 },
	} :: { [string]: { energy: number } },

	-- The eat takes this long; the food is used at the end. Also the cooldown.
	Seconds = 1.4,
	Rate = 2,
	Burst = 2,
	Attribute = "EatingFrom", -- on the character, server time the bite started

	Input = { KeyCode = Enum.KeyCode.F, GamepadKeyCode = Enum.KeyCode.ButtonB },

	Hud = {
		Hint = "F: eat",
		ButtonPosition = UDim2.new(1, -370, 1, -160),
		HintSize = UDim2.fromOffset(230, 30),
		HintTextSize = 15,
		HintAbove = 34, -- px over the item bar
		ButtonScale = 0.11,
		DisplayOrder = 3,
	},

	-- Arm and crumbs, drawn on every client.
	Pose = {
		Shoulder = math.rad(0), -- extra swing forward
		ShoulderInward = math.rad(-50), -- swings the arm across to the face
		Elbow = math.rad(40), -- hand to the mouth
		RaiseSeconds = 0.3,
		Bites = 3,
		BiteNod = math.rad(12),
	},
	Crumbs = { PerBite = 8, Color = Color3.fromRGB(245, 195, 70), Size = 0.16 },
}
