# Animation and VFX book (draft, 2026-12-27)

One idea: **bodies act, effects explain.** Every action reads as anticipate, act, settle. Effects are flat shapes and particles in one main and one accent colour. 30 FPS.

## 1. Evolution (egg to apex)
Shared timing, so it can be coded once. The line's own "moment" (docs/DESIGN_BOOK.md) plays in frames 30-60.

| Change | Frames | Beats | Shared VFX |
|---|---|---|---|
| Egg to Baby | 60 | 1-18 wobble, 19-29 cracks, 30 burst, 31-60 moment | crack light, shell chips |
| Baby to Adult | 75 | 1-20 curl, 21-29 glow to white, 30 swap, 31-75 moment | rising ring, element motes |
| Adult to Apex | 90 | 1-20 lift off, 21-29 white, 30 swap, 31-60 moment, 61-90 pose | light pillar, ground circle, camera dip |

The model swaps at frame 30 while fully white, so the swap is never seen.

## 2. Mutations: one look, one animation, one VFX each
The kit (look) is in docs/MUTATION_PLAN.md. The animation is a 30-frame flourish that plays on gaining it and now and then while idle. Aura size grows with stage: egg 1, baby 2, adult 3, apex 4.

| Mutation | Flourish | Aura | Burst on gain |
|---|---|---|---|
| Overgrown | stretches, leaves unfurl | drifting leaves | vines spiral up |
| Gilded | proud chin-up turn | gold glints | gold sheet sweeps over |
| Toxic | jiggle, drip shake | rising bubbles | green splash |
| Frozen | shiver, breath puff | snowflakes | ice shell shatters |
| Ancient | slow deep bow | orbiting rune stones | rune circle stamps |
| Mecha | panel snap, head swivel | cyan scan line | parts fly in and bolt |
| Voidtouched | flicker, half fade | falling-upward shards | rift opens and closes |
| Cosmic | slow spin | orbiting planets | star implosion |
| Prismatic | shimmer twirl | rainbow glints | beam splits seven ways |
| Celestial | wings-wide float | halo and feathers | pillar of soft gold |
| Genesis, Supernova, Eclipse, Nebula, Singularity | as their legendary food effect | keep Config.MutationFx | |

## 3. Loops (every creature)
| Clip | Frames | Keys | VFX |
|---|---|---|---|
| Idle | 60 loop | 1 rest, 15 breathe in, 30 head tilt and tail sway, 45 breathe out, 60 rest | element mote every 2 s |
| Walk | 30 loop | 1 contact, 8 passing, 16 contact other side, 23 passing | footstep puff on 1 and 16 |
| Run | 20 loop | 1 gather, 6 push, 11 airborne stretch, 16 land | dust and element trail |
| Happy | 45 | hop, spin, land | hearts |
| Eat | 50 | 1-12 dip, 13-38 three chomps, 39-50 swallow | food crumbs, then the food's effect on frame 39 |

## 4. Food: what happens on the swallow
| Food | Power | Swallow VFX |
|---|---|---|
| Bread Crumb | Crumb Toss | golden crumbs hop off |
| Taco | Shell Up | taco-shell dome flashes |
| Banana | Slip Kick | yellow swoosh at the feet |
| Noodles | Slurp | noodle ribbon spiral |
| Ice Cream | Frost Jab | cold breath and snowflake |
| Hot Sauce | Pepper Burst | red face, steam jets |
| Sushi | Blade Roll | two slash arcs |
| Pizza | Cheese Wall | stretchy cheese rises |
| Energy Soda | Sugar Rush | fizz and speed lines |
| Dragon Fruit | Dragon Breath | pink flame hiccup |
| Golden Burger | Golden Age | gold rays |
| Star Candy | Supernova | star pop |
| Moon Cheese | Eclipse | crescent passes across |
| Nebula Smoothie | Nebula Veil | violet mist wraps |
| Black Hole Donut | Event Horizon | pulls light in, then out |

## 5. Combos: 45-frame unlock move
Keys: 1 both food icons orbit, 15 they collide, 16-30 creature rears up, 31-45 effect and settle.

| Combo | VFX |
|---|---|
| Street Feast | ring of plates and steam |
| Sweet Slip | frozen banana slide trail |
| Snack Box | box opens, snacks rain |
| Spicy Taco | burning shell arc |
| Fire Roll | rolling flame wheel |
| Party Night | disco beams and confetti |
| Tropical Inferno | palm-shaped fire burst |
| Cosmic Diner | neon saucer drops food |
| Starfall | stars fall into a dark ring |
| Big Bang | all five colours collapse, white flash |

## 6. Status effects (over any creature)
| Status | Body | VFX |
|---|---|---|
| Burn | flinch every second | small flames and smoke |
| Stun | head loops, no movement | three circling stars |
| Shield | braced stance | see-through dome, cracks as it ends |
| Heal | chest lifts | green plus motes rising |
| Boost | bouncy, faster idle | upward arrows and aura |
| Cleanse | shake off | water ripple wipes flames |

## 7. Worked example: line 001 keyframes
Rendered sheet: docs/creatures/001_LUNAR_DRAKINO/images/001_Keyframes.png. New clips for other lines follow this format.

| Clip | Frame | Pose |
|---|---|---|
| Idle | 1 / 30 / 60 | rest / head up, wings lift, tail swings / rest |
| Walk | 1 / 8 / 16 / 23 | left front and right back forward / pass / mirrored / pass |
| Run | 1 / 6 / 11 / 16 | crouch / push / stretched, wings back / land |
| Eat | 1 / 12 / 20 / 28 / 50 | rest / head down / jaw open / jaw shut / head up |
