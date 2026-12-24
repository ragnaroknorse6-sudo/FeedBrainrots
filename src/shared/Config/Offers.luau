--!strict
-- Smart offers (step 5.4) and the Starter Pack popup (5.3g). A moment shows its
-- offer at most once per CooldownSeconds. kind: a Config.Monetization
-- consumable, a Config.Passes pass, or a Config.Catalog item (for Cash).

export type Offer = {
	kind: "Consumable" | "Pass" | "Item",
	id: string,
	title: string,
	text: string,
}

local Moments: { [string]: Offer } = {
	Robbed = {
		kind = "Consumable",
		id = "BaseLock",
		title = "You were robbed!",
		text = "Lock your base for 60 seconds, right now.",
	},
	PlotFull = {
		kind = "Pass",
		id = "ExtraSlots",
		title = "Your base is full!",
		text = "Get 5 more creature slots, forever.",
	},
	AuraEscaped = {
		kind = "Item",
		id = "SkyBow",
		title = "A rare bubble got away!",
		text = "The Sky Bow reaches higher bubbles.",
	},
	EventStart = {
		kind = "Consumable",
		id = "LuckyFood",
		title = "Event time!",
		text = "5 Lucky Tacos: 3x mutation chance.",
	},
	MissedLogin = {
		kind = "Consumable",
		id = "StreakSaver",
		title = "You missed a day!",
		text = "Get your login streak back.",
	},
	Starter = {
		kind = "Consumable",
		id = "StarterPack",
		title = "Starter Pack",
		text = "A Rare creature, 1 hour of 2x cash and 50 Tacos. One time only!",
	},
}

return {
	Moments = Moments,
	CooldownSeconds = 300,
	BoughtWindowSeconds = 900, -- a purchase this soon after an offer counts as converted
	MinPlaySeconds = 120, -- no offers to someone who just arrived
	AuraRange = 300, -- studs from the generator to count as having watched
	Starter = {
		AfterPlaySeconds = 120,
		WindowSeconds = 72 * 3600, -- from the first popup
		CheckSeconds = 10,
		UntilAttribute = "StarterUntil", -- player attribute, unix seconds
	},
	Card = {
		Position = UDim2.new(0.5, 0, 1, -148),
		Size = UDim2.fromOffset(380, 130),
		-- Just above the item bar on phones (Config.CompactHud).
		PhonePosition = UDim2.new(0.5, 0, 1, -72),
		PhoneSize = UDim2.fromOffset(360, 122),
		HiddenOffset = 340, -- px below its place
		SlideSeconds = 0.3,
		ShowSeconds = 15,
		DisplayOrder = 15, -- under open panels
		Color = Color3.fromRGB(84, 52, 139),
		BuyText = "R$ %d",
		CashText = "$%s",
		NoText = "No thanks",
		-- The small button that reopens the Starter Pack card.
	},
}
