# WATERPARK_BRIDGE_ARCHED_GAZEBO_V01

1 Blender unit = 1 stud. About 134 long, 30 wide deck, 53 tall. 424 editable pieces, 28,056 triangles, 19 game meshes, 58 collision boxes.

## Rebuild
From this folder, with Blender 5.3:

    blender -b --python build_bridge.py

This writes the .blend, the .fbx, `components/`, `textures/` and `asset_registry.json`. If sizes or collision boxes changed, run `node assets/waterpark/bridge/write_data.js` from the repo root to refresh `ArchedBridgeData.luau`.

## Import into Studio
1. Avatar tab > 3D Importer, pick `WATERPARK_BRIDGE.fbx`. Keep "Import as model" on, "Anchored" on. Import.
   The model must land in Workspace as `WATERPARK_BRIDGE` with all 19 meshes. Size does not matter: `install` sets the exact size of every mesh.
2. Command bar, Edit mode:

       local W = game.ServerScriptService.Server.World
       local function fresh(n) local c = W[n]:Clone() c.Parent = W local m = require(c) c:Destroy() return m end
       fresh("ArchedBridge").install(workspace.WATERPARK_BRIDGE)

   This makes the template `ServerStorage.ArchedBridge` and removes the import.
3. For a pond that has not been upgraded:

       fresh("PondUpgrade").run("Arena1", "Pond1")
       fresh("ArchedBridge").place("Arena1", "Pond1")

   Each bridge's angle and place is in `PondWater.Upgrade.Inland`, set to miss the trees baked into the island. `run` refuses a pond already done.
4. Save the place. `WorldDress.apply()` lays the old ground again, so run the pond upgrade after it, never before.

Tuning: `src/shared/Config/ArchedBridge.luau` (lights, sway) and `PondWater.Upgrade` (pond size).
