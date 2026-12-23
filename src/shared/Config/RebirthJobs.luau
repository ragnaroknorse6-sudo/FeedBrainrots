--!strict
-- The jobs before each rebirth, on top of its cash (Config.Rebirths). They come
-- in chapters: only the open chapter counts, and finishing it opens the next.
-- Tuned for a first rebirth in about an hour of play (simulated: $5M takes 40
-- to 48 minutes, and the jobs add the trips). Later rebirths ask for more.
--
-- Every job can be done alone on an empty server: no steals, boss or luck-only
-- jobs. No bought foods either until the island that sells them exists.
-- Each chapter pays a small reward by itself; the last one pays a free spin.
-- Progress is saved by job id, so keep an id's meaning when tuning.

local Places = require(script.Parent.Places)
local Types = require(script.Parent.Parent.Types)

local REBIRTHS = 10 -- lists made; one per row of Config.Rebirths
local COUNT_GROWTH = 0.4 -- each rebirth asks this share of the first list more
local SPEED_GROWTH = 1.6 -- and this many times more Speed Points
local MAX_LEVEL = 8
local REWARD_MINUTES = 3 -- of the player's income, per chapter
local REWARD_MIN_CASH = 250 -- at least this much
local LAST_SPINS = 1 -- the last chapter's free spins

local function build(rebirth: number): { Types.RebirthChapter }
	local later = rebirth - 1
	local chapters: { Types.RebirthChapter } = {}

	local function more(count: number): number
		return math.floor(count * (1 + COUNT_GROWTH * later) + 0.5)
	end
	local function chapter(name: string)
		table.insert(chapters, {
			name = name,
			jobs = {},
			reward = {
				kind = "Income",
				text = `{REWARD_MINUTES} min of income`,
				minutes = REWARD_MINUTES,
				minCash = REWARD_MIN_CASH,
			},
		})
	end
	local function job(kind: Types.QuestType, target: number, text: string, tag: string?)
		table.insert(chapters[#chapters].jobs, {
			id = `{#chapters}{kind}{tag or ""}`,
			type = kind,
			target = target,
			tag = tag,
			text = string.gsub(text, "%%d", tostring(target)),
		})
	end
	local function visit(placeId: string)
		job("Visit", 1, `Go to {Places[placeId].name}`, placeId)
	end

	chapter("GET TO WORK")
	job("Pop", more(8), "Pop %d bubbles")
	job("Deliver", more(5), "Bring %d capsules to your base")
	job("Hatch", more(3), "Hatch %d eggs")
	job("Collect", more(5), "Collect your cash %d times")
	visit("SpinWheel")

	chapter("GET FAST")
	local points = math.floor(200 * SPEED_GROWTH ^ later + 0.5)
	job("SpeedPoints", points, "Earn %d Speed Points on a treadmill")
	job("Feed", more(30), "Feed your creatures %d times")
	job("LevelUp", more(5), "Level up creatures %d times")
	visit("Lair1")
	if rebirth >= 2 then
		visit("Waterpark")
	end

	chapter("SEE THE SKY")
	visit("Arena1")
	visit("Arena2")
	visit("Arena3")
	job("Pop", more(3), "Pop %d Uncommon bubbles", "Uncommon")
	job("Deliver", more(6), "Bring %d more capsules to your base")

	chapter("GROW BIG")
	job("Level", math.min(4 + rebirth, MAX_LEVEL), "Grow a creature to level %d")
	job("Hatch", more(8), "Hatch %d more eggs")
	job("Collect", more(10), "Collect your cash %d more times")
	visit("Lair2")
	visit("Lair3")

	if rebirth >= 2 then
		chapter("RARE HUNTER")
		job("Pop", more(2), "Pop %d Rare bubbles", "Rare")
		job("Feed", more(40), "Feed your creatures %d more times")
		job("Deliver", more(5), "Bring %d more capsules to your base")
		visit("SpinWheel")
	end
	chapters[#chapters].reward = { kind = "Spins", text = "1 free spin", count = LAST_SPINS }
	return chapters
end

local RebirthJobs: { { Types.RebirthChapter } } = {}
for rebirth = 1, REBIRTHS do
	RebirthJobs[rebirth] = build(rebirth)
end

return RebirthJobs
