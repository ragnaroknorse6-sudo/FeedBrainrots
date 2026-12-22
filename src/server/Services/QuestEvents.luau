--!strict
-- The quest event bus (step 6.5b). Gameplay services report what a player did,
-- after they have checked it; QuestService listens. It requires no other
-- service, so any of them can use it.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local Types = require(ReplicatedStorage.Shared.Types)

local QuestEvents = {}

-- Fires (player, type, amount, tag).
QuestEvents.Happened = Signal.new() :: Signal.Signal<Player, Types.QuestType, number, string?>

-- `tag` is the rarity of a Pop or the food of a Feed.
function QuestEvents.report(player: Player, kind: Types.QuestType, amount: number, tag: string?)
	QuestEvents.Happened:Fire(player, kind, amount, tag)
end

return QuestEvents
