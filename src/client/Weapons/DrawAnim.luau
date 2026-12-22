--!strict
-- The bow draw on the local character: reach back to the quiver, pull an
-- arrow, then aim (Config.Weapons.DrawAnimation). The track is played by the
-- local Animator, so it replicates to everyone. At the Grab marker a copy of
-- one quiver arrow appears in the right hand (this client only); at the Aim
-- marker the track holds still until the shot is released or cancelled.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)

local WEAPONS = Config.Weapons
local ANIM = WEAPONS.DrawAnimation
local QUIVER = WEAPONS.Quiver
local MISSING = "rbxassetid://0"

local DrawAnim = {}

local animation = Instance.new("Animation")
animation.AnimationId = ANIM.AnimationId

local track: AnimationTrack? = nil
local trackOwner: Animator? = nil
local handArrow: BasePart? = nil
local playing = Trove.new() -- marker connections of the current draw

local function clearArrow()
	if handArrow then
		handArrow:Destroy()
		handArrow = nil
	end
end

local function showArrow(character: Model)
	clearArrow()
	local quiver = character:FindFirstChild(QUIVER.WornName)
	local source = if quiver then quiver:FindFirstChild(QUIVER.HandArrowName, true) else nil
	local hand = character:FindFirstChild(ANIM.DrawHand)
	if source == nil or not source:IsA("BasePart") or hand == nil or not hand:IsA("BasePart") then
		return
	end
	local arrow = source:Clone()
	arrow:ClearAllChildren()
	arrow.Anchored = false
	arrow.Massless = true
	arrow.CanCollide, arrow.CanTouch, arrow.CanQuery = false, false, false
	arrow.CFrame = hand.CFrame * ANIM.HandOffset
	local weld = Instance.new("WeldConstraint")
	weld.Part0 = hand
	weld.Part1 = arrow
	weld.Parent = arrow
	arrow.Parent = character
	handArrow = arrow
end

local function trackFor(character: Model): AnimationTrack?
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local animator = if humanoid then humanoid:FindFirstChildOfClass("Animator") else nil
	if animator == nil then
		return nil
	end
	if track and trackOwner == animator then
		return track
	end
	local loaded = animator:LoadAnimation(animation)
	loaded.Priority = Enum.AnimationPriority.Action
	loaded.Looped = false
	track, trackOwner = loaded, animator
	return loaded
end

-- Starts the draw; it reaches the Aim marker after `drawTime` seconds.
function DrawAnim.play(character: Model, drawTime: number)
	DrawAnim.stop()
	if ANIM.AnimationId == MISSING then
		return
	end
	local current = trackFor(character)
	if current == nil then
		return
	end
	playing:Connect(current:GetMarkerReachedSignal(ANIM.GrabMarker), function()
		showArrow(character)
	end)
	playing:Connect(current:GetMarkerReachedSignal(ANIM.AimMarker), function()
		current:AdjustSpeed(0)
	end)
	current:Play(ANIM.FadeIn)
	-- Wait a frame for Length to load, then match the draw time.
	task.defer(function()
		if current.IsPlaying and current.Length > 0 then
			current:AdjustSpeed(current.Length / drawTime)
		end
	end)
end

function DrawAnim.stop()
	playing:Clean()
	clearArrow()
	if track and track.IsPlaying then
		track:Stop(ANIM.FadeOut)
	end
end

-- A new character: the old track and arrow belong to the old one.
function DrawAnim.reset()
	DrawAnim.stop()
	track, trackOwner = nil, nil
end

return DrawAnim
