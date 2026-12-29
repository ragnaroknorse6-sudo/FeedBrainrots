# Arena combat: decisions so far

The owner is choosing each mechanic in turn. Do not build until every round is
answered. This file wins over the Final Build Document and the Combat Overhaul
Spec where they disagree.

## Decided 2026-12-28

1. Flow: real time. Ultimates pause the fight for a readable parry moment.
2. Kit: basic attack, 2 elemental powers (from the creature's element), 2 food
   combo powers, 1 ultimate. So the "one combo equipped" rule must become two.
3. Energy: every ability has a fixed energy cost; the ultimate costs none.
   - Cooldowns are dynamic, so a player never runs out of abilities.
   - Parrying and dodging fill energy. Pressing dodge costs energy;
     counter-attacking does not.
   - A player can use the foe's cooldown to charge energy or charge an ability.
   - Counter-attack windows are small and narrow gradually with rank.
4. A player never sees which abilities the foe holds or chose.

Round 2 (later answers win over round 1):

5. Dynamic cooldowns: using a different ability shortens cooldowns and repeating
   one lengthens it; landing hits and counters also takes time off.
6. Dodge: every press costs energy, a perfectly timed one gives back more. Its
   window narrows as rank rises, so spamming only loses energy.
7. Charge: hold at any time, energy refills twice as fast, a hit cancels it. No
   sign ever tells a player that the foe is vulnerable.
8. No parry. A counter-attack replaces it: timed right, it stops the incoming
   damage and deals damage at the same moment. Hits after a perfect dodge, after
   the foe misses and during the foe's windup also count, each with its own bonus.
9. Every creature has weak starter combos in its two combo slots until it unlocks
   real ones.

### Proposed numbers (not objected to yet)

- Energy 100, start 100 (owner, final check), +5 a second, +10 while charging. Costs 0 / 25 / 35 / 45.
- Dodge costs 15; a perfect one gives 25.
- A different ability: 25% shorter cooldown. The same one twice: 25% longer.
  A landed hit takes 0.5 s off all cooldowns, a counter 1.5 s.
- Windows, Bronze to Champion: dodge 0.50 0.45 0.40 0.35 0.30 s; counter
  0.35 0.31 0.27 0.23 0.20 s. Casual uses Bronze. Both players in a match share
  one window, from their average rating.

Round 3:

10. Missed counter: the attack simply lands for its normal damage. No extra penalty.
11. A counter deals half of the attack it stopped and stuns the foe.
12. Attack cue: a placeholder; the owner designs the effect. Shown in Bronze and
    Silver, gone from Gold up. Some attacks have fake or delayed swings.
13. Ultimate gauge: fills from counters, strong-element hits and damage taken.
    One gauge for the whole team; the player picks who uses it.
14. Defending against an ultimate: a tick sweeps a bar (refs/ultimate-timing-bar.jpg)
    and the defender presses to stop it, 4 times, the zones narrower each time.
    Outer two zones: 50% less damage, Bronze and Silver only. Inner two: 75%.
    Centre: 100%. Empty space: no reduction. The tick is faster at higher ranks.
    Above Silver the 50% zones are gone (refs/ultimate-timing-bar-gold-up.png:
    green 100%, orange 75%, red lands in full).

### Proposed numbers

- Counter stun 0.8 s, with the existing 6 s stun immunity after it.
- Fakes and delayed swings start at Gold, where the cue ends.
- Each creature can use the ultimate at most once a match.
- Each of the 4 presses decides a quarter of the ultimate's damage.
- Zone widths per press: 100%, 85%, 70%, 55% of the first. One sweep takes
  1.8 1.6 1.45 1.3 1.2 s from Bronze to Champion.

Round 4:

15. No block. Defence is only counter or dodge.
16. Controls: W/S dash forward/back, A/D dodge left/right. The phone joystick does
    the same in the same directions. Creatures circle by themselves otherwise.
17. Swap at any time; the creature that left waits 10 s. Swapping as a hit lands
    makes the new creature take it, at half damage if its element is strong.
18. Burn, stun, shield and heal as in the Final Build Document (B10). No boosts
    anywhere, even where a document lists them.

### Proposed numbers

- A dash is free, with 1 s between dashes. It does not avoid damage.
- Powers that need a replacement effect: Stone Skin, Tailwind, Gravity Up, Sugar
  Rush, Party Night, and Golden Age's extra boost.

Round 5:

19. The powers that lose their boost: the owner decides later. Leave them without
    a replacement until then.
20. No Main ability: the 4 abilities (2 elemental, 2 food combo) replace it. No
    Rush: the ultimate is the only finisher.
21. During an ultimate the attacker also plays a timing bar; good timing makes the
    defender's tick faster.
22. Knockout: launched off the island with a sky flash only when an ultimate or a
    counter finished it; otherwise it falls where it stands. The next creature
    drops in, in the order the player picked on the selection screen.
23. Last 90 seconds: energy refills twice as fast and timing windows shrink. At
    4 minutes with no winner, the player whose creatures have more health left,
    all of them combined, wins.

### Proposed numbers

- Combined health is compared as a share of the team's full health (not
  confirmed; the other reading is raw health points).
