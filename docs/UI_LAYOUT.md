# UI layout list

What is on screen today, where it sits and how it behaves. Read from the code on 2026-12-23, not measured in Studio.
Use the ids (T1, L3...) to say what to move, restyle, merge or remove.

Sizes are width x height in pixels on a PC-size screen. "Phone" means a screen at most 500 px high (`Config.CompactHud`).

## Top centre (always on)

| Id | Piece | Place | Size | How it behaves |
|---|---|---|---|---|
| T1 | Cash and cash per second | 4 px from top | 220 x 58 | Counts up to the new amount |
| T2 | Next wave countdown and arrow | 70 px from top | 260 x 34, arrow 34 | Arrow turns towards the nearest generator; reads "Bubbles incoming!" at zero |
| T3 | Speed Points | 144 px from top | 180 x 30 | Updates as points are earned |
| T4 | Walk speed meter | 178 px from top | 180 x 24 | Adds the time left while a boost runs |
| T5 | Event countdown | 206 px from top | 260 x 26 | Next event, or the live event's time left |

## Left menu (always on)

Every button is 120 x 52, in a 3-column block that starts a little above the middle of the left edge.
On a phone each is 60 x 40, in the top left corner.

| Id | Button | Column, row | Opens |
|---|---|---|---|
| L1 | Inventory | 1, 1 | Inventory window |
| L2 | Creatures | 1, 2 | Creatures window |
| L3 | Shop | 1, 3 | Shop window |
| L4 | Speed | 1, 4 | Small speed panel beside the menu |
| L5 | Rebirth | 1, 5 | Rebirth window |
| L6 | Gifts | 2, 2 | Playtime gifts window |
| L7 | Daily | 2, 3 | Daily login window |
| L8 | Spin | 2, 4 | Spin wheel window |
| L9 | Quests | 2, 5 | Quests window |
| L10 | Index | 3, 2 | Creature collection window |
| L11 | Settings | 3, 3 | Settings and codes window |
| L12 | Friends | 3, 4 | Friends window |
| L13 | Starter offer | 3, 5 | The offer; only while it lasts |

## Right side (always on)

Starts 170 px from the right edge, just below the middle.

| Id | Piece | Size | How it behaves |
|---|---|---|---|
| R1 | Tear Tokens count | 150 x 40 | Text only |
| R2 | Goo Trap button | 150 x 40 | Places a trap; the price is on the button |
| R3 | Decoy button | 150 x 40 | Places a decoy; the price is on the button |

## Bottom centre

| Id | Piece | Place | Size | Shows when |
|---|---|---|---|---|
| B1 | Item hotbar (Roblox's own) | Bottom edge | Roblox default | Always; hidden on a phone while some windows are open |
| B2 | Blaster charge bar | 90 px up | 200 x 16 | Blaster held |
| B3 | Bow draw bar | 90 px up | 200 x 16 | While drawing the bow |
| B4 | Jetpack fuel bar | 130 px up | 200 x 14 | Jetpack equipped; changes colour when low |
| B5 | Held food name and count | 150 px up | 260 x 36 | Food held |
| B6 | Eat hint | Above B5 | - | Food held, not on touch |
| B7 | Capsule slots | 150 px up | 54 high | You have capsules |
| B8 | Offer card | 190 px up | 380 x 130 | An offer slides in |

## Touch buttons (bottom right, round)

| Id | Button | Shows when |
|---|---|---|
| M1 | Dash | Always on touch; shows its cooldown in seconds |
| M2 | THROW | Food held |
| M3 | EAT | Food held |
| M4 | FIRE | Blaster or Bow held |
| M5 | JET | Jetpack equipped; right side, just below the middle |
| M6 | Parachute left, right, glide, chute | Parachuting; left/right at bottom left, the others at the right |

## Centre and full screen (only when something happens)

| Id | Piece | Shows when |
|---|---|---|
| C1 | Crosshair and aim hint | Aiming; always on touch while a weapon is held |
| C2 | Boss hunger bar and top feeders | Boss is active; 8 px from top, 420 x 30 bar |
| C3 | Announcement banner | Server news; slides in at 12% down |
| C4 | Toast message | Small notices; 19% down |
| C5 | Tutorial step, arrow and beam | During the tutorial; text 250 px from top, 440 x 40 |
| C6 | Steal alarm | Someone steals from you; red edges, message at 36% down, 3D arrow |
| C7 | Rare pop reveal | Popping a rare bubble; full-screen glow and 3D creature |
| C8 | Mutation reveal | A creature mutates; full screen |

## Windows (centre, opened by a button)

| Id | Window | Share of screen | Inside |
|---|---|---|---|
| W1 | Shop | 62% x 70% | Tabs down the left: Weapon, Trail, Skin, Jetpack, Base Lock, Speed, Boosts, Passes, Gems |
| W2 | Inventory | 62% x 80% | One scrolling list: Weapons, Food, Trails, Weapon skins, Jetpacks, Active boosts, Passes, Upgrades |
| W3 | Creatures | 50% x 65% | Your creatures, each with Sell |
| W4 | Speed | 210 x 150 px | Tier, next upgrade, potion, fastest players |
| W5 | Rebirth | 64% x 88% | Rebirth |
| W6 | Gifts | 64% x 88% | Playtime gift cards |
| W7 | Daily | 64% x 88% | Login reward cards |
| W8 | Spin | 64% x 88% | The wheel |
| W9 | Quests | 64% x 88% | Quests |
| W10 | Index | 64% x 88% | Creature grid with a 3D preview |
| W11 | Settings | 42% x 70% | Settings and code box |
| W12 | Friends | 42% x 72% | Friends |
| W13 | Creature card | 40% x 80% | Opens by tapping a creature |
| W14 | Offline earnings | 460 x 320 px | Opens by itself |
| W15 | Update log | 42% x 66% | Opens by itself |

## Floating in the world

| Id | Piece | Where |
|---|---|---|
| F1 | Lock countdown | Over the base door |
| F2 | Cash waiting | Over the collect pad |
| F3 | Pop-up numbers (cash, speed, combo) | Where they are earned |
| F4 | Name tags, creature XP bars, LEVEL UP | Over players and creatures |

## Admins and testing only

Admin button (bottom left) and DEBUG panel (top right).

## Spots that collide in the current numbers

1. C2 (boss bar) sits on top of T1 (cash).
2. C3 (banner) and C4 (toast) fall on T2 to T5 on most screens.
3. B7 (capsule slots) covers B6 (eat hint) when you hold food.
4. B8 (offer card) covers the top of B7 and B6.

## Look today

- Shared style: cream panels, orange headers, bright buttons, thick dark outlines, Fredoka One font (`Config.UiTheme`).
- Shop, Creatures and Speed use their own older purple style, so they do not match the other windows.
- Uploaded UI art (buttons, frames, 21 icons) is listed in `Config.UiAssets`.
