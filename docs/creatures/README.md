# Creature files

One folder for each creature. In it: its file (`NNN_NAME.md`), `RESOURCES.md` (every picture, model and clip by its right name, ticked when it is there), and the folders `images`, `models` and `vfx`.

**Naming:** `number_stage_look.ending`, for example `004_Stage1_Gilded.png`.

- **Stage:** `Egg`, `Stage1` (Baby), `Stage2` (Grown), `Stage3` (Apex).
- **Look:** `Base` is the normal look; otherwise the name of the mutation.
- **Extra words at the end:** `_Clean` (model sheet), `_Front`, `_Side`, `_Back`, `_Top` for more views; `_Color`, `_NormalMap`, `_Roughness`, `_Metalness`, `_Emissive` for textures (png, in `models`).
- **Clips:** `004_Anim_Walk.fbx`, or `004_Anim_Walk_Stage1.fbx` when one stage moves differently.
- **In Studio:** the models are called `OrreryForgemaster_Egg`, `OrreryForgemaster_Stage1` and so on.

After adding files, run `python docs/creatures/check_resources.py`. It updates the ticks and tells you about wrong names.

The effects themselves are shared and stay in `assets/vfx/creatures` (`CreatureVfx.rbxm`, and 88 pictures in `sprites`).

| Creature | Tier, element | File | Pictures | Models | Clips |
|---|---|---|---|---|---|
| [001 Lunar Drakino](001_LUNAR_DRAKINO/001_LUNAR_DRAKINO.md) | Legendary, Cosmic | complete | 0 of 69 | 5 of 65 | 4 of 16 |
| [002 Nebula Bloom](002_NEBULA_BLOOM/002_NEBULA_BLOOM.md) | Common, Water | complete | 0 of 49 | 0 of 45 | 0 of 16 |
| [003 Cometclaw](003_COMETCLAW/003_COMETCLAW.md) | Common, Ice | complete | 0 of 49 | 0 of 45 | 0 of 16 |
| [004 Orrery Forgemaster](004_ORRERY_FORGEMASTER/004_ORRERY_FORGEMASTER.md) | Rare, Metal | complete | 0 of 49 | 0 of 45 | 0 of 16 |
| [005 Worldshell](005_WORLDSHELL/005_WORLDSHELL.md) | Rare, Earth | effects only | 0 of 49 | 0 of 45 | 0 of 16 |
| [006 Aurora Regent](006_AURORA_REGENT/006_AURORA_REGENT.md) | Epic, Light | effects only | 0 of 49 | 0 of 45 | 0 of 16 |
| [007 Meteor Colossus](007_METEOR_COLOSSUS/007_METEOR_COLOSSUS.md) | Epic, Magma | effects only | 0 of 49 | 0 of 45 | 0 of 16 |
| [008 Solar Phoenix Drake](008_SOLAR_PHOENIX_DRAKE/008_SOLAR_PHOENIX_DRAKE.md) | Legendary, Fire | effects only | 0 of 69 | 0 of 65 | 0 of 16 |
| [009 Horizon Seraph](009_HORIZON_SERAPH/009_HORIZON_SERAPH.md) | Mythic, Wind | effects only | 0 of 69 | 0 of 65 | 0 of 16 |
| [010 Constellation Oracle](010_CONSTELLATION_ORACLE/010_CONSTELLATION_ORACLE.md) | Mythic, Mind | effects only | 0 of 69 | 0 of 65 | 0 of 16 |
| [011 Eventide Sovereign](011_EVENTIDE_SOVEREIGN/011_EVENTIDE_SOVEREIGN.md) | Secret, Shadow | effects only | 0 of 69 | 0 of 65 | 0 of 16 |
| [012 Bramblehare](012_BRAMBLEHARE/012_BRAMBLEHARE.md) | Common, Nature | effects only | 0 of 49 | 0 of 45 | 0 of 16 |
| [013 Voltiger](013_VOLTIGER/013_VOLTIGER.md) | Uncommon, Electric | effects only | 0 of 49 | 0 of 45 | 0 of 16 |
| [014 Mirebloom](014_MIREBLOOM/014_MIREBLOOM.md) | Common, Poison | effects only | 0 of 49 | 0 of 45 | 0 of 16 |
| [015 Echofin](015_ECHOFIN/015_ECHOFIN.md) | Uncommon, Sound | effects only | 0 of 49 | 0 of 45 | 0 of 16 |
| [016 Pebblepup](016_PEBBLEPUP/016_PEBBLEPUP.md) | Common, Earth | effects only | 0 of 49 | 0 of 45 | 0 of 16 |
| [017 Dewdrake](017_DEWDRAKE/017_DEWDRAKE.md) | Common, Water | effects only | 0 of 49 | 0 of 45 | 0 of 16 |
| [018 Fluffnimbus](018_FLUFFNIMBUS/018_FLUFFNIMBUS.md) | Uncommon, Wind | effects only | 0 of 49 | 0 of 45 | 0 of 16 |
| [019 Cindermole](019_CINDERMOLE/019_CINDERMOLE.md) | Uncommon, Magma | effects only | 0 of 49 | 0 of 45 | 0 of 16 |
| [020 Lumimoth](020_LUMIMOTH/020_LUMIMOTH.md) | Uncommon, Light | effects only | 0 of 49 | 0 of 45 | 0 of 16 |
| [021 Quillfrost](021_QUILLFROST/021_QUILLFROST.md) | Rare, Ice | effects only | 0 of 49 | 0 of 45 | 0 of 16 |
| [022 Gearjackal](022_GEARJACKAL/022_GEARJACKAL.md) | Rare, Metal | effects only | 0 of 49 | 0 of 45 | 0 of 16 |
| [023 Sporeling Warden](023_SPORELING_WARDEN/023_SPORELING_WARDEN.md) | Rare, Nature | effects only | 0 of 49 | 0 of 45 | 0 of 16 |
| [024 Nightlynx](024_NIGHTLYNX/024_NIGHTLYNX.md) | Rare, Shadow | effects only | 0 of 49 | 0 of 45 | 0 of 16 |
| [025 Tidecaller](025_TIDECALLER/025_TIDECALLER.md) | Epic, Water | effects only | 0 of 49 | 0 of 45 | 0 of 16 |
| [026 Thunderroc](026_THUNDERROC/026_THUNDERROC.md) | Epic, Electric | effects only | 0 of 49 | 0 of 45 | 0 of 16 |
| [027 Thornmaw](027_THORNMAW/027_THORNMAW.md) | Epic, Poison | effects only | 0 of 49 | 0 of 45 | 0 of 16 |
| [028 Choirstag](028_CHOIRSTAG/028_CHOIRSTAG.md) | Epic, Sound | effects only | 0 of 49 | 0 of 45 | 0 of 16 |
| [029 Frost Empress](029_FROST_EMPRESS/029_FROST_EMPRESS.md) | Legendary, Ice | effects only | 0 of 69 | 0 of 65 | 0 of 16 |
| [030 Ironscale Wyvern](030_IRONSCALE_WYVERN/030_IRONSCALE_WYVERN.md) | Legendary, Metal | effects only | 0 of 69 | 0 of 65 | 0 of 16 |
| [031 Verdant Titan](031_VERDANT_TITAN/031_VERDANT_TITAN.md) | Legendary, Nature | effects only | 0 of 69 | 0 of 65 | 0 of 16 |
| [032 Prism Kirin](032_PRISM_KIRIN/032_PRISM_KIRIN.md) | Mythic, Light | effects only | 0 of 69 | 0 of 65 | 0 of 16 |
| [033 Stormleviathan](033_STORMLEVIATHAN/033_STORMLEVIATHAN.md) | Mythic, Electric | effects only | 0 of 69 | 0 of 65 | 0 of 16 |
| [034 First Light](034_FIRST_LIGHT/034_FIRST_LIGHT.md) | Secret, Cosmic | effects only | 0 of 69 | 0 of 65 | 0 of 16 |
