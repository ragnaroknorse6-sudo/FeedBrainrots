--!strict
-- Code redeeming (step 4.7b): limits and wording. Clients can read this file,
-- so the real codes and their rewards are in src/server/Data/CodeList.

return {
	MaxLength = 24, -- characters
	Rate = 0.5, -- RedeemCode messages per second per player, against guessing
	Burst = 4,
	Text = {
		Redeemed = "Code redeemed: %s!", -- reward
		Unknown = "That code doesn't work.",
		Expired = "That code has expired.",
		Used = "You already used that code.",
	},
}
