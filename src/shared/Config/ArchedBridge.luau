--!strict
-- The arched gazebo bridge (WATERPARK_BRIDGE_ARCHED_GAZEBO_V01) over the ponds.
-- Built in Edit mode by server/World/ArchedBridge; its lanterns and bunting are
-- run by the client (BridgeController). Studs, seconds, degrees.

return {
	TemplateName = "ArchedBridge", -- in ServerStorage
	LanternTag = "BridgeLantern", -- the glass, with a PointLight in it
	BuntingTag = "BridgeBunting",
	HingeAttribute = "Hinge", -- the bunting's rope, from the middle of its mesh

	NightFrom = 18, -- clock hours the lanterns are lit between
	NightTo = 6.5,
	GlowSeconds = 1.5,
	GlassDay = Color3.fromRGB(224, 160, 58),
	GlassNight = Color3.fromRGB(255, 196, 84),
	LightColor = Color3.fromRGB(255, 190, 96),
	LightBrightness = 2.2,
	LightRange = 34,

	SwayDegrees = 7, -- each way
	SwaySeconds = 2.4, -- from one side to the other
	SwayStagger = 0.7, -- between one string and the next
}
