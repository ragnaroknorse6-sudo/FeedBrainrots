--!strict
-- Keeps players on their feet: a bump into a moving object must not knock them
-- over or throw them into the sky (client TumbleController).

return {
	-- Studs per second. Everything the game does on purpose is slower: a jump
	-- about 50, a water climb 66, a jetpack 50, a knockback 70 sideways, the top
	-- walk speed 48 (67 sprinting). Launch pad flights are not limited, and nor is falling.
	MaxUpSpeed = 72,
	MaxFlatSpeed = 90,
	MaxSpin = 12, -- radians per second
}
