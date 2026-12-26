# Power sheet: every power, food and combination

Written 2026-12-25 from `Config.Powers`, `Config.Duel`, `Config.Foods`, `ComboRecipes` and `docs/CREATURE_SPEC.md`. Hits, cooldowns and effects are what the code has now. **Families, clips and colours are my suggestions; change any of them.**

## 1. The counts

| What | Count | How |
|---|---|---|
| Powers | **36** | 1 basic + 30 element (15 elements x 2) + 5 meal |
| Powers that hit / only support | 22 / 14 | |
| Effects | 5 | Burn, Stun, Shield, Boost, Heal: 4 powers each. The other 16 powers have none |
| Foods | **6** | 5 give a meal power; Bread Crumb gives none |
| Buttons in a fight | 2 to 4 | basic + first power, second power from level 5, meal power if fed |
| Different power sets | **180** | 15 elements x 2 (below or from level 5) x 6 (5 meals or none) |
| Secret food recipes | **1** | Bread Crumb, Ice Cream, Hot Sauce, Golden Burger, in that order within 30 s, on a Mythic: becomes Croissantino Reale |
| Possible 4-food orders | 1,296 | 6 x 6 x 6 x 6, so there is room for more recipes |
| Element matchups | 225 | 30 strong (1.25x), 30 weak (0.8x), 165 even |
| Creatures | 15 in the game, 34 planned | 34 x 3 stages = 102 models |

Foods do not mix in battle: one creature has one meal, fixed when the match starts.

## 2. Every power

The hit column is power, not damage. Between equal creatures damage is half of it: 100 power takes 50 HP.

