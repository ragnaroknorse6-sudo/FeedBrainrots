# Draft world

A separate test place: water, light and simple physics. Nothing here is used by the game.

- Open `DraftWorld.rbxl` (project root) and press Play.
- `src/WaterMap.luau`: every water number (current speeds, splashes, lake and river shape).
- `src/BuildWorld.luau`: builds the land, light and props. To rebuild, in the command bar:
  `require(game.ServerStorage.BuildWorld:Clone())`
- To sync code edits: `rojo serve` in this folder (port 34873), then connect the plugin to 34873, not the game's 34872.
