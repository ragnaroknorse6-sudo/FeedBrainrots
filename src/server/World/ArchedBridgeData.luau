--!strict
-- Written by assets/waterpark/bridge/write_data.js from asset_registry.json; do not edit.
-- Where each mesh and each collision box of the arched bridge goes, from the
-- bridge's middle at ground level. X runs along the bridge.

return {
	Meshes = {
		WATERPARK_BRIDGE_DECK_V01 = {
			At = Vector3.new(0, 8.049, 0),
			Size = Vector3.new(133.86, 16.008, 29.9),
		},
		WATERPARK_BRIDGE_ARCH_LEFT_V01 = {
			At = Vector3.new(0, 6.56, 16.15),
			Size = Vector3.new(139.226, 21.28, 4),
		},
		WATERPARK_BRIDGE_ARCH_RIGHT_V01 = {
			At = Vector3.new(0, 6.56, -16.15),
			Size = Vector3.new(139.226, 21.28, 4),
		},
		WATERPARK_BRIDGE_MAIN_V01 = {
			At = Vector3.new(0, 8.396, 0),
			Size = Vector3.new(102, 9.899, 31.8),
		},
		WATERPARK_BRIDGE_FOUNDATION_V01 = {
			At = Vector3.new(0, -2.731, 0),
			Size = Vector3.new(135.8, 22.537, 43.64),
		},
		WATERPARK_BRIDGE_RAILING_LEFT_V01 = {
			At = Vector3.new(0, 11.773, 15.9),
			Size = Vector3.new(135.1, 21.305, 3.9),
		},
		WATERPARK_BRIDGE_RAILING_RIGHT_V01 = {
			At = Vector3.new(0, 11.773, -15.9),
			Size = Vector3.new(135.1, 21.305, 3.9),
		},
		WATERPARK_BRIDGE_GAZEBO_V01 = {
			At = Vector3.new(0, 32.475, 0),
			Size = Vector3.new(52.339, 35.315, 36.9),
		},
		WATERPARK_BRIDGE_GAZEBO_ROOF_V01 = {
			At = Vector3.new(0, 43.696, 0),
			Size = Vector3.new(57.101, 20.608, 44.8),
		},
		WATERPARK_BRIDGE_LANTERN_01_V01 = {
			At = Vector3.new(-23.6, 30.135, 15.9),
			Size = Vector3.new(4.1, 8.47, 4.1),
		},
		WATERPARK_BRIDGE_LANTERN_02_V01 = {
			At = Vector3.new(-23.6, 30.135, -15.9),
			Size = Vector3.new(4.1, 8.47, 4.1),
		},
		WATERPARK_BRIDGE_LANTERN_03_V01 = {
			At = Vector3.new(23.6, 30.135, 15.9),
			Size = Vector3.new(4.1, 8.47, 4.1),
		},
		WATERPARK_BRIDGE_LANTERN_04_V01 = {
			At = Vector3.new(23.6, 30.135, -15.9),
			Size = Vector3.new(4.1, 8.47, 4.1),
		},
		WATERPARK_BRIDGE_LANTERN_GLASS_01_V01 = {
			At = Vector3.new(-23.6, 28.9, 15.9),
			Size = Vector3.new(3, 4, 3),
		},
		WATERPARK_BRIDGE_LANTERN_GLASS_02_V01 = {
			At = Vector3.new(-23.6, 28.9, -15.9),
			Size = Vector3.new(3, 4, 3),
		},
		WATERPARK_BRIDGE_LANTERN_GLASS_03_V01 = {
			At = Vector3.new(23.6, 28.9, 15.9),
			Size = Vector3.new(3, 4, 3),
		},
		WATERPARK_BRIDGE_LANTERN_GLASS_04_V01 = {
			At = Vector3.new(23.6, 28.9, -15.9),
			Size = Vector3.new(3, 4, 3),
		},
		WATERPARK_BRIDGE_BUNTING_FRONT_V01 = {
			At = Vector3.new(0, 27.925, 15.7),
			Size = Vector3.new(32.4, 8.65, 0.7),
		},
		WATERPARK_BRIDGE_BUNTING_BACK_V01 = {
			At = Vector3.new(0, 27.925, -15.7),
			Size = Vector3.new(32.4, 8.65, 0.7),
		},
	},
	Boxes = {
		{
			Kind = "WALK",
			Size = Vector3.new(10.666, 2, 30),
			At = CFrame.new(-62.214, 1.89, 0, 0, 0, 0.19574, 0.98065),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(10.666, 10.5, 1.6),
			At = CFrame.new(-62.214, 4.89, 15.9, 0, 0, 0.19574, 0.98065),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(10.666, 10.5, 1.6),
			At = CFrame.new(-62.214, 4.89, -15.9, 0, 0, 0.19574, 0.98065),
		},
		{
			Kind = "WALK",
			Size = Vector3.new(10.446, 2, 30),
			At = CFrame.new(-52.643, 5.563, 0, 0, 0, 0.16834, 0.98573),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(10.446, 10.5, 1.6),
			At = CFrame.new(-52.643, 8.563, 15.9, 0, 0, 0.16834, 0.98573),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(10.446, 10.5, 1.6),
			At = CFrame.new(-52.643, 8.563, -15.9, 0, 0, 0.16834, 0.98573),
		},
		{
			Kind = "WALK",
			Size = Vector3.new(10.26, 2, 30),
			At = CFrame.new(-43.071, 8.624, 0, 0, 0, 0.13968, 0.9902),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(10.26, 10.5, 1.6),
			At = CFrame.new(-43.071, 11.624, 15.9, 0, 0, 0.13968, 0.9902),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(10.26, 10.5, 1.6),
			At = CFrame.new(-43.071, 11.624, -15.9, 0, 0, 0.13968, 0.9902),
		},
		{
			Kind = "WALK",
			Size = Vector3.new(10.108, 2, 30),
			At = CFrame.new(-33.5, 11.073, 0, 0, 0, 0.1099, 0.99394),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(10.108, 10.5, 1.6),
			At = CFrame.new(-33.5, 14.073, 15.9, 0, 0, 0.1099, 0.99394),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(10.108, 10.5, 1.6),
			At = CFrame.new(-33.5, 14.073, -15.9, 0, 0, 0.1099, 0.99394),
		},
		{
			Kind = "WALK",
			Size = Vector3.new(9.993, 2, 30),
			At = CFrame.new(-23.929, 12.91, 0, 0, 0, 0.0792, 0.99686),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(9.993, 10.5, 1.6),
			At = CFrame.new(-23.929, 15.91, 15.9, 0, 0, 0.0792, 0.99686),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(9.993, 10.5, 1.6),
			At = CFrame.new(-23.929, 15.91, -15.9, 0, 0, 0.0792, 0.99686),
		},
		{
			Kind = "WALK",
			Size = Vector3.new(9.915, 2, 30),
			At = CFrame.new(-14.357, 14.135, 0, 0, 0, 0.04781, 0.99886),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(9.915, 10.5, 1.6),
			At = CFrame.new(-14.357, 17.135, 15.9, 0, 0, 0.04781, 0.99886),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(9.915, 10.5, 1.6),
			At = CFrame.new(-14.357, 17.135, -15.9, 0, 0, 0.04781, 0.99886),
		},
		{
			Kind = "WALK",
			Size = Vector3.new(9.876, 2, 30),
			At = CFrame.new(-4.786, 14.747, 0, 0, 0, 0.01599, 0.99987),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(9.876, 10.5, 1.6),
			At = CFrame.new(-4.786, 17.747, 15.9, 0, 0, 0.01599, 0.99987),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(9.876, 10.5, 1.6),
			At = CFrame.new(-4.786, 17.747, -15.9, 0, 0, 0.01599, 0.99987),
		},
		{
			Kind = "WALK",
			Size = Vector3.new(9.876, 2, 30),
			At = CFrame.new(4.786, 14.747, 0, 0, 0, -0.01599, 0.99987),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(9.876, 10.5, 1.6),
			At = CFrame.new(4.786, 17.747, 15.9, 0, 0, -0.01599, 0.99987),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(9.876, 10.5, 1.6),
			At = CFrame.new(4.786, 17.747, -15.9, 0, 0, -0.01599, 0.99987),
		},
		{
			Kind = "WALK",
			Size = Vector3.new(9.915, 2, 30),
			At = CFrame.new(14.357, 14.135, 0, 0, 0, -0.04781, 0.99886),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(9.915, 10.5, 1.6),
			At = CFrame.new(14.357, 17.135, 15.9, 0, 0, -0.04781, 0.99886),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(9.915, 10.5, 1.6),
			At = CFrame.new(14.357, 17.135, -15.9, 0, 0, -0.04781, 0.99886),
		},
		{
			Kind = "WALK",
			Size = Vector3.new(9.993, 2, 30),
			At = CFrame.new(23.929, 12.91, 0, 0, 0, -0.0792, 0.99686),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(9.993, 10.5, 1.6),
			At = CFrame.new(23.929, 15.91, 15.9, 0, 0, -0.0792, 0.99686),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(9.993, 10.5, 1.6),
			At = CFrame.new(23.929, 15.91, -15.9, 0, 0, -0.0792, 0.99686),
		},
		{
			Kind = "WALK",
			Size = Vector3.new(10.108, 2, 30),
			At = CFrame.new(33.5, 11.073, 0, 0, 0, -0.1099, 0.99394),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(10.108, 10.5, 1.6),
			At = CFrame.new(33.5, 14.073, 15.9, 0, 0, -0.1099, 0.99394),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(10.108, 10.5, 1.6),
			At = CFrame.new(33.5, 14.073, -15.9, 0, 0, -0.1099, 0.99394),
		},
		{
			Kind = "WALK",
			Size = Vector3.new(10.26, 2, 30),
			At = CFrame.new(43.071, 8.624, 0, 0, 0, -0.13968, 0.9902),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(10.26, 10.5, 1.6),
			At = CFrame.new(43.071, 11.624, 15.9, 0, 0, -0.13968, 0.9902),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(10.26, 10.5, 1.6),
			At = CFrame.new(43.071, 11.624, -15.9, 0, 0, -0.13968, 0.9902),
		},
		{
			Kind = "WALK",
			Size = Vector3.new(10.446, 2, 30),
			At = CFrame.new(52.643, 5.563, 0, 0, 0, -0.16834, 0.98573),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(10.446, 10.5, 1.6),
			At = CFrame.new(52.643, 8.563, 15.9, 0, 0, -0.16834, 0.98573),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(10.446, 10.5, 1.6),
			At = CFrame.new(52.643, 8.563, -15.9, 0, 0, -0.16834, 0.98573),
		},
		{
			Kind = "WALK",
			Size = Vector3.new(10.666, 2, 30),
			At = CFrame.new(62.214, 1.89, 0, 0, 0, -0.19574, 0.98065),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(10.666, 10.5, 1.6),
			At = CFrame.new(62.214, 4.89, 15.9, 0, 0, -0.19574, 0.98065),
		},
		{
			Kind = "RAIL",
			Size = Vector3.new(10.666, 10.5, 1.6),
			At = CFrame.new(62.214, 4.89, -15.9, 0, 0, -0.19574, 0.98065),
		},
		{
			Kind = "WALK",
			Size = Vector3.new(6, 2, 30),
			At = CFrame.new(-69.1, -1.02, 0, 0, 0, 0.20791, 0.97815),
		},
		{
			Kind = "PIER",
			Size = Vector3.new(7.2, 13.1, 7.2),
			At = CFrame.new(-34, -5.95, 15.9, 0, 0, 0, 1),
		},
		{
			Kind = "PIER",
			Size = Vector3.new(3.4, 9.037, 3.4),
			At = CFrame.new(-34, 5.519, 15.9, 0, 0, 0, 1),
		},
		{
			Kind = "PILLAR",
			Size = Vector3.new(3.4, 22.183, 3.4),
			At = CFrame.new(-18, 25.909, 15.9, 0, 0, 0, 1),
		},
		{
			Kind = "PIER",
			Size = Vector3.new(7.2, 13.1, 7.2),
			At = CFrame.new(-34, -5.95, -15.9, 0, 0, 0, 1),
		},
		{
			Kind = "PIER",
			Size = Vector3.new(3.4, 9.037, 3.4),
			At = CFrame.new(-34, 5.519, -15.9, 0, 0, 0, 1),
		},
		{
			Kind = "PILLAR",
			Size = Vector3.new(3.4, 22.183, 3.4),
			At = CFrame.new(-18, 25.909, -15.9, 0, 0, 0, 1),
		},
		{
			Kind = "ROOF",
			Size = Vector3.new(31.083, 2, 40.2),
			At = CFrame.new(-13.599, 43.474, 0, -0.25628, 0.9666, 0, 0),
		},
		{
			Kind = "WALK",
			Size = Vector3.new(6, 2, 30),
			At = CFrame.new(69.1, -1.02, 0, 0, 0, -0.20791, 0.97815),
		},
		{
			Kind = "PIER",
			Size = Vector3.new(7.2, 13.1, 7.2),
			At = CFrame.new(34, -5.95, 15.9, 0, 0, 0, 1),
		},
		{
			Kind = "PIER",
			Size = Vector3.new(3.4, 9.037, 3.4),
			At = CFrame.new(34, 5.519, 15.9, 0, 0, 0, 1),
		},
		{
			Kind = "PILLAR",
			Size = Vector3.new(3.4, 22.183, 3.4),
			At = CFrame.new(18, 25.909, 15.9, 0, 0, 0, 1),
		},
		{
			Kind = "PIER",
			Size = Vector3.new(7.2, 13.1, 7.2),
			At = CFrame.new(34, -5.95, -15.9, 0, 0, 0, 1),
		},
		{
			Kind = "PIER",
			Size = Vector3.new(3.4, 9.037, 3.4),
			At = CFrame.new(34, 5.519, -15.9, 0, 0, 0, 1),
		},
		{
			Kind = "PILLAR",
			Size = Vector3.new(3.4, 22.183, 3.4),
			At = CFrame.new(18, 25.909, -15.9, 0, 0, 0, 1),
		},
		{
			Kind = "ROOF",
			Size = Vector3.new(31.083, 2, 40.2),
			At = CFrame.new(13.599, 43.474, 0, 0, 0, -0.25628, 0.9666),
		},
	},
}
