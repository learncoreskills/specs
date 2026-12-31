# Zoomia: how to implement

Follow the `island-mini-games` skill from step 2. Step 1 (scenes) is done. Paths below are in `../subjects/mathematics`.

## 0. Before starting
- The maths tree must be clean (it was on 2026-12-31, with Chartlands committed; other islands are being prepared or
  built, so check again). Only one island builds at a time in the same tree.
- No `scripts/finish` loop running.
- Get the owner's answers on the points in [spec.md](spec.md). The speed and drill points change what gets built.

## 1. World `worlds/zoomia/`
`worlds/Zoomia.md` (the plan) exists; the folder did not on 2026-12-31. If it exists by now, reuse it.

`world.json`: `id` zoomia, `name` Zoomia / Zoomia, `subjectArea` "mental-fluency" (check against the world schema),
`mascot` ⚡, `props` 🚀 ☄️ 🛰️ ⭐ 🔋, voice "Zwip the lightning beetle races alongside and needs fuel. Bright and quick
to cheer, never hurries the child.", rules as in Chartlands plus "No countdown and no time limit: nothing moves out of
reach.".

Variants (one per grade). Place names are the existing `place.fl.*` strings in `shared/world-games/strings-fl.ts`; skies
stay light so `--ink` text reads.

| Variant | Place (en / fr) | --bg-top | --bg-mid | --ground |
|---|---|---|---|---|
| k | Quick Start Track / Piste de Départ | #9fe3f2 | #e2f8fc | #a9d98a |
| g1 | Ten Turbo Bend / Virage Turbo des Dix | #a9c8ff | #e6eeff | #c9b48a |
| g2 | Bridge Speedway / Autoroute des Ponts | #ffc79a | #ffe9d6 | #b9a07a |
| g3 | Table Flats / Plaines des Tables | #ffe08a | #fff4cc | #d0a868 |
| g4 | Strategy Straight / Ligne Droite des Stratégies | #9fe0c8 | #def6ec | #86b394 |
| g5 | Percent Pit Stop / Arrêt aux Pourcentages | #e0b8f4 | #f4e6fc | #a893b8 |
| g6 | Power Peak Circuit / Circuit du Pic des Puissances | #9fb0ec | #dbe2fb | #8890ac |

`theme.css`: copy `worlds/chartlands/theme.css`, then change:
- `--ink:#12304a; --accent-ink:#12304a; --hot:#e8603c; --night:#12365a; --soft:#d6f3fa; --glow:#ffe58a; --veil:rgba(18,54,90,.88)`
- replace `--barbu*` with `--zwip:#1ba3c6; --zwip-dark:#137d9b; --zwip-wing:#bdf1ff; --zwip-head:#26475f; --zwip-spark:#eafcff; --zwip-feeler:#5fe0ff`
- `.counter` background: a flight deck, `radial-gradient` dots of `--soft` on `--paper`
- `.friend.happy .zap` animation "flash" (sparks scale in and out, 3 times) instead of `.stamp`
- scene classes: `.streak` (slide across and fade), `.ship` (bob), `.twinkle` (already there), `.hop`

## 2. Frame `worlds/zoomia/shell.js`
Copy `worlds/chartlands/shell.js`. Keep protocol, rounds, helpers and `var Fair`. Drop `chart`, `tally`, `wheel`,
`bar`, `table` unless a game design needs them.

### Friend `zwip(pose)`
Same shapes as the middle look of the app's Zwip (`app/apps/web/src/components/sea/drawings/Creature.tsx`,
`HAND_DRAWN.zwip.forms[1]`; helpers in `shapes.tsx`: `Line` defaults to ink, width 4; `Eye` is an ink ellipse r by
1.15 r with a white glint). `viewBox="0 0 120 110"`, class `friend <pose>`, everything in
`<g transform="translate(60 100) scale(1.2)">`, back to front:

1. wings `--zwip-wing`: `M-8-34C-26-56-48-48-46-34-44-22-22-20-8-26Z` and its mirror `M8-34C26-56 48-48 46-34 44-22 22-20 8-26Z`
2. legs, ink width 4: `M-15-6L-25 0M15-6L25 0M-21-15L-33-10M21-15L33-10`
3. body: ellipse (0,-21) r(22,21) `--zwip`
4. right half: `M2-42C28-40 28-2 2 0Z` `--zwip-dark`
5. bolt: `M5-36L-11-17H-2L-7-2 12-23H3Z` `--zwip-spark`
6. head: ellipse (0,-46) r(17,13) `--zwip-head`
7. antennae, `--zwip-feeler` width 5: `M-8-57L-18-64-10-66-14-71M8-57L18-64 10-66 14-71`
8. eye whites: ellipses (±7,-47) r(7,8) `--paper`; eyes (±6,-46) r(4,4.6) `--ink`, each with a r1.4 `--paper` glint up-left

