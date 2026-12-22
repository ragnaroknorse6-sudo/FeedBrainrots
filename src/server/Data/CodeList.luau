--!strict
-- The codes players can redeem (step 4.7b). Server-only on purpose: clients can
-- read everything in Config. Write codes in capitals; players may type any case.
-- expiresAt: unix seconds, or leave it out for no end. Never reuse an old code:
-- players who redeemed it can't redeem it again.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Codes = require(ReplicatedStorage.Shared.Math.Codes)

local CodeList: { [string]: Codes.Code } = {
	WELCOME = { reward = { kind = "Gems", text = "25 Gems", count = 25 } },
	-- The like reward (6.6c), shown on the loading screen.
	[Config.Loading.LikeCode] = {
		reward = { kind = "Food", text = "15 Tacos", foodId = "Taco", count = 15 },
	},
	TACOTIME = {
		reward = { kind = "Food", text = "10 Tacos", foodId = "Taco", count = 10 },
	},
}

return CodeList
