--!strict
-- The free food stand in each base (step 2.6e). Server: FoodStandService.
-- The owner uses it to take Amount of a food; it can be used again after
-- IntervalSeconds. PLACEHOLDER look until a real stand model has an asset id.

return {
	FoodId = "BreadCrumb" :: string,
	Amount = 20, -- taken per use (giveFood caps it at Config.Feed.MaxHeld)
	IntervalSeconds = 30, -- before the same stand can be used again

	-- It stands on the template's invisible FoodStandSpot part, filling SpotFit
	-- of its footprint and Height template studs tall (scaled with the plot).
	SpotName = "FoodStandSpot",
	SpotFit = 0.8,
	Height = 3,
	-- Fallback if a base has no spot: from the plot's pivot, in template studs.
	Offset = Vector3.new(-25, 0, -6),
	Size = Vector3.new(5, 3, 3),
	Color = Color3.fromRGB(196, 140, 84), -- wooden crate
	TopColor = Color3.fromRGB(222, 184, 120), -- a heap of crumbs
	TopFit = Vector2.new(0.7, 0.6), -- of the crate's width and depth
	TopHeight = 1.2, -- template studs

	Folder = "FoodStand",
	ActionText = "Take Bread Crumbs",
	ObjectText = "Free Food Stand",
	PromptHold = 0.3, -- seconds
	PromptDistance = 10,
	UseRadius = 14, -- studs from the character root; checked on the server
	ReadyAtAttribute = "ReadyAt", -- on the stand, server time it can be used again
	FullToast = "You are carrying all you can.",
	WaitToast = "Restocking...",
}