Added for the game (the card has no mouth): smile `M-4 -36q4 4 8 0`, stroke `--paper` 2.4 (shrug: `M-4 -34q4 -4 8 0`,
eyes 1.5 lower); when `happy`, a `<g class="zap">` of four small 4-point sparks around the wings.

### Words (`COMMON`)

| Key | en | fr |
|---|---|---|
| done | Mission complete! | Mission accomplie ! |
| yes | Yes! Zwip zooms ahead. | Oui ! Zwip file en avant. |

All other keys as in Chartlands.

### Progress
A flight track of ten `⚡` marks (styled like Chartlands `.lights`).

### `fairScene` (opening and closing)
Viewbox 400×300: light sky with twinkling stars and a ringed planet; two light streaks; a rocket on a launch pad with
puffing flame (left); a star lane of boost pads curving to the right with a small comet; ground; Zwip (pose `happy`)
hopping in the middle at x115 y108, 170×156. Animate only under `body:not(.rm)`.

### New helpers (build once here)

| Helper | Does |
|---|---|
| `F.level(tier, n)` | difficulty of round `n` (0-9): at tier 3, 1 for rounds 0-2, 2 for 3-6, 3 for 7-9; otherwise `tier` |
| `F.num(v, places)`, `F.money(v)`, `F.pct(v)` | en `2.5`, `$22.50`, `25%`, `21,000`; fr `2,5`, `22,50 $`, `25 %`, `21 000` |
| `F.pad(onChange)` | digit buttons, decimal key, erase; `value()` is a point-decimal string or null |
| `F.dial(label, min, max, start, step)` | minus / value / plus with a big and a small step |
| `F.numberLine(o)` | labelled ticks between `min` and `max`, marker moved by − / + buttons |
| `F.tens(n)` | rods and unit cubes (and flats) picture of a number |
| `F.array(rows, cols)` | dot array shown row by row |

`F.num`, `F.money`, `F.pct`, `F.pad` and `F.numberLine` have the same names as in the Proportia frame: copy them from
it if it exists by then. K games: the frame speaks the goal when a round opens if `make()` returns `voice: true`
(keep the speaker button).

Rule for every game: `answer()`, `example` and ids use the point form; only the screen is localised.

Read "Shared by all games" and "Build conventions" in the scene doc and scan its Build lines for further shared needs
before writing the reference game: builders may not edit the frame.

## 3. Reference games
Two, because the island has two kinds of work: `mirror-halves` (K, port of an existing scene) and
`bridge-the-ten-hops` (G2, new from the design). Pass assemble, validate and `test:game` for both before handing out
the rest.

## 4. Builders (one sonnet agent each, `builder-brief.md`)
Island `mental-fluency`, world `zoomia`. The game's Build line in the scene doc is the range. Sources:
- new games: `shared/world-games/zoomia.ts` (`common.ts` for `byTier`); 35 uses `operon.ts`, 65 uses `blockopolis.ts`.
- "keep" games: `shared/scenes/world/<Name>Game.tsx` (the mechanic), `shared/world-games/<name>.ts` (numbers, judge)
  and the activity's strings files (child wording in both languages, reuse it). Read `index.ts` to get `<name>`, then
  delete it.

Versions: the next major of each activity's `activity.json` (most K and G1: 3.0.0 to **4.0.0**; G2 to G6 and a few G1:
2.0.0 to **3.0.0**). Check each file.

