--!strict
-- Game moments that may be worth an offer (step 5.4). Services report them;
-- OfferService listens. It requires no other service, so any of them can use it.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Signal = require(ReplicatedStorage.Shared.Util.Signal)

local Moments = {}

-- Fires (player, Config.Offers.Moments key).
Moments.Happened = Signal.new() :: Signal.Signal<Player, string>

function Moments.report(player: Player, moment: string)
	Moments.Happened:Fire(player, moment)
end

return Moments
