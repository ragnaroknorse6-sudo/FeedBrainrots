--!strict
-- Reads a duel arena's markers: where fighters, creatures and watchers stand,
-- the slides, the screen and the area that locks (docs/DUEL_PLAN.md, DU3).
-- An arena is a Model tagged Config.Duel.Island.Tag; its markers are invisible
-- parts named by assets/duel_arena/scene.py. A marker's LookVector is the way
-- to face. Creature and podium spots run 1 to 3 per side.
--
--   local island, missing = DuelIsland.read(model) -- nil and the names if any is gone
--   island.sides.Blue.podium[1].CFrame

local CollectionService = game:GetService("CollectionService")

local Config = require(script.Parent.Parent.Config)

local ISLAND = Config.Duel.Island
local COUNT = ISLAND.Count

export type SideId = "Blue" | "Red"
export type Side = {
	podium: { BasePart },
	creatures: { BasePart },
	slides: { { start: BasePart, finish: BasePart } }, -- open, then tube
}
export type Island = {
	model: Model,
	floor: BasePart, -- the middle of the battle floor
	entrance: BasePart, -- where visitors are put
	lockZone: BasePart, -- its box is the area that locks during a match
	screen: BasePart,
	sides: { [SideId]: Side },
	spectators: { BasePart },
	pads: { BasePart }, -- the round pads on the floor, for effects
	cannons: { BasePart },
}

local DuelIsland = {}

function DuelIsland.read(model: Model): (Island?, { string })
	local folder = model:FindFirstChild(ISLAND.Markers)
	local missing: { string } = {}

	local function get(name: string): BasePart
		local part = folder and folder:FindFirstChild(name)
		if part == nil or not part:IsA("BasePart") then
			table.insert(missing, name)
			return nil :: any -- never returned: a missing marker fails the read
		end
		return part
	end
	local function row(prefix: string, count: number): { BasePart }
		local list = {}
		for i = 1, count do
			table.insert(list, get(prefix .. i))
		end
		return list
	end
	local function side(tag: string): Side
		local slides = {}
		for _, kind in { "OPEN", "TUBE" } do
			local name = `DUEL_SLIDE_{tag}_{kind}_`
			table.insert(slides, { start = get(name .. "START"), finish = get(name .. "END") })
		end
		return {
			podium = row(`DUEL_PODIUM_{tag}_`, COUNT.PerSide),
			creatures = row(`DUEL_PET_{tag}_`, COUNT.PerSide),
			slides = slides,
		}
	end

	local island: Island = {
		model = model,
		floor = get("DUEL_FLOOR_CENTRE"),
		entrance = get("DUEL_ENTRANCE"),
		lockZone = get("DUEL_LOCK_ZONE"),
		screen = get("DUEL_SCREEN"),
		sides = { Blue = side("BLUE"), Red = side("RED") },
		spectators = row("DUEL_SPECTATOR_", COUNT.Spectators),
		pads = row("DUEL_PAD_", COUNT.Pads),
		cannons = row("DUEL_CANNON_", COUNT.Cannons),
	}
	return if #missing == 0 then island else nil, missing
end

-- Every arena in the world, complete or not.
function DuelIsland.models(): { Model }
	local list = {}
	for _, item in CollectionService:GetTagged(ISLAND.Tag) do
		if item:IsA("Model") and item:IsDescendantOf(workspace) then
			table.insert(list, item)
		end
	end
	return list
end

return DuelIsland
