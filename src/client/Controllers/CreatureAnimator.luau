--!strict
-- Plays rigged creature animations from the model's state (client only).
--
-- A model takes part when it is tagged and has an AnimationSet attribute
-- (Config.CreatureAnimations). The server changes its state with
-- shared/CreatureAnimState; each client plays the clips locally. A clip whose
-- id is still a placeholder is skipped, so effects work before uploading.

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local Types = require(ReplicatedStorage.Shared.Types)
local CreatureEffects = require(script.Parent.Parent.Creatures.CreatureEffects)

local ANIMATIONS = Config.CreatureAnimations

type Actor = {
	model: Model,
	set: Types.AnimationSet,
	trove: Trove.Trove,
	tracks: { [string]: AnimationTrack }, -- only clips with a real id
	effects: CreatureEffects.Effects,
	current: AnimationTrack?,
	stopped: RBXScriptConnection?, -- waiting for a one-shot clip to end
	state: string,
	stamp: number,
	move: AnimationTrack?, -- a one-off on top of the state (perform)
	moveId: number,
}

local CreatureAnimator = {}

local actors: { [Model]: Actor } = {}
local heartbeat: RBXScriptConnection? = nil

local function getAnimator(model: Model, trove: Trove.Trove): Animator
	local controller: Instance? = model:FindFirstChildOfClass("Humanoid")
		or model:FindFirstChildOfClass("AnimationController")
	if controller == nil then
		local created = Instance.new("AnimationController")
		created.Parent = model
		trove:Add(created)
		controller = created
	end
	local parent = controller :: Instance
	local animator = parent:FindFirstChildOfClass("Animator")
	if animator == nil then
		local created = Instance.new("Animator")
		created.Parent = parent
		animator = created
	end
	return animator :: Animator
end

