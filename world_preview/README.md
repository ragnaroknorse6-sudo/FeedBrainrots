# Main world preview

A separate copy of the main world (`MainWorldPreview.rbxl`, not in git) wearing the
draft world's look. The real place and `src/` are untouched.

- `src/ApplyLook.luau`: ground, ponds, falls, rocks, light. All look numbers are in `LOOK`.
  Edit mode command bar: `require(game.ServerStorage.ApplyLook:Clone())`. It refuses to run
  in a published place. Safe to run again.
- `src/RebuildPaths.luau`: lays the original bricks and plants again (same builder and seed as
  `assets/world/paths_setup.luau`), leaving the ponds alone.
- `src/Optimise.luau`: `bakePaths(400)` fuses the bricks into 230 solids kept in the place file,
  `floors()` gives them collision (once per rebuild), `floaters()` sets detail and streaming.
  Already applied. All plants are kept.
- Rocks use the real world's stone texture. Custom materials from uploaded images do not build
  in a local place, so none are used.
- `src/PondWater.luau`: where the ponds are, how the water moves, `Tuning` numbers.
- `src/PondCurrents.server.luau`: carries floating things.
- `src/PondWaterFx.client.luau`: carries a swimming player, splashes.

`rojo serve` here uses port 34874. Never connect the preview to 34872 (the real game).
