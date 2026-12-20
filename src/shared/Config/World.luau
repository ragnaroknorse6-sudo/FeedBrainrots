--!strict
-- The Sky Islands world (steps W2, W3): the tags MapService reads, how many
-- sockets and generator points to expect, and where assets/world/
-- studio_setup.luau puts each world-kit piece.
--
-- One arena is one ridge (RidgeId) and one cluster (ClusterId), numbered 1..n
-- in the order of ArenaBearingsDegrees. Bearings are yaw angles seen from the
-- hub: 0 is -Z, 90 is -X. A piece's front is its LookVector.

export type Prop = { piece: string, position: Vector3, yawDegrees: number }

local function prop(piece: string, x: number, y: number, z: number, yaw: number?): Prop
	return { piece = piece, position = Vector3.new(x, y, z), yawDegrees = yaw or 0 }
end

return {
	-- Tags and attributes.
	PlotSocketTag = "PlotSocket",
	GeneratorPointTag = "GeneratorSpawnPoint",
	RidgeIdAttribute = "RidgeId",
	ClusterIdAttribute = "ClusterId",

	-- Arenas: 24 players on three arenas of 8 plots.
	ArenaBearingsDegrees = { 0, 120, 240 },
	ArenaDistance = 900, -- hub centre to arena centre
	-- Studs above the hub, in the order of ArenaBearingsDegrees. Applied by
	-- assets/world/scenery_setup.luau.
	ArenaHeights = { 35, -35, 15 },
	PlotsPerArena = 8,
	PlotRadius = 380, -- arena centre to plot centre
	PlotHeight = 0.1,
	SocketSize = Vector3.new(90, 1, 90),
	GeneratorPointsPerArena = 6,
	GeneratorPointRadius = 24,
	GeneratorPointHeight = 0.3,
	GeneratorPointSize = Vector3.new(4, 0.2, 4),
	MarkerTransparency = 1, -- sockets and generator points

	-- Player bases (ServerStorage.BaseTemplate) on the sockets.
	BasePivotHeight = 0.5, -- the template's floor is 0.5 above its pivot
	ServerFullMessage = "This server has no free plot. Please join another.",

	-- Hub. HubScale widens the island and spreads everything placed around it
	-- (positions below are before scaling).
	HubScale = 1.8,
	HubSpawnPosition = Vector3.new(0, 0.5, -45), -- the SpawnLocation's centre
	HubProps = {
		prop("Treadmill_Slow", 66, 0, -20),
		prop("Treadmill_Fast", 66, 0, 0),
		prop("Treadmill_Turbo", 66, 0, 20),
		prop("SpinStage", 0, 0, 72),
		prop("Flag_Red", -16, 0, 42),
		prop("Flag_Blue", 16, 0, 42),
		prop("Crystal_Pink", -78, 0, -42),
		prop("Crystal_Cyan", -84, 0, -22),
	} :: { Prop },
	LaunchPadRadius = 103, -- one pad on the hub edge facing each arena

	LaunchPadSink = 3, -- studs into the ground, so a jump gets on top

	-- A smaller launch pad inside every player base, against the +X side where
	-- nobody walks into it by accident. Offset is in studs from the base's pivot;
	-- its front gate is -Z. Config.Plot.Roam keeps creatures clear of it.
	BasePadScale = 0.65,
	BasePadOffset = Vector3.new(33, -0.6, 8),
	PadTemplateName = "LaunchPadTemplate", -- in ServerStorage

	-- Floating decoration between the islands.
	SkyProps = {
		prop("Cloud_A", 190, 25, -160),
		prop("Cloud_B", -210, -30, -120),
		prop("Cloud_C", 40, -55, 230),
		prop("Cloud_D", -170, 45, 190),
		prop("Cloud_A", 330, -60, 40),
		prop("Cloud_C", -340, 10, 20),
		prop("FloatRock_A", 150, -20, -130),
		prop("FloatRock_B", -160, 5, -60),
		prop("FloatRock_C", -130, 30, 120),
		prop("FloatRock_A", 120, -45, 170),
	} :: { Prop },

	-- Void below. The swirl sits under each arena; the cloud sea tiles cover
	-- a disc around the hub.
	VoidSwirlHeight = -310,
	CloudSeaHeight = -235,
	CloudSeaSpacing = 430,
	CloudSeaRadius = 1600,

	-- World-kit mesh colours, by the "<Piece>_<Colour>" suffix.
	KitColors = {
		Grass = Color3.fromRGB(112, 222, 72),
		Soil = Color3.fromRGB(232, 136, 72),
		Rock = Color3.fromRGB(158, 112, 214),
		RockDark = Color3.fromRGB(118, 82, 180),
		Path = Color3.fromRGB(255, 232, 168),
		White = Color3.fromRGB(255, 252, 244),
		Pink = Color3.fromRGB(255, 105, 170),
		Red = Color3.fromRGB(255, 74, 88),
		Orange = Color3.fromRGB(255, 152, 48),
		Yellow = Color3.fromRGB(255, 214, 40),
		Lime = Color3.fromRGB(168, 232, 52),
		Cyan = Color3.fromRGB(60, 214, 240),
		Blue = Color3.fromRGB(64, 140, 255),
		Purple = Color3.fromRGB(170, 92, 255),
		Dark = Color3.fromRGB(66, 58, 92),
		Cloud = Color3.fromRGB(248, 250, 255),
		CloudPink = Color3.fromRGB(255, 222, 240),
	},
}
