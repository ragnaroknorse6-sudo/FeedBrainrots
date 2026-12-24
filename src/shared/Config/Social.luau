--!strict
-- Social hooks (step 6.6): group gift, friends, invites, titles and the panel.

local Types = require(script.Parent.Parent.Types)

return {
	Friends = {
		PerFriend = 0.1, -- extra cash for each friend in the server
		Max = 0.5,
		BoostAttribute = "FriendBoost", -- player attribute, 0 to Max
	},
	Group = {
		Id = 0, -- the Roblox group; 0 = not created yet, the gift is hidden
		Reward = {
			kind = "Creature",
			text = "Uncommon creature",
			rarity = "Uncommon",
		} :: Types.Reward,
		Rate = 0.5, -- ClaimGroupReward messages per second per player
		Burst = 2,
	},
	Titles = {
		Attribute = "Title", -- player attribute, shown over the head
		MasterThief = "Master Thief",
		Color = Color3.fromRGB(255, 90, 90),
	},
	NameTag = {
		Size = UDim2.fromOffset(160, 26),
		Height = 4.2, -- studs over the root part, above Roblox's own name
		MaxDistance = 90,
	},
	Bugs = {
		MaxLength = 300,
		MinLength = 10,
		Rate = 0.1, -- ReportBug messages per second per player
		Burst = 1,
	},
	Panel = {
		Title = "Friends",
		Size = UDim2.fromScale(0.42, 0.72),
		-- Shares of the content height: the buttons sit between the friend
		-- boost line and the bug box, each at most RowMax with its gap.
		RowsTop = 0.15,
		RowsHeight = 0.63,
		RowMax = 0.2,
		RowGap = 0.03,
		TextSize = 24,
		BoostText = "Friends here: +%d%% cash (+10%% each, up to +50%%)",
		InviteText = "Invite friends",
		JoinText = "Join group",
		ClaimText = "Claim group gift",
		NewsText = "What's new",
		BugHint = "Found a bug? Tell us here",
		BugButton = "Send",
	},
	Text = {
		NoGroup = "The group isn't open yet.",
		NotMember = "Join the group first, then claim!",
		Claimed = "You already got the group gift.",
		GroupGift = "Group gift: %s!",
		BugSent = "Thank you! Your report was sent.",
		BugShort = "Please write a bit more.",
		BugFailed = "Couldn't send that. Try again later.",
		CantInvite = "You can't invite friends right now.",
	},
}
