--!strict
-- Rebirth job rules. Pure: the caller passes the chapters (one entry of
-- Config.RebirthJobs) and the saved progress, job id -> count.

local Types = require(script.Parent.Parent.Types)

type Chapters = { Types.RebirthChapter }
type Progress = { [string]: number }

local RebirthJobs = {}

function RebirthJobs.isDone(job: Types.RebirthJob, progress: Progress): boolean
	return (progress[job.id] or 0) >= job.target
end

-- The open chapter: the first with a job left. nil = every job is done.
function RebirthJobs.current(chapters: Chapters, progress: Progress): number?
	for index, chapter in chapters do
		for _, job in chapter.jobs do
			if not RebirthJobs.isDone(job, progress) then
				return index
			end
		end
	end
	return nil
end

-- Jobs done and jobs in all.
function RebirthJobs.count(chapters: Chapters, progress: Progress): (number, number)
	local done, total = 0, 0
	for _, chapter in chapters do
		for _, job in chapter.jobs do
			total += 1
			if RebirthJobs.isDone(job, progress) then
				done += 1
			end
		end
	end
	return done, total
end

-- Counts an event towards the open chapter. Returns whether anything changed
-- and the jobs it finished.
function RebirthJobs.apply(
	chapters: Chapters,
	progress: Progress,
	kind: Types.QuestType,
	amount: number,
	tag: string?
): (boolean, { Types.RebirthJob })
	local finished: { Types.RebirthJob } = {}
	local open = RebirthJobs.current(chapters, progress)
	if open == nil then
		return false, finished
	end
	local changed = false
	for _, job in chapters[open].jobs do
		if job.type ~= kind or (job.tag ~= nil and job.tag ~= tag) then
			continue
		end
		local before = progress[job.id] or 0
		local total = if kind == "Level" then math.max(before, amount) else before + amount
		total = math.min(total, job.target)
		if total > before then
			progress[job.id] = total
			changed = true
			if total >= job.target then
				table.insert(finished, job)
			end
		end
	end
	return changed, finished
end

return RebirthJobs