-- `fight`: the arena's clips, which a creature at home never needs.
local function loadTracks(actor: Actor, fight: boolean)
	local animator = getAnimator(actor.model, actor.trove)
	for name, clip in actor.set.clips do
		local isFight = string.sub(name, 1, #ANIMATIONS.FightPrefix) == ANIMATIONS.FightPrefix
		if clip.animationId == ANIMATIONS.MissingId or isFight ~= fight or actor.tracks[name] then
			continue
		end
		local animation = Instance.new("Animation")
		animation.AnimationId = clip.animationId
		local ok, result = pcall(animator.LoadAnimation, animator, animation)
		animation:Destroy()
		if not ok then
			warn(`[CreatureAnimator] {name} failed to load: {result}`)
			continue
		end
		local track = result :: AnimationTrack
		track.Looped = clip.looped
		track.Priority = clip.priority
		actor.tracks[name] = track
		actor.trove:Add(function()
			track:Stop(0)
			track:Destroy()
		end)
	end
end

local function stopCurrent(actor: Actor)
	if actor.stopped then
		actor.stopped:Disconnect()
		actor.stopped = nil
	end
	if actor.current then
		actor.current:Stop(ANIMATIONS.FadeTime)
		actor.current = nil
	end
end

-- Plays sequence[index], then the rest of the sequence, then the default state.
local function playFrom(actor: Actor, sequence: { string }, index: number)
	stopCurrent(actor)
	local name = sequence[index]
	local clip = if name then actor.set.clips[name] else nil
	if clip == nil then
		-- Past the end of a one-shot sequence: settle into the default state.
		local fallback = actor.set.states[ANIMATIONS.DefaultState]
		if fallback and sequence ~= fallback then
			playFrom(actor, fallback, 1)
		end
		return
	end

	CreatureEffects.onClip(actor.effects, actor.set, name)
	local track = actor.tracks[name]
	if track == nil then
		-- No upload yet: a looped clip holds, a one-shot moves straight on.
		if not clip.looped then
			playFrom(actor, sequence, index + 1)
		end
		return
	end

	actor.current = track
	track:Play(ANIMATIONS.FadeTime, 1, clip.speed)
	if not clip.looped then
		actor.stopped = track.Stopped:Once(function()
			actor.stopped = nil
			actor.current = nil
			playFrom(actor, sequence, index + 1)
		end)
	end
end

local function refresh(actor: Actor)
	local state = actor.model:GetAttribute(ANIMATIONS.StateAttribute)
	local stamp = actor.model:GetAttribute(ANIMATIONS.StampAttribute)
	local nextState = if typeof(state) == "string" then state else ANIMATIONS.DefaultState
	local nextStamp = if typeof(stamp) == "number" then stamp else 0
	if nextState == actor.state and nextStamp == actor.stamp then
		return
	end
	actor.state, actor.stamp = nextState, nextStamp

	local sequence = actor.set.states[nextState]
	if sequence == nil then
		warn(`[CreatureAnimator] unknown state "{nextState}" on {actor.model:GetFullName()}`)
		return
	end
	playFrom(actor, sequence, 1)
end

local function step()
	local camera = Workspace.CurrentCamera
	if camera == nil then
		return
	end
	local eye = camera.CFrame.Position
	local clock = os.clock()
	for _, actor in actors do
		local root = actor.effects.root
		if (root.Position - eye).Magnitude <= ANIMATIONS.EffectRange then
			CreatureEffects.update(actor.effects, clock)
		end
	end
end

local function remove(instance: Instance)
	local model = instance :: Model
	local actor = actors[model]
	if actor == nil then
		return
	end
	actors[model] = nil
	stopCurrent(actor)
	actor.trove:Clean()
	if next(actors) == nil and heartbeat then
		heartbeat:Disconnect()
		heartbeat = nil
	end
end

local function add(instance: Instance)
	-- Tagged models stream as a unit (ModelStreamingMode Atomic), so the parts
	-- and bones are already here.
	if not instance:IsA("Model") or not instance:IsDescendantOf(Workspace) or actors[instance] then
		return
	end
	local setName = instance:GetAttribute(ANIMATIONS.SetAttribute)
	local set = if typeof(setName) == "string" then ANIMATIONS.Sets[setName] else nil
	local root = instance.PrimaryPart
	if set == nil or root == nil then
		warn(`[CreatureAnimator] {instance:GetFullName()} needs a PrimaryPart and an AnimationSet`)
		return
	end

	local trove = Trove.new()
	local actor: Actor = {
		model = instance,
		set = set,
		trove = trove,
		tracks = {},
		effects = CreatureEffects.new(trove, instance, root, set),
		current = nil,
		stopped = nil,
		state = "",
		stamp = -1,
		move = nil,
		moveId = 0,
	}
	actors[instance] = actor
	loadTracks(actor, false)

	trove:Connect(instance:GetAttributeChangedSignal(ANIMATIONS.StateAttribute), function()
		refresh(actor)
	end)
	trove:Connect(instance:GetAttributeChangedSignal(ANIMATIONS.StampAttribute), function()
		refresh(actor)
	end)
	refresh(actor)

	if heartbeat == nil then
		heartbeat = RunService.Heartbeat:Connect(step)
	end
end

-- Loads a creature's arena clips ahead of its first move.
function CreatureAnimator.prepareFight(model: Model)
	local actor = actors[model]
	if actor then
		loadTracks(actor, true)
	end
end

local function performFrom(
	actor: Actor,
	id: number,
	names: { string },
	index: number,
	onClip: ((name: string) -> ())?
)
	local name = names[index]
	local track = if name then actor.tracks[name] else nil
	actor.move = track
	if track == nil then
		return
	end
	if onClip then
		onClip(name)
	end
	track:Play(ANIMATIONS.FadeTime, 1, actor.set.clips[name].speed)
	track.Stopped:Once(function()
		if actor.moveId == id then
			performFrom(actor, id, names, index + 1, onClip)
		end
	end)
end

-- Plays one-shot clips over whatever the creature is doing. Without `restart`, a
-- creature already performing is left alone. Clips it doesn't have end the row.
function CreatureAnimator.perform(
	model: Model,
	names: { string },
	restart: boolean,
	onClip: ((name: string) -> ())?
): AnimationTrack?
	local actor = actors[model]
	if actor == nil or (actor.move and not restart) then
		return nil
	end
	actor.moveId += 1
	if actor.move then
		actor.move:Stop(ANIMATIONS.FadeTime)
	end
	performFrom(actor, actor.moveId, names, 1, onClip)
	return actor.move
end

-- An arena move whose blow, `blow` seconds into the clip, falls in `hitIn` seconds.
function CreatureAnimator.strike(model: Model, clip: string, blow: number, hitIn: number)
	CreatureAnimator.prepareFight(model)
	local track = CreatureAnimator.perform(model, { ANIMATIONS.FightPrefix .. clip }, true)
	if track and blow > 0 and hitIn > 0 then
		track:AdjustSpeed(blow / hitIn)
		task.delay(hitIn, function()
			if track.IsPlaying then
				track:AdjustSpeed(1)
			end
		end)
	end
end

function CreatureAnimator.start()
	CollectionService:GetInstanceAddedSignal(ANIMATIONS.Tag):Connect(add)
	CollectionService:GetInstanceRemovedSignal(ANIMATIONS.Tag):Connect(remove)
	for _, instance in CollectionService:GetTagged(ANIMATIONS.Tag) do
		add(instance)
	end
end

return CreatureAnimator
