--!strict
-- Unit tests for RebirthJobs. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local RebirthJobs = require(script.Parent.RebirthJobs)
local Types = require(script.Parent.Parent.Types)

local REWARD: Types.Reward = { kind = "Spins", text = "", count = 1 }

local CHAPTERS: { Types.RebirthChapter } = {
	{
		name = "ONE",
		reward = REWARD,
		jobs = {
			{ id = "a", type = "Pop", target = 3, text = "" },
			{ id = "b", type = "Visit", target = 1, tag = "Hub", text = "" },
		},
	},
	{
		name = "TWO",
		reward = REWARD,
		jobs = { { id = "c", type = "Level", target = 5, text = "" } },
	},
}

return function(t: any)
	local expect = t.expect

	t.test("only the open chapter counts, and finishing it opens the next", function()
		local progress: { [string]: number } = {}
		expect.falsy(RebirthJobs.apply(CHAPTERS, progress, "Level", 9, nil))
		expect.falsy(RebirthJobs.apply(CHAPTERS, progress, "Visit", 1, "Lair1"))
		local changed, finished = RebirthJobs.apply(CHAPTERS, progress, "Pop", 5, "Common")
		expect.truthy(changed)
		expect.equal(#finished, 1)
		expect.equal(progress.a, 3)
		expect.equal(RebirthJobs.current(CHAPTERS, progress), 1)
		RebirthJobs.apply(CHAPTERS, progress, "Visit", 1, "Hub")
		expect.equal(RebirthJobs.current(CHAPTERS, progress), 2)
		local done, total = RebirthJobs.count(CHAPTERS, progress)
		expect.equal(done, 2)
		expect.equal(total, 3)
	end)

	t.test("a Level job wants one creature at the level, not a sum", function()
		local progress: { [string]: number } = { a = 3, b = 1 }
		RebirthJobs.apply(CHAPTERS, progress, "Level", 3, nil)
		RebirthJobs.apply(CHAPTERS, progress, "Level", 4, nil)
		expect.equal(progress.c, 4)
		RebirthJobs.apply(CHAPTERS, progress, "Level", 5, nil)
		expect.equal(RebirthJobs.current(CHAPTERS, progress), nil)
	end)

	t.test("Config.RebirthJobs has a valid list for every rebirth", function()
		expect.equal(#Config.RebirthJobs, #Config.Rebirths)
		for _, chapters in Config.RebirthJobs do
			local seen: { [string]: boolean } = {}
			for _, chapter in chapters do
				expect.truthy(chapter.reward.text ~= "")
				expect.truthy(#chapter.jobs <= Config.RebirthFx.Panel.MaxJobs)
				for _, job in chapter.jobs do
					expect.falsy(seen[job.id])
					seen[job.id] = true
					expect.truthy(job.target >= 1)
					expect.falsy(string.find(job.text, "%%d"))
					if job.type == "Visit" then
						expect.truthy(Config.Places[job.tag :: string])
					elseif job.type == "Level" then
						expect.truthy(job.target <= #Config.Growth)
					elseif job.type == "Pop" and job.tag then
						expect.truthy(Config.Rarities[job.tag :: any])
					end
				end
			end
		end
	end)
end
