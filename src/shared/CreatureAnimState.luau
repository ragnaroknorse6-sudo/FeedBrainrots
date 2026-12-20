--!strict
-- How the server tells clients what a creature is doing. The animator on each
-- client watches these two attributes; nothing else is sent.
--
--   CreatureAnimState.set(model, "fed")  -- eat, then happy, then idle
--
-- The stamp changes on every call, so feeding twice in a row replays.

local Workspace = game:GetService("Workspace")

local Config = require(script.Parent.Config)

local ANIMATIONS = Config.CreatureAnimations

local CreatureAnimState = {}

function CreatureAnimState.set(model: Model, state: string)
	model:SetAttribute(ANIMATIONS.StateAttribute, state)
	model:SetAttribute(ANIMATIONS.StampAttribute, Workspace:GetServerTimeNow())
end

return CreatureAnimState
