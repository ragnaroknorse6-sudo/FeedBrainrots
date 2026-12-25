--!strict
-- Every tuning number in the game, one module per table (CLAUDE.md: no magic
-- numbers in services). Use it as Config.Foods, Config.Gameplay and so on.
--
-- Everything here is deep-frozen, so no code can change a value at runtime.
--
-- NOTE: this folder is replicated to clients, so they can read all of it.
-- Put nothing secret here (real combo recipes, code strings and admin ids
-- live server-side), and the server never trusts a value a client reports.

-- Freezes `value` and every table inside it, so nested data is read-only too.
local function deepFreeze<T>(value: T): T
	if typeof(value) == "table" and not table.isfrozen(value :: any) then
		for _, child in value :: any do
			deepFreeze(child)
		end
		table.freeze(value :: any)
	end
	return value
end

local Config = {
	HudPanels = require(script.HudPanels),
	Pictures = require(script.Pictures),
	PhotoCard = require(script.PhotoCard),
	ParkGames = require(script.ParkGames),
	Rarities = require(script.Rarities),
	Creatures = require(script.Creatures),
	Foods = require(script.Foods),
	Feed = require(script.Feed),
	Eat = require(script.Eat),
	FoodStand = require(script.FoodStand),
	Growth = require(script.Growth),
	Duel = require(script.Duel),
	Powers = require(script.Powers),
	LevelUp = require(script.LevelUp),
	XpBar = require(script.XpBar),
	Mutations = require(script.Mutations),
	MutationFx = require(script.MutationFx),
	Stages = require(script.Stages),
	StageFx = require(script.StageFx),
	Pop = require(script.Pop),
	Luck = require(script.Luck),
	Capsule = require(script.Capsule),
	Hatch = require(script.Hatch),
	Carry = require(script.Carry),
	Cart = require(script.Cart),
	Catalog = require(script.Catalog),
	Collection = require(script.Collection),
	Income = require(script.Income),
	Inventory = require(script.Inventory),
	Leaderboard = require(script.Leaderboard),
	Weapons = require(script.Weapons),
	GillOWatt = require(script.GillOWatt),
	SkyBow = require(script.SkyBow),
	Clench = require(script.Clench),
	Equip = require(script.Equip),
	Upgrades = require(script.Upgrades),
	Passes = require(script.Passes),
	Boosts = require(script.Boosts),
	Offers = require(script.Offers),
	Prices = require(script.Prices),
	Pricing = require(script.Pricing),
	Shop = require(script.Shop),
	Cosmetics = require(script.Cosmetics),
	Jetpack = require(script.Jetpack),
	Speed = require(script.Speed),
	Steal = require(script.Steal),
	Defence = require(script.Defence),
	Dash = require(script.Dash),
	Sprint = require(script.Sprint),
	Boss = require(script.Boss),
	Lock = require(script.Lock),
	LockShield = require(script.LockShield),
	Gems = require(script.Gems),
	Rebirths = require(script.Rebirths),
	RebirthFx = require(script.RebirthFx),
	RebirthJobs = require(script.RebirthJobs),
	Mastery = require(script.Mastery),
	Expeditions = require(script.Expeditions),
	Places = require(script.Places),
	Teams = require(script.Teams),
	Star = require(script.Star),
	Orders = require(script.Orders),
	Rush = require(script.Rush),
	Wanted = require(script.Wanted),
	Merchant = require(script.Merchant),
	Events = require(script.Events),
	Combos = require(script.Combos),
	Monetization = require(script.Monetization),
	LoginRewards = require(script.LoginRewards),
	Offline = require(script.Offline),
	Spin = require(script.Spin),
	Gifts = require(script.Gifts),
	Quests = require(script.Quests),
	Index = require(script.Index),
	CreatureCard = require(script.CreatureCard),
	Codes = require(script.Codes),
	Admin = require(script.Admin),
	Webhook = require(script.Webhook),
	RarityGlow = require(script.RarityGlow),
	Loading = require(script.Loading),
	Social = require(script.Social),
	Tutorial = require(script.Tutorial),
	UpdateLog = require(script.UpdateLog),
	Settings = require(script.Settings),
	Sounds = require(script.Sounds),
	SoundVolumes = require(script.SoundVolumes),
	Gameplay = require(script.Gameplay),
	Bubbles = require(script.Bubbles),
	BubbleSkins = require(script.BubbleSkins),
	CreatureAnimations = require(script.CreatureAnimations),
	World = require(script.World),
	Drop = require(script.Drop),
	Plot = require(script.Plot),
	PondWater = require(script.PondWater),
	Waterpark = require(script.Waterpark),
	ArchedBridge = require(script.ArchedBridge),
	Scenery = require(script.Scenery),
	CompactHud = require(script.CompactHud),
	Tumble = require(script.Tumble),
	Hud = require(script.Hud),
	Map = require(script.Map),
	UiFx = require(script.UiFx),
	UiTheme = require(script.UiTheme),
	UiAssets = require(script.UiAssets),
}

return deepFreeze(Config)