| Power ID | From | Slot | Hit | Cooldown | Effect | Family | Clip | Colours |
|---|---|---|---|---|---|---|---|---|
| `Basic` | every creature | basic | 30 | 0 s | - | `Blitz_Slash` | `Ability_Free` | #FFFFFF / #FFE27A |
| `FlameBurst` | Fire | 1st | 100 | 8 s | - | `Orb_Comet` | `Ability_Ranged` | #FF6A1A / #FFD23F |
| `Scorch` | Fire | 2nd | 80 | 13 s | Burn | `Torrent_Beam` | `Ability_Ranged` | #FF6A1A / #FFD23F |
| `SplashShot` | Water | 1st | 100 | 8 s | - | `Orb_Comet` | `Ability_Ranged` | #2E9BFF / #A8ECFF |
| `TidalRest` | Water | 2nd | - | 15 s | Heal | `Aegis_Halo` | `Ability_AoE` | #2E9BFF / #A8ECFF |
| `LeafWhip` | Nature | 1st | 100 | 8 s | - | `Blitz_Slash` | `Ability_Melee` | #4CC94A / #D6F76B |
| `Regrow` | Nature | 2nd | - | 15 s | Heal | `Aegis_Halo` | `Ability_AoE` | #4CC94A / #D6F76B |
| `RockToss` | Earth | 1st | 110 | 9 s | - | `Orb_Comet` | `Ability_Ranged` | #A9713F / #E8C48A |
| `StoneSkin` | Earth | 2nd | - | 13 s | Boost defence | `Aegis_Halo` | `Ability_AoE` | #A9713F / #E8C48A |
| `Zap` | Electric | 1st | 90 | 7 s | - | `Torrent_Beam` | `Ability_Ranged` | #FFD91A / #FFFFFF |
| `Shock` | Electric | 2nd | 80 | 15 s | Stun | `Pillar_Nova` | `Ability_AoE` | #FFD91A / #FFFFFF |
| `IcicleToss` | Ice | 1st | 100 | 8 s | - | `Orb_Comet` | `Ability_Ranged` | #7FE3FF / #FFFFFF |
| `DeepFreeze` | Ice | 2nd | 80 | 15 s | Stun | `Pillar_Nova` | `Ability_AoE` | #7FE3FF / #FFFFFF |
| `Gust` | Wind | 1st | 90 | 7 s | - | `Vortex_Rain` | `Ability_Ranged` | #9FE8D2 / #FFFFFF |
| `Tailwind` | Wind | 2nd | - | 13 s | Boost attack | `Vortex_Rain` | `Ability_AoE` | #9FE8D2 / #FFFFFF |
| `IronBash` | Metal | 1st | 110 | 9 s | - | `Blitz_Slash` | `Ability_Melee` | #9AA7B8 / #F4F7FA |
| `SteelPlate` | Metal | 2nd | - | 14 s | Shield | `Aegis_Halo` | `Ability_AoE` | #9AA7B8 / #F4F7FA |
| `LavaLob` | Magma | 1st | 120 | 10 s | - | `Orb_Comet` | `Ability_Ranged` | #D92B0F / #FF9A1F |
| `Melt` | Magma | 2nd | 80 | 13 s | Burn | `Pillar_Nova` | `Ability_AoE` | #D92B0F / #FF9A1F |
| `StinkCloud` | Poison | 1st | 90 | 7 s | - | `Vortex_Rain` | `Ability_Ranged` | #8FD61F / #8A3FD1 |
| `ToxicSock` | Poison | 2nd | 80 | 13 s | Burn | `Orb_Comet` | `Ability_Ranged` | #8FD61F / #8A3FD1 |
| `BrightBeam` | Light | 1st | 100 | 8 s | - | `Torrent_Beam` | `Ability_Ranged` | #FFF3A0 / #FFFFFF |
| `GlowGuard` | Light | 2nd | - | 14 s | Shield | `Aegis_Halo` | `Ability_AoE` | #FFF3A0 / #FFFFFF |
| `NightSwipe` | Shadow | 1st | 110 | 9 s | - | `Blitz_Slash` | `Ability_Melee` | #4A2380 / #B06BFF |
| `DarkVeil` | Shadow | 2nd | - | 14 s | Shield | `Aegis_Halo` | `Ability_AoE` | #4A2380 / #B06BFF |
| `LoudNote` | Sound | 1st | 90 | 7 s | - | `Torrent_Beam` | `Ability_Ranged` | #FF4FA3 / #FFC2E2 |
| `BigBlast` | Sound | 2nd | 80 | 15 s | Stun | `Pillar_Nova` | `Ability_AoE` | #FF4FA3 / #FFC2E2 |
| `BrainWave` | Mind | 1st | 100 | 8 s | - | `Torrent_Beam` | `Ability_Ranged` | #C05CFF / #FFB8F5 |
| `CalmSip` | Mind | 2nd | - | 15 s | Heal | `Aegis_Halo` | `Ability_AoE` | #C05CFF / #FFB8F5 |
| `StarDrop` | Cosmic | 1st | 120 | 10 s | - | `Vortex_Rain` | `Ability_AoE` | #3B2FBF / #FF8AF0 |
| `GravityUp` | Cosmic | 2nd | - | 13 s | Boost attack | `Pillar_Nova` | `Ability_AoE` | #3B2FBF / #FF8AF0 |
| `Hustle` | Taco | meal | - | 15 s | Boost attack | `Aegis_Halo` | `Ability_AoE` | #FFB347 / #FFE9A8 |
| `BrainFreeze` | Ice Cream | meal | - | 15 s | Stun | `Vortex_Rain` | `Ability_AoE` | #8FE9FF / #FFC2E2 |
| `SpicyBreath` | Hot Sauce | meal | - | 15 s | Burn | `Torrent_Beam` | `Ability_Ranged` | #FF3B1F / #FFB01F |
| `LuckyShell` | Lucky Taco | meal | - | 15 s | Shield | `Aegis_Halo` | `Ability_AoE` | #5BD66B / #FFD84A |
| `Feast` | Golden Burger | meal | - | 15 s | Heal | `Aegis_Halo` | `Ability_AoE` | #FFC61A / #FFF3B0 |

## 3. Your list (VFX and animation)

**Smart order: build 6 family effects, then recolour them.** That covers all 36 powers.

| Family | Powers using it |
|---|---|
| `Aegis_Halo` | 10 |
| `Orb_Comet` | 6 |
| `Torrent_Beam` | 6 |
| `Pillar_Nova` | 5 |
| `Vortex_Rain` | 5 |
| `Blitz_Slash` | 4 |

