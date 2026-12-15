--!strict
-- FeedABrainrot server entry point: the only Script in the game.
-- Creates every remote first, so any service can use Net from its init().
-- Then every server system, a ModuleScript in Services/, is loaded in two
-- phases (init all, then start all) by shared/Util/Loader.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Loader = require(ReplicatedStorage.Shared.Util.Loader)
local Remotes = require(ReplicatedStorage.Shared.Remotes)

Remotes.create()
Loader.run(script:WaitForChild("Services"), "Server")
