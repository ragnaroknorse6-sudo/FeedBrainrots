--!strict
-- FeedABrainrot client entry point: the only LocalScript in the game.
-- Every client concern is a ModuleScript in Controllers/, loaded in two phases
-- (init all, then start all) by shared/Util/Loader.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- WaitForChild, because on the client ReplicatedStorage may still be
-- replicating when this script starts.
local Loader =
	require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Util"):WaitForChild("Loader"))

Loader.run(script:WaitForChild("Controllers"), "Client")