1. **6 family effects**, each taking a primary and a secondary colour.
2. **36 power effects** in `ReplicatedStorage.VFX.Powers.[Power ID]`, spelled exactly as in section 2, with the Attributes `VisualFamily`, `Element`, `PrimaryColor`, `SecondaryColor`, `Duration`. Leave `Element` empty on the basic and meal powers.
3. **6 status effects that stay on the creature** (not in the rules yet): Burn 4 s, Stun 2 s, Shield 5 s, Boost attack 6 s, Boost defence 6 s, Heal one flash.
4. **48 animation clips**: 9 for each of the 5 rigs (45) and 3 for the egg. 20 of the 45 are combat clips.
5. **29 idle auras** for the 34 planned creatures, in `ReplicatedStorage.VFX.IdleAuras`:

| Rarity | Auras |
|---|---|
| Common | `Common_Earth`, `Common_Electric`, `Common_Fire`, `Common_Mind`, `Common_Nature`, `Common_Poison`, `Common_Water` |
| Uncommon | `Uncommon_Earth`, `Uncommon_Light`, `Uncommon_Nature` |
| Rare | `Rare_Earth`, `Rare_Electric`, `Rare_Fire`, `Rare_Ice`, `Rare_Water`, `Rare_Wind` |
| Epic | `Epic_Earth`, `Epic_Electric`, `Epic_Nature`, `Epic_Sound`, `Epic_Water` |
| Legendary | `Legendary_Earth`, `Legendary_Electric`, `Legendary_Magma`, `Legendary_Water` |
| Mythic | `Mythic_Cosmic`, `Mythic_Fire`, `Mythic_Shadow` |
| Secret | `Secret_Metal` |

Epic and up (13 of the 29) also show on eggs, so start there.

**Clips:** `Ability_AoE` carries 18 of the 36 powers, because no clip is made for support powers. Melee has only 3 (Leaf Whip, Iron Bash, Night Swipe).

**When the hit lands:** put the `TriggerVFX` marker on frame 7 for Free, 8 for Melee, 10 for Ranged and 11 for AoE (30 FPS). That is 0.23, 0.27, 0.33 and 0.37 s after the button.

## 4. What the mechanics need (Claude)

**Points 3 and 5 are done (2026-12-25).** The others describe the old numbers. First versions of the 36 power effects and 29 auras are built too: `assets/vfx/powers/BuildPowerVfx.luau`.

Test fights ran every element against every other in a copy of the battle rules, with simple automatic play. Real players will differ, so treat these as warnings, not exact numbers.

1. **Boosts do almost nothing.** "+25%" adds only 11% damage, about as much as the basic attack you gave up to use it. Wind, Earth and Cosmic, the three boost elements, come last.
2. **Shields and heals are too strong.** Light, Metal, Shadow, Water, Nature and Mind lead from level 5.
3. **Suggested numbers:** Boost 1.25x to 2.5x, Shield 15% to 8%, Heal 20% to 12%, Stun 1.5 s to 2 s, Burn 2% to 1.5% a second. With elements switched off, the gap between the best and worst element drops from 41 points of HP to 16.
4. **Hustle (Taco) is no help.** In mirror fights it won 3 of 30 at Common level 1 and 9 of 30 at Secret level 10. Brain Freeze won 15 and 9. Feast, Lucky Shell and Spicy Breath won 27 to 30.
5. **Hits land at once.** The server takes HP when the button is pressed, before the animation strikes. It should wait for the frames above.
6. **Level beats rarity.** A Common level 10 beats a Secret level 1 in 80% of fights. Stage power would add to that.
7. **Fights get longer:** about 24 s per creature at Common level 1, 57 s at Secret level 10. Three creatures each still fits in 4 minutes.
8. **Elements are uneven in the 34 creatures:** Fire, Water, Nature and Earth have 5 each, Electric 4, the other ten 1 each. So 24 of the 34 share only 10 powers.

## 5. To decide

- More secret recipes? There is only one.
- Spread elements more evenly over creatures 016 to 034, before their models are made?
- Support powers: share `Ability_AoE`, or a tenth clip `Ability_Support` for each rig (5 more clips)?
