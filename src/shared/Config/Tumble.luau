--!strict
-- Keeps players on their feet: a bump into a moving object must not knock them
-- over or throw them into the sky (client TumbleController).

return {
	-- Studs per second. Everything the game does on purpose is slower: a jump
	-- about 50, a jetpack 50, a knockback 70 sideways, a dash 70, the top walk
	-- speed. Launch pad flights are not limited, and nor is falling.
	MaxUpSpeed = 90,
	MaxFlatSpeed = 200,
	MaxSpin = 40, -- radians per second
}
