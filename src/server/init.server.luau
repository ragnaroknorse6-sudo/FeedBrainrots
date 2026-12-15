--!strict
-- FeedABrainrot server entry point: the only Script in the game.
-- Every server system is a ModuleScript in Services/, loaded in two phases
-- (init all, then start all) by shared/Util/Loader.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Loader = require(ReplicatedStorage.Shared.Util.Loader)

Loader.run(script:WaitForChild("Services"), "Server")
