--!strict
-- FeedABrainrot client entry point: the only LocalScript in the game.
-- Waits once for the server's remotes folder, so controllers can use Net
-- from their init(). Then every client concern, a ModuleScript in
-- Controllers/, is loaded in two phases (init all, then start all) by
-- shared/Util/Loader.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- WaitForChild, because on the client ReplicatedStorage may still be
-- replicating when this script starts.
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Loader = require(Shared:WaitForChild("Util"):WaitForChild("Loader"))
local Remotes = require(Shared:WaitForChild("Remotes"))

Remotes.getFolder()
Loader.run(script:WaitForChild("Controllers"), "Client")