| Agent | Grade | Games |
|---|---|---|
| 1 | K (8) | fact-flash-cards, jar-guess, mirror-doubles, mirror-halves (reference, done), preschool-doubles, preschool-estimate, quick-twenty, two-plates-halves |
| 2 | G1 a (10) | count-on-dice-jump, double-mirror-dominoes, make-ten-card-race, make-ten-frames, near-double-detective, syllabus-g1-add-subtract-within-20, syllabus-g1-doubles-and-halves, syllabus-g1-doubles-and-near-doubles, subtract-through-ten, think-add-to-subtract |
| 3 | G1 b (9) | back-over-ten-hop, bridge-down-number-line, bridge-the-ten-hopscotch, partition-and-jump, syllabus-g1-adds-subtracts-ten-mentally, syllabus-g2-uses-number-facts-to-10-to-know-multiples-of-10, syllabus-g3-add-subtract-two-two-digit-mentally, ten-lift-tower, tens-twin-facts |
| 4 | G2 a (15) | back-through-ten-frog, bridge-the-ten-hops (reference, done), derived-fact-match, fact-grows-tens, mental-hundreds-hop, mental-mix-challenge, minus-nine-minus-eight, plus-nine-shortcut, syllabus-g2-add-subtract-one-digit-to-two-digit, syllabus-g2-adds-subtracts-multiples-of-10, tens-bonds-to-100, tens-jump-line, which-digit-changes, double-trouble-mirror, near-doubles-detective |
| 5 | G2 b (15) | syllabus-g2-doubles-halves-to-50, half-it-hunt, halving-machine, midpoint-five-rule, round-or-not-sort, round-to-ten-hop, about-how-many-receipt, estimate-then-add, syllabus-g2-estimates-sum-to-nearest-10, product-magnitude-check, round-then-times, syllabus-g3-estimates-by-rounding, answer-detective, check-it-two-ways, syllabus-g2-checks-answers-with-inverse-and-estimating |
| 6 | G3 (12) | ballpark-bingo, hundred-bridge-hop, partition-or-compensate, round-and-multiply-guess, syllabus-g3-bridges-through-10-and-100, syllabus-g3-multiplies-by-10-100-mentally, syllabus-g3-recalls-table-facts-quickly, syllabus-g4-instant-table-fact-judgment, syllabus-g4-instant-table-fact-recall, ten-bridge-hop, tens-table-twist, true-or-trap-facts |
| 7 | G4 (13) | compatible-numbers-match, double-half-machine, fact-family-match, mental-or-paper-sort, near-ten-jump, round-then-multiply-bet, strategy-picker, syllabus-g4-calculates-tens-and-thousands-mentally, syllabus-g4-estimates-products-and-quotients, syllabus-g4-rounding-compensation-mentally, syllabus-g4-uses-doubling-and-halving-to-simplify, times-table-fact-sprint, zero-count-sprint |
| 8 | G5 (16) | answer-in-the-right-ballpark, decimal-pairs-to-one, halve-the-halve, known-fact-derive-puzzle, percent-from-ten-percent-builder, quarter-and-three-quarters-shop, round-then-calc-estimator, split-and-multiply-race, syllabus-g5-calculates-simple-decimals-mentally, syllabus-g5-estimates-before-calculating, syllabus-g5-finds-common-percentages-mentally, syllabus-g5-multiplies-two-digit-by-one-digit-mentally, ten-times-too-big-spotter, tens-and-hundreds-blitz, unit-fraction-first, zeros-sidestep |
| 9 | G6 (10) | ballpark-bouncer, chessboard-grains, doubling-ladder, estimate-before-you-press, fermi-chain-builder, fermi-quest, square-memory-pairs, square-sprint, three-way-check, undo-to-verify |
| held | no grade (4) | mental-addition, mental-division, mental-multiplication, mental-subtraction (only if the owner says so; variant g2 for + and −, g3 for × and ÷) |

The grade in `activity.json` picks the variant, even when the id says otherwise.

Add to each brief: "No countdown, no time limit, nothing drifts away. Use `F.level(tier, n)` for difficulty. Check 10
different questions in every level. Use F.num / F.money / F.pct for numbers on screen."

## 5. Integrate and check (skill step 4)
- No catalogue additions: 108 of 112 are catalogued, and the four drills have no skill (leave them).
- Screenshots: `shoot.mjs <maths dir> mental-fluency <outDir>`; look once in French, and try K with no reading.
- In the app: play one Zoomia stop on the sea and check there is no clock, the end screen and the keepsake work.
- Losing their last user: the scene components `shared/scenes/world/*Game.tsx` for the Zoomia families,
  `shared/world-games/zoomia.ts`, its family files, `strings-fl.ts` and their tests. Check each with a search first
  (some may serve another island), leave them, and note it in spec.md. Tests that walk the activities
  (`shared/world-games/*.test.ts`, the slip and feedback baselines) may need their lists updated.
- Before any push: `node --experimental-strip-types scripts/testDeploy.ts <last deployed sha>`.
