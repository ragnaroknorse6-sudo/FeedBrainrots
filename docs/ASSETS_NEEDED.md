# Assets still needed

Everything the game needs that code can't make: models, animations, sounds and
visual effects. The mechanics work without them, using plain stand-ins. For each
model: get a reference picture from the user first, then build it.

Animation names: Idle, Walk, Eat and Happy for creatures unless noted.

## 1. Already in the game, using a stand-in

| Thing | Model | Animation | Sound (SFX) | Effect (VFX) |
|---|---|---|---|---|
| SharkoPizzeria (Legendary) | Needed | Idle, Walk, Eat, Happy | Bite, happy call | None |
| VolcanitoBubbolo (Legendary) | Needed | Idle, Walk, Eat, Happy | Rumble, happy call | Small lava bubbles |
| CosmoSpaghettini (Mythic) | Needed | Idle, Walk, Eat, Happy | Space hum | Star dust |
| GalactoMozzarello (Mythic) | Needed | Idle, Walk, Eat, Happy | Space hum | Orbiting rings |
| CroissantinoReale (Secret) | Needed | Idle, Walk, Eat, Happy | Royal fanfare | Golden glow |
| Boss burger | Needed | Idle, Bite, Defeated | Have a roar; needs bite and defeat | Crumbs, defeat burst |
| Foam Hammer | Needed | Swing | Swing, squeaky hit | Hit stars |
| Goo Trap | Needed | Snap | Splat | Goo splash |
| Food stand | Needed | None | None | None |
| Other creatures | Done | Only the Sun Moon King has clips | Only the Sun Moon King and Gill-O-Watt | None |

## 2. New mechanics (added 2026-12-24)

| Mechanic | Model | Animation | Sound (SFX) | Effect (VFX) |
|---|---|---|---|---|
| Creature fusion | Optional fusion machine | Three creatures spin into one | Charge-up, fuse burst | Swirl, golden flash |
| Pops speed up eggs | None | Egg wobble on each pop | Soft tick | Spark on the egg |
| Top poppers | None | None | Short fanfare | Crown over the winner |
| Rebirth skill tree | None (icons only) | None | Skill bought | Glow on the skill |
| Auto-sell | None | None | Have the cash sound | None |
| Expeditions | Signpost or small airship for the base | Creature leaves and returns | Leave, return with loot | Dust, loot sparkle |
| Element team bonuses | None (element icons) | None | Bonus switched on | Coloured aura per element |
| Travelling merchant | Merchant character, cart (a purple block now) | Idle, Wave, Leave | Bell on arrival, greeting | Smoke puff |

## 3. Planned, not built

| Mechanic | Model | Animation | Sound (SFX) | Effect (VFX) |
|---|---|---|---|---|
| Volcano, Ocean and Space islands | Island, generator and props for each | Moving props | Background sound for each | Lava, bubbles, stars |
| Creature hats and collars | 8 to 10 items | None | Equip | Sparkle by rarity |
| Exclusive boss creature | Needed | Idle, Walk, Eat, Happy | Own call | Own aura |
| Exclusive rebirth 3 creature | Needed | Idle, Walk, Eat, Happy | Own call | Own aura |
| Monthly day 7 creature | One each month | Idle, Walk, Eat, Happy | Own call | None |
| Guild sanctuary | Shared building | None | None | None |

## Travelling merchant: model brief

- Who: a wandering trader who visits every 20 minutes for 5 minutes, at one of 7 places, and sells 3 discounted items (tacos, ice creams, hot sauces, a Golden Burger, 2x Cash).
- Parts: the trader (about 6 studs tall) and a small stall or cart beside him, one Model.
- Size: up to 12 wide, 10 deep, 11 tall (studs). Flat bottom at ground level.
- Facing: front to -Z in Roblox.
- In Studio: a Model named `MerchantModel` in ServerStorage. The game then uses it instead of the purple block.
- Later: Idle and Wave animations (needs a rig), a bell on arrival, a smoke puff.

