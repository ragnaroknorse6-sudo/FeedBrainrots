# What is left to do

Checked against the notes, the settings files and the main place on 2026-12-24.
Tick a box when it is done. Animations, sounds and effects for each model are
listed in [ASSETS_NEEDED.md](ASSETS_NEEDED.md).

## 1. Models to add

Send a reference picture first; the model is built from it.

**Creatures that are plain blocks in the game now**
- [ ] SharkoPizzeria (Legendary)
- [ ] VolcanitoBubbolo (Legendary)
- [ ] CosmoSpaghettini (Mythic)
- [ ] GalactoMozzarello (Mythic)
- [ ] CroissantinoReale (Secret, from a food combo)

**Creatures that do not exist yet; another creature is given instead**
- [ ] Boss's own creature (now a random Legendary)
- [ ] Rebirth 3 creature (now a random Mythic)
- [ ] Monthly day 7 login creature

**Objects made from simple shapes now**
- [ ] Boss burger, a giant hamburger with legs
- [ ] Foam Hammer
- [ ] Goo Trap
- [ ] Food stand in each base
- [ ] Six egg carts, for 3, 6, 9, 12, 18 and 24 capsules

**Smaller or optional**
- [ ] Lucky Taco (uses the normal taco)
- [ ] Decoy (now a copy of your rarest creature)
- [ ] Creature trips: signpost or small airship
- [ ] Creature fusion machine

**Folders in `assets/creatures` that no creature in the game uses**
- [ ] Decide: CathedralDragon, DemonBeast, IPadKid, PastelPlanet, PizzaChef.
      Some could fill the gaps above. All five are admin-only creatures since 2026-12-30
      (placeholder rarity, element, food); only DemonBeast has its model in the place,
      the other four show as a block until uploaded.
- [ ] A DemonBeast is standing in the main place, probably live too. Keep it or remove it?

## 2. Pictures to add

