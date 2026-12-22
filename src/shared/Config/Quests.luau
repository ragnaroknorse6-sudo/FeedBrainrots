--!strict
-- Daily and weekly quests (step 6.5a): the pools, how many are rolled, and the
-- panel look. A finished quest also pays Gems (Config.Gems.QuestDaily and
-- QuestWeekly).
--
-- `type` is what the server counts (server/Services/QuestEvents). `tag` narrows
-- it: a rarity for Pop, a food for Feed. A Level quest wants one creature to
-- reach level `target`; every other type adds up to `target`.
-- Ids are saved in profiles. A saved id that is gone from here is rerolled.

local Types = require(script.Parent.Parent.Types)

local function income(minutes: number, minCash: number): Types.Reward
	return {
		kind = "Income",
		text = `{minutes} min of income`,
		minutes = minutes,
		minCash = minCash,
	}
end

local function food(foodId: Types.FoodId, count: number, text: string): Types.Reward
	return { kind = "Food", text = text, foodId = foodId, count = count }
end

local function spins(count: number): Types.Reward
	return {
		kind = "Spins",
		text = if count == 1 then "1 free spin" else `{count} free spins`,
		count = count,
	}
end

local function quest(
	id: string,
	kind: Types.QuestType,
	target: number,
	text: string,
	reward: Types.Reward,
	tag: string?
): Types.QuestDef
	return { id = id, type = kind, target = target, text = text, reward = reward, tag = tag }
end

local Daily: { Types.QuestDef } = {
	quest("Pop10", "Pop", 10, "Pop 10 bubbles", income(5, 250)),
	quest("Pop20", "Pop", 20, "Pop 20 bubbles", income(8, 400)),
	quest("Pop40", "Pop", 40, "Pop 40 bubbles", spins(1)),
	quest("PopRare3", "Pop", 3, "Pop 3 Rare bubbles", income(8, 400), "Rare"),
	quest("PopEpic1", "Pop", 1, "Pop an Epic bubble", spins(1), "Epic"),
	quest("Feed20", "Feed", 20, "Feed your creatures 20 times", food("Taco", 3, "3 Tacos")),
	quest("Feed50", "Feed", 50, "Feed your creatures 50 times", food("Taco", 8, "8 Tacos")),
	quest("FeedTaco5", "Feed", 5, "Feed 5 Tacos", income(5, 600), "Taco"),
	quest("FeedIce3", "Feed", 3, "Feed 3 Ice Creams", income(10, 3_500), "IceCream"),
	quest("LevelUp3", "LevelUp", 3, "Level up creatures 3 times", food("Taco", 5, "5 Tacos")),
	quest("LevelUp8", "LevelUp", 8, "Level up creatures 8 times", spins(1)),
	quest("Level5", "Level", 5, "Grow a creature to level 5", income(8, 500)),
	quest("Hatch2", "Hatch", 2, "Hatch 2 eggs", income(5, 250)),
	quest("Hatch5", "Hatch", 5, "Hatch 5 eggs", food("IceCream", 2, "2 Ice Creams")),
	quest("Deliver5", "Deliver", 5, "Bring 5 capsules to your base", income(6, 300)),
	quest("Collect20", "Collect", 20, "Collect your cash 20 times", food("Taco", 3, "3 Tacos")),
	quest("Speed100", "SpeedPoints", 100, "Earn 100 Speed Points", income(5, 250)),
	quest("Play20", "Play", 20, "Play for 20 minutes", income(5, 250)),
	quest("Play45", "Play", 45, "Play for 45 minutes", spins(1)),
	quest("Steal1", "Steal", 1, "Steal a creature", income(10, 500)),
}

local Weekly: { Types.QuestDef } = {
	quest("WPop150", "Pop", 150, "Pop 150 bubbles", spins(3)),
	quest("WPopLegendary", "Pop", 1, "Pop a Legendary bubble", spins(3), "Legendary"),
	quest("WFeed300", "Feed", 300, "Feed 300 times", food("HotSauce", 2, "2 Hot Sauces")),
	quest("WLevel8", "Level", 8, "Grow a creature to level 8", income(30, 2_500)),
	quest("WHatch20", "Hatch", 20, "Hatch 20 eggs", {
		kind = "Creature",
		text = "Epic creature",
		rarity = "Epic",
	}),
	quest("WSteal3", "Steal", 3, "Steal 3 creatures", income(45, 4_000)),
	quest("WDefend5", "Defend", 5, "Stop 5 thieves", income(45, 4_000)),
	quest("WBoss100", "BossHit", 100, "Hit the boss 100 times", spins(3)),
	quest("WPlay300", "Play", 300, "Play for 5 hours", {
		kind = "Boost",
		text = "1 hour of 2x cash",
		minutes = 60,
		boost = "DoubleCash",
	}),
	quest("WSpin5", "Spin", 5, "Spin the wheel 5 times", income(30, 2_500)),
}

return {
	Daily = Daily,
	Weekly = Weekly,
	DailyCount = 3, -- quests a player has at once; never two of one type
	WeeklyCount = 3,
	TickSeconds = 60, -- counts one minute of play and looks for a new UTC day
	Rate = 2, -- ClaimQuest messages per second per player
	Burst = 6,

	Panel = {
		ButtonPosition = UDim2.new(0, 140, 0.4, 188), -- under the Spin button
		ButtonSize = UDim2.fromOffset(120, 52),
		ButtonText = "Quests",
		ButtonReadyText = "Quests (%d)", -- rewards to claim
		ButtonColor = "Blue", -- Config.UiTheme.Colors keys
		ReadyColor = "Green",
		HudOrder = 3,

		Title = "QUESTS",
		Size = UDim2.fromScale(0.64, 0.88),
		DailyTitle = "DAILY: new in %s",
		WeeklyTitle = "WEEKLY: new in %s",
		HeaderHeight = 0.08, -- shares of the panel's height
		RowGap = 0.02,
		ColumnGap = 0.02, -- share of its width
		CardColor = Color3.fromRGB(255, 225, 170),
		CardReadyColor = Color3.fromRGB(255, 240, 140),
		CardClaimedColor = Color3.fromRGB(170, 225, 150),
		BarBackColor = Color3.fromRGB(120, 100, 85),
		BarColor = Color3.fromRGB(88, 204, 72),
		RewardColor = Color3.fromRGB(150, 80, 20),
		TextSize = 22,
		RewardText = "%s + Gems",
		ClaimText = "CLAIM",
		ClaimedText = "DONE",
	},
}
