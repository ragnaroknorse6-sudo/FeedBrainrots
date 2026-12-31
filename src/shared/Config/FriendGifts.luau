--!strict
-- Giving your own things to a friend in the same server (FriendGiftService).
-- The playtime gifts are Config.Gifts.

return {
	-- Config.Catalog categories that can be given. The others are upgrades of the
	-- base or the player (speed, lock, carry, pierce, incubators, cart), not items.
	Categories = {
		Weapon = true,
		Trail = true,
		Skin = true,
		Jetpack = true,
	} :: { [string]: boolean },
	MaxFood = 100, -- of one food in one gift
	Rate = 1, -- SendGift messages per second per player
	Burst = 3,
	SaveSeconds = 5, -- both players are saved this long after a gift
	-- Studio only: test players are not Roblox friends and have no policy.
	AnyoneInStudio = true,

	Text = {
		Sent = "You gave %s to %s!",
		Received = "%s gave you %s!",
		NotHere = "Your friend isn't in this server.",
		NotFriend = "You can only give to friends. Just added them? Rejoin first.",
		Loading = "Still loading. Try again in a moment.",
		NotAllowed = "Gifts aren't available for one of you.",
		NotYours = "You don't have that any more.",
		Busy = "That creature is busy right now.",
		Rebirthed = "They had that creature before their rebirth, so it can't go back.",
		StealRebirthed = "You had that creature before your rebirth, so it can't come back.",
		CreaturesFull = "Their base and stash are full.",
		CapsulesFull = "Their capsule bag is full.",
		FoodFull = "They can't hold that much of it.",
		AlreadyOwned = "They already have that.",
		Capsule = "a mystery capsule",
		Food = "%d %s",
	},

	Panel = {
		OpenText = "Give a gift", -- the Friends window's button
		Title = "Give a gift",
		Size = UDim2.fromScale(0.56, 0.76),
		ToText = "To: %s",
		NextText = "To: %s (tap to change)",
		AmountText = "Food amount: %s",
		AllText = "All",
		Amounts = { 1, 5, 25, 0 }, -- food in one gift; 0 = all of it
		TopHeight = 56, -- px, the friend and amount buttons
		TopGap = 8,
		RowHeight = 72,
		RowGap = 8,
		PictureSize = 56,
		EggSize = 46, -- px
		IconScale = 0.8, -- of the picture's tile
		ButtonWidth = 116,
		ButtonInset = 16, -- px, the row's height left free around its button
		NameSize = 20,
		InfoSize = 16,
		ScrollBar = 5,
		GiveText = "Give",
		ConfirmText = "Sure?",
		CreatureInfo = "Creature   Lv %d",
		StashInfo = "Creature   Lv %d   In the stash",
		CapsuleName = "Mystery capsule",
		CapsuleInfo = "Capsule",
		FoodInfo = "Food   You have %d",
		LookingText = "Looking for your friends...",
		NoFriendsText = "None of your friends are in this server. Invite one!",
		NothingText = "You have nothing to give yet.",
	},
}
