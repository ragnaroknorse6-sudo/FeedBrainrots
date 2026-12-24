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
