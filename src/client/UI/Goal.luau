--!strict
-- What the goal pill at the top could show. Any controller sets its own line;
-- GoalController shows the first of Config.Hud.Goal.Priority that is set.
--
--   Goal.set("Wave", { icon = "bub", text = "Bubbles in 5", progress = 0.5 })
--   Goal.set("Wave", nil)

export type Goal = {
	icon: string,
	text: string,
	progress: number?, -- 0 to 1, a thin bar
	done: boolean?, -- something to collect: the pill turns green
	onClick: (() -> ())?,
}

local Goal = {}

local goals: { [string]: Goal } = {}

function Goal.set(key: string, goal: Goal?)
	goals[key] = goal :: any
end

function Goal.first(priority: { string }, allowed: (key: string) -> boolean): (Goal?, string?)
	for _, key in priority do
		local goal = goals[key]
		if goal and allowed(key) then
			return goal, key
		end
	end
	return nil, nil
end

return Goal