## Hub park and daily activities: model briefs (2026-12-26)

The user makes these 29. Sizes are width x depth x height in studs (a player is about 5.5 tall). Real scale, flat bottom at the origin, front to -Z in Roblox, plain colours to match the map, no invisible collision needed. FBX or GLB, one file each. Triangles are targets.

| Stage | Name | What | Size | Triangles |
|---|---|---|---|---|
| 1 | GiantTree | Treehouse tree: door in a hollow trunk, spiral climb outside, lookout deck, leaves, open slide to the ground. Separate objects: Trunk, Stairs, Deck, Leaves, Slide. Steps at most 1 high and 6 wide, door 8 wide and 10 tall, slide channel 6 wide, no leaves lower than 60. Exact measurements below | trunk 24 across, leaves 100 across, 120 tall | 15,000 |
| 1 | BigTree | Normal big tree | 30 x 30 x 40 | 2,500 |
| 1 | Bench | For 3 people, seat 2 high | 9 x 3 x 4.5 | 800 |
| 1 | Swing | Frame, and the hanging seat as its own object with the origin at the top bar | 12 x 8 x 12 | 1,200 |
| 2 | FishingRod | Origin at the grip | 7 long | 800 |
| 2 | Bobber | Float on the water | 1 x 1 x 1.5 | 200 |
| 2 | Fish1 to Fish5 | Five silly brainrot fish: common, uncommon, rare, epic, legendary | 3 long | 1,000 each |
| 2 | GoldenFish | The rarest catch | 4 long | 1,500 |
| 2 | JunkBoot, JunkCan, JunkPhone | Funny junk | 2 long | 400 each |
| 3 | GardenBed | Raised bed with soil | 12 x 6 x 2 | 500 |
| 3 | GardenFence | One straight piece, repeats end to end | 8 x 1 x 4 | 300 |
| 3 | Sprout | Newly planted | 1.5 x 1.5 x 1.5 | 200 |
| 3 | GrownPlant | Bush with 3 bare spots; the game hangs its existing foods there | 4 x 4 x 5 | 800 |
| 3 | SeedBag | | 1.5 x 1 x 2 | 300 |
| 3 | WateringCan | Origin at the handle | 2.5 x 1.5 x 2 | 500 |
| 4 | Shovel | Origin at the grip | 5 long | 400 |
| 4 | DirtMound | Dig spot | 5 x 5 x 1.5 | 300 |
| 4 | TreasureChest | Lid as its own object, origin at the hinge | 4 x 3 x 3 | 1,000 |
| 5 | ObbyStart | Start arch | 20 x 4 x 16 | 1,500 |
| 5 | ObbyFinish | Finish podium with a trophy | 16 x 16 x 14 | 2,000 |
| 5 | ObbyPlatform | Standard floating platform, flat top | 12 x 12 x 3 | 500 |
| 5 | ObbyBouncer | Bouncy pad | 8 x 8 x 3 | 500 |
| 5 | ObbyFlag | Checkpoint flag | 2 x 2 x 9 | 300 |

Already have: lantern, mushrooms, flowers, path tiles, small trees, all foods.

GiantTree measurements (studs):
- Trunk: 24 across, hollow room 16 across and 14 tall, door 8 wide x 10 tall at the front.
- Stairs: 45 steps, each 6 wide x 2 deep x 1 high, one turn round the outside, starting beside the door (36 across with the trunk).
- Deck: ring 44 across, 1 thick, floor at 45. Gap 6 x 14 over the top of the stairs. Railing 3 high, with a 6 wide opening for the slide.
- Slide: channel 6 wide inside, walls 2 high, starts at the right edge of the deck at 45, runs 64 outwards, ends 1 above the ground.
- Leaves: 100 across, from 60 up to 120.
- Triangles: trunk 4,000, stairs 2,000, deck 2,500, leaves 5,500, slide 1,000.