- [ ] Loading screen logo
- [ ] Spin wheel picture (drawn from plain shapes now)
- [ ] Tutorial arrow strip (plain line now)
- [ ] Bubble sparkle (Roblox's default now)

## 3. Animations and sounds

- [ ] Idle, Walk, Eat and Happy for every creature except SunMoonKing
- [ ] Clips for the boss burger, hammer and trap, once their models exist
- [ ] Listen to all sounds and set the loudness (never balanced by ear)

## 4. Things only you can create on Roblox

These have no id yet, so nobody can buy them.
- [ ] 6 passes: 2x Cash 199, Auto Collect 149, Auto Feeder 249, Extra Slots 179,
      VIP 299, Fast Steal 99
- [ ] 5 gem packs: 25, 99, 249, 499 and 999 Robux
- [ ] 8 shared price products: 10, 15, 25, 49, 99, 199, 399 and 799 Robux
- [ ] Roblox group (its gift is hidden until then)
- [ ] Webhook address for reports
- [ ] Declare paid random items in the maturity questionnaire
- [ ] Check the Hunyuan3D licence (used for the taco)

## 5. Numbers to decide

All of these are guesses for now.
- [ ] Cash, Gem and Robux prices, including carts, incubators and upgrades
- [ ] Rewards: gifts, quests, Index, login days, spin wheel
- [ ] Odds: luck streak, Luck Fever, mutations, spin wheel
- [ ] Rebirth: prices, titles, skills. Aim is about 1 hour for the first one
- [ ] Jetpack fuel from eating food (off now)
- [ ] Limited dates and gift codes

## 6. Changes to make

- [x] Arena ground is grass on every arena
- [x] The 6 big floating island pools can be swum in; the other 30 are puddles 4 to 7 studs wide and stay painted
- [x] The 4 small ponds pull swimmers but do not float them
- [ ] Shop design, and it is cramped on phones
- [ ] Food stalls on the island, with a check that the buyer is standing there
- [x] Waterpark games on the existing slides, course and diving tower
- [ ] Waterpark: things to do in its nine empty plots (needs pictures from the user)
- [ ] Waterpark games: real start and target models instead of plain discs; two-player test
- [x] Leaderboards (5), weekly steals prize and Master Thief title
- [ ] VIP lounge
- [ ] Visit and like bases: visit other bases, leave a like, the most liked base gets a crown. Wait: the user will say exactly how it should work

## 7. Not tested yet

- [ ] A real phone and a tablet; a gamepad
- [ ] A live server (version 385 went live 2026-12-24)
- [ ] A real Robux purchase
- [ ] Leaving and rejoining on a real save
- [ ] Two players: fused creatures, trips, carts, waterpark slides, locked bases
- [ ] New waterpark slides (2026-12-25) on a phone and with several players
- [ ] The other 9 arena ponds, and the water with several players or on a phone
- [ ] Kick, ban, unban, and the weekly reset
- [ ] First rebirth timed with a real player

## 8. Ideas, not started

- [x] Element team bonuses
- [x] Travelling merchant (still needs a model)
- [ ] Volcano, Ocean and Space islands
- [ ] Hats and collars for creatures
- [ ] Guild sanctuary

## Six-arena map (2026-12-24)
- [ ] Raise the player cap in the Creator Hub from 24 to as many as 48, if wanted
- [ ] Try the bigger map on a phone, and with several players

## Duel arena island (2026-12-24)
- [x] Import the reshaped open slides (`DUEL_OPEN_SLIDES.glb`), swap them in and ride-test them
- [x] Lower stand aisles: last steps stop at the slide exits
- [ ] Land on the arena island by jetpack in the live game (solid ground, pool floor are live since v422)
- [ ] Arena water on a phone and with several players (wider ring and 8 fountains since 2026-12-25, frame rate too)
- [ ] Launch off both new arena pads, and look at the arena's map pin
- [ ] Play a practice duel by hand from the debug panel, and tune its length (about 2 minutes against the dummy with level 1 creatures)
- [ ] Test the island on a phone and with several players
- [ ] Publish (needs the user's OK)
- [ ] Duels by stage: matchmaking from hatching on, power by stage 1 to 3 (docs/DUEL_PLAN.md section 6). Waiting for the user to upload the stage models and mutation rules

## Growth stages and 10 mutations (2026-12-25)
- [ ] Stage models, as `<modelName>_Stage1` to `_Stage3` in `ServerStorage.Creatures`
- [ ] Mutation kits (crystals, vines, plates); colours and particles stand in
- [ ] Stages on a real phone; another player seeing a shown photo card at its stage
- [ ] Foods for the mutations that have none
- [ ] Publish (needs the user's OK; shut down old servers, they can't load the new saves)
- [ ] Look at the 36 power effects and 29 auras (built from code, never seen playing); DU7 has to play them. Replace with the user's own where wanted

## Trophies (2026-12-25)
- [ ] Time how many trophies a real hour of play gives, then set `Config.Trophies` (120 for the first rebirth is a guess)
- [ ] Trophies for winning real duels: `TrophyService.award(player, "DuelWin")`, once matchmaking exists
- [ ] See trophies come in from a real delivery, hatch and order; the rebirth window on a phone
- [ ] Mutation battle boosts (health, attack, speed, cooldown): numbers from the user, built with the Duels session

## UI styles and God Mode (2026-12-26)
- Rejoin with a real save and see the chosen UI style come back; try the styles on a real phone.
- Swipe between the UI STYLE pages on a real phone (Studio cannot send a swipe; the buttons are tested).
- Labels in the world (creature names, XP bars) keep the Classic look in every style.
- God Mode numbers (`Config.Hype`) are placeholders; try the collect bonus in play.
- Not in the game, only in the previews: egg smash, brain feed, and each draft's own HUD placement.

## Playtest fixes (2026-12-27)

Tested in Studio (desktop): diving ladder, board bounce and dive, bench sit, stamina drain, bow meter, ammo dots, unit tests (334 pass).
Not yet tried: sprint pull-back under real lag, Android JET button, phone wall fling, camera under floors, arrow aim by eye, other four ladders, tree trunk collision.

- [ ] Collect pad: swap in the user's model (waiting for the file)
- [ ] Overhead text and pet level bar (need a screenshot of the problem)
- [ ] Publish the place, then check the phone items on a phone
- Food, powers and mutations: screens, food model import and duel tuning; see docs/FOOD_POWERS_PLAN.md.

## Food and powers spec (built 2026-12-27, tested in Studio)

- [x] 337 tests pass; feeding, combo, throw warning, practice duel and weather badges checked in a playtest (2026-12-27)
- [x] Old scripts are in ServerStorage.Backup_FoodPower
- [ ] Several food pictures in the food dock were blank in that playtest
- [ ] Set DataMockInStudio back to false after checking, then publish (the v20 wipe cannot be undone)
- [ ] No duel hit effects exist yet, so element colours tint only the power buttons

## Creature lines (2026-12-27)
- [ ] docs/DESIGN_BOOK.md and docs/ANIM_VFX_BOOK.md: waiting for the user's changes (lines 012-034 are drafts)
- [ ] Line 001 built (assets/models/creatures/001): not imported into Studio; combat, evolution and egg clips and all VFX not made
- [ ] Lines 002-034: models not built

## Arena 1v1 (docs/COMBAT_DECISIONS.md)

- [x] Built 2026-12-28, not committed or published: queue, pick screen, countdown, fight, ultimate and clash bars, ranks. Tested in Studio against the bot on a laptop size and an iPhone 14 size; 355 tests pass
- [ ] A match between two real players (Studio: Test > 2 players), casual and ranked, with rating changes
- [ ] A real phone, a gamepad, and real lag
- [ ] Look by eye at the damage numbers and the closing ring (the capture tool can't show them)
- [ ] Tune the numbers in Config.Arena: match length, bonuses, ultimate charge
- [ ] Owner decides: 3v3, season pass items, attack cue look, the five powers without an effect (Stone Skin, Tailwind, Gravity Up, Sugar Rush, Party Night)
- [ ] Owner decides: single-food powers have no place in a fight now (2 element powers and 2 combo powers)
- [ ] Real ability effects and an ultimate per creature line; placeholders now
- [ ] Creatures without a model show as a block
- [ ] Matching is within one server only; no seasons, leaderboard, cosmetics or reports
- [ ] Trophies for duel wins (see Trophies)
- Decided 2026-12-27: no cash or gem reward yet; some island jobs count arena fights

## 001 Lunar Drakino (assets/creatures/LunarDrakino)

- [x] 2026-12-29: egg and 3 stages modelled, rigged, 33 clips and FBX files; effects builder written
- [x] 4 models and glow maps uploaded, imported and checked in a Studio test place 2026-12-29: scale, facing, textures, attachments; clips spot-checked as still poses (roblox/*.rbxm, ids in roblox/LunarDrakino.ids.json)
- [x] 33 Drakino animations uploaded 2026-12-29 from the private test experience "Drakino Import Test" (ids in roblox/LunarDrakino.ids.json); all load and play in a playtest, effect markers fire
- [ ] The animation FBX files still have paws dipping 0.1-0.6 studs into the floor; the Roblox clips fix it (scripts/plant.luau)
- [x] Drakino is in the game for admins only, 2026-12-30 (`adminOnly` in Config.Creatures): 3 stages in ServerStorage.Creatures, Idle and Walk play on the base, stands in the arena. Place saved as version 508, not published
- [ ] Drakino release: price, team, egg model on the incubator
- [x] 2026-12-31: game code plays the effects of 001, 003 and 004 (Config.CreatureFx, CreatureFxService, FxPlayer, CreatureFx, CreatureFxController): arena moves and ultimates, happy after a meal, new stage, Apex aura. In the main place, not published. Played on PC at Apex; 356/356 specs
- [x] Star Drop rebuilt, uploaded (27 textures, 9 meshes; ids in vfx/kit/drakino_star_drop.ids.json) and played in Studio at 60 fps on PC, 2026-12-29
- [x] Other 11 Drakino effects rebuilt in the picked mix and played in Studio on PC, 2026-12-29 (vfx/build_drakino_set.py, kits in vfx/kit, no new uploads); look approved by the user 2026-12-29
- [x] Drakino effects measured again with the slower clips, 2026-12-30: 56-59 fps on PC
- [ ] Test the effects of 001, 003 and 004 on a phone, with real opponents, and arena moves at Baby and Grown size
- [ ] Gravity Up is "Soon" in the arena, so its effect and any other locked power never play
- [ ] Not used yet, the game has no place for them: egg models, egg hatch and evolve-to-Baby effects, run trails, paw star. Fed creatures keep sliding along their path while they eat
- [ ] After kits change: run assets/creatures/pacing/game_fx.py and put the timelines into ServerStorage.CreatureFx.<creature>.<effect>.Timeline. Imported models: remove the RBX_ReimportId attribute (it stops BubbleService) and keep RootPart tiny (it lifts the creature off the floor)
- [ ] Animations for food reactions, combo unlock, status effects and the three evolutions (sections 4 and 6)
- [ ] All 15 mutations at all 4 stages
- [ ] Hidden sides of the tail and legs have soft paint; Apex has 10,416 triangles with halo and ring

## 003 Cometclaw (assets/creatures/Cometclaw)

- [x] 2026-12-30: egg (1,405 triangles), Baby (3,500), Grown (now 4,388) and Apex (now 9,342) modelled, painted, rigged and exported; FBX files re-imported and joints bent in Blender. Approved
- [ ] Stance: the text says the knuckles rest on the ground, the sheets show claws hanging above it. Built like the sheets
- [x] 2026-12-30: 33 clips built and exported (3 egg, 10 per pet; scripts/animate.py), previews in videos/. Approved; never played in Roblox
- [x] 2026-12-30: Grown (4,388 triangles) and Apex (9,342) cut free under the arms and closed, clips and videos rebuilt
- [x] Effects: all 12 built in the picked mix and exported 2026-12-30 (vfx/build_cometclaw_set.py, vfx/kit, videos/vfx), approved by the user 2026-12-30. Never run in Roblox; phone cost unmeasured (up to about 1,040 burst particles). Battle moves are sized for the Apex only
- [x] 2026-12-30, all three new creatures (001, 003, 004): clips re-timed to 60 FPS and about twice as long, hits on the duel windups (0.6 / 0.7 / 0.75 / 0.8 s), effects slowed to match with a longer fade (assets/creatures/pacing)
- [x] 2026-12-31: the arena lets a full-length clip play out; the build-up is sped up to land on the duel windup, ultimates of 001, 003 and 004 take 2.4-2.5 s from the last bar instead of 1.4 s
- [x] 2026-12-30, 001/003/004 uploaded and tested in the private test place "Drakino Import Test" (saved as version 7): 12 models, 99 clips at 60 FPS, 36 effects. All clips load at the planned length, all effects clean themselves up, 56-60 fps on this PC (ids in <creature>/roblox/*.ids.json, recordings in <creature>/videos/InRoblox.mp4)
- [x] 2026-12-31: the main game uses the slow 60 FPS clips for all three
- [x] 2026-12-31: the game's own player never touches the camera or the screen tint
- [x] 2026-12-31: Cometclaw has a Config entry (admin only, placeholder numbers) and is in the main place
- [ ] Cometclaw: real rarity, income and favourite food

## 004 Orrery Forgemaster (assets/creatures/OrreryForgemaster)

- [x] 2026-12-30: egg (1,494 triangles), Baby, Grown and Apex modelled, painted, rigged and exported; FBX files re-imported and checked in Blender, joints bent without holes
- [x] Config entry (admin only), 2026-12-30
- [x] 2026-12-30: 33 clips built and exported (3 egg, 10 per pet; scripts/animate.py), previews in videos/
- [ ] Effects in the picked mix: all 12 built at the bigger size and exported 2026-12-30 (vfx/kit, videos/vfx), approved by the user 2026-12-30. Never run in Roblox: phone cost is unmeasured (Ultimate peaks near 700 burst particles; Ultimate and Evolve to Apex are the heaviest). Battle moves are sized for the Apex only
- [x] Uploaded and tested in the private test place, 2026-12-30
- [x] 2026-12-31: imported into the main place, admin only
- [x] Ultimate freeze fixed, 2026-12-30: debris no longer uses the physics engine in any 001/003/004 effect; slowest frame 140-220 ms before, 25-40 ms after. Run assets/creatures/pacing/debris.py after every kit export (studio_kit.js writes the physics version)
- [ ] Shock domes look redder in Roblox than in the preview
- [x] Drakino effects: streak sparks turned to lie along their path, 2026-12-30 (local files, not uploaded)
- [ ] To be turned by script in the game, not in the clips: Apex rings, egg gear band. The egg's loose bolt hops with the egg because it shares RootBone
- [ ] Orrery animations for food reactions, status effects and the three evolutions (sections 4 and 6)
- [ ] Try the Apex on a phone
- [ ] Small paint flaws: Grown's teal stripe makes a V where the front and side pictures disagree; faint smudge under Baby's key

## Friend gifts (2026-12-31)
Friends > Give a gift: creatures, capsules, food, Sky Bow, trails, skins and jetpacks to a Roblox
friend in the same server (`FriendGiftService`, `Config.FriendGifts`). Live in v517, merged to main (4ddf155).
- [ ] Try with two real accounts that are friends (the friend and policy checks are off in Studio)
- [ ] Try the window on a phone, and tap through it from the Friends window by hand
- [x] Partial food gifts and Cash gifts live in v520 (2027-01-01)
- [ ] See the Cash row on a PC and a phone screen (two buttons in one row)
- [ ] Cash passed back through a third player is not blocked
- [x] A creature can't go back, by gift or steal, to someone who had it before their latest rebirth (`pastOwners`, `FriendGift.mayOwn`)