- Creatures already knocked out count as 0. Order skips knocked-out creatures.

Round 6:

24. Ultimate clash (both press ultimate within 0.4 s): each player gets their own
    unstable precision bar; the higher valid percentage wins. Owner's spec:
    - Scale 0 to 100%. Limit 3.5 to 4.5 s. Not locked in time: 0, or the current
      position minus 20%.
    - Past 100% is a bust: back to 0 with a 0.4 s stun, or locked at 50%.
    - Within 0.5% of each other: a 1.5 s rematch at 1.4x speed.
    - Speed 0.35/s from 0 to 60%, sharply up to 1.15/s between 75 and 100%.
    - Jitter: speed = base x (1 + 0.35 x sin(time x frequency) + noise(-0.2, 0.2)).
    - Optional hard mode: a 4% wide sweet spot drifts between 80 and 96%.
    - Lock or stop slides on for 0.04 s (+1.5% to +3%, by speed).
    - Lower health: jitter rises 0.35 to 0.60 and the 95-100% zone shrinks.
    - Clash right after a signature or finisher: attacker's jitter 30% lower,
      defender's 30% higher.
    - Input, one of: A single tap on a bar sweeping 0-100-0; B hold to climb,
      release to lock, holding too long busts.
    - Bars side by side or mirrored. Percentages show only after locking in.
      Colours: blue 0-70, amber 70-94, white-gold 95-100, red flash on a bust.
      Sound: pitch rises with the bar, a metallic chime at 98-100 ("Perfect
      Lock"), a distorted power-down buzz on a bust.
25. Meals do nothing in fights.
26. 3v3 is "Coming soon". Designed later, and different from 1v1.
27. Rewards: arena XP and rank, plus season cosmetics. A season pass shows as
    "Coming soon"; its items are designed later.
28. No tower.
29. A unique ultimate for each of the 34 creature lines.
30. Taco Rain goes. Real weather replaces it and no food drops from any weather.

### Proposed numbers and choices (not confirmed)

- 4.5 s limit; time up gives the position minus 20%; hard mode off at first.
- The finisher bonus is unused in an ultimate clash, as both players just used one.
- Taco Rain becomes a Rainstorm: same weight, helps Nature, Earth and Poison,
  hurts Light, Metal and Cosmic. Three foods point at TacoRain and must move to it.

Final check:

31. Clash input A: the system moves the marker (sweeping 0-100-0 at uneven speed)
    and the player only taps. It stops exactly where it was tapped: no slide
    after the tap, so no overshoot and no bust. This replaces those parts of 24.
32. The clash winner's ultimate lands at full damage with no defence bar. The
    loser's ultimate is lost and its gauge emptied.
33. Weather keeps changing damage in fights (+15% helped, -10% hurt).

Proposed: one energy bar per player, kept through swaps. The basic attack does
not count as a "different ability" for cooldowns. An ability's first use in a
match has its normal cooldown if nothing was used before it.

## Open


- Owner, later: powers that lost their boost, 3v3, season pass items, the attack cue.
- 1v1 built 2026-12-28 after the owner said "Yes, build it". Numbers in Config.Arena.
- Chosen while building, not confirmed: the bonus sizes (Config.Arena.Bonus); standing
  far back makes an attack land 0.25 s later; ranked needs 3 rested creatures to queue;
  nobody tapping in a clash gives one faster rematch.
