# Proportia: how to implement

Follow the `island-mini-games` skill from step 2. Step 1 (scenes) is done. Paths below are in `../subjects/mathematics`.

## 0. Before starting
- The maths tree must be clean. On 2026-12-31 it still held the uncommitted Chartlands games (spec 102): the owner
  must review and commit them first.
- No `scripts/finish` loop running.

## 1. World `worlds/proportia/`
`worlds/Proportia.md` (the plan) already exists; the folder does not.

`world.json`: `id` proportia, `name` Proportia / Proportia, `subjectArea` "ratio" (check against the world schema),
`mascot` 🍲, `props` 🥣 🥄 🫙 🏷️ ⚖️, voice "Loupiot the soup cook has an order to serve. Warm and curious. Celebrate
trying.", rules as in Chartlands plus "Pouring, scaling and splitting are the maths."

Variants (one per grade):

| Variant | Place | --bg-top | --bg-mid | --ground |
|---|---|---|---|---|
| g3 | Price Tag Lane | #ffd9a0 | #fff0d6 | #c9975a |
| g4 | Ribbon Quay | #a8e0d2 | #e3f7f1 | #b98a5e |
| g5 | Great Pot Square | #f7b7a0 | #fde5da | #a97c5c |
| g6 | The Grand Kitchen | #9bb4e0 | #dce6f8 | #8a7a6a |

`theme.css`: copy `worlds/chartlands/theme.css`, then change:
- `--ink:#12304a; --accent-ink:#12304a; --night:#0f4a3f; --soft:#d9f2ea; --veil:rgba(15,74,63,.88)`
- replace `--barbu*` with `--loupiot:#7fd3b4; --loupiot-dark:#2f8a70; --pot:#d9733f; --pot-dark:#b95a2c; --belly:#fff1cf`
- `.counter` background: kitchen tiles, `repeating-linear-gradient` of `--soft` lines both ways on `--paper`
- `.friend.happy .ladle` animation "taste" (lift and tip, 3 times) instead of `.stamp`
- scene classes: `.steam` (rise and fade), `.bubble` (rise), `.tag` (swing), `.hop`

## 2. Frame `worlds/proportia/shell.js`
Copy **`worlds/chartlands/shell.js`** (newer than Chancery: `ui_` keys, `chart`, `table`). Keep protocol, rounds,
helpers and `var Fair`. Drop `tally` if no game design needs it.

### Friend `loupiot(pose)`
Same shapes as the app card (`app/apps/web/src/components/sea/drawings/friends.tsx`, `loupiot`, middle size).
`viewBox="0 0 120 110"`, class `friend <pose>`, everything in `<g transform="translate(60 100) scale(2)">`, back to front:

1. pot rim: ellipse (0,-23) r(27,20) `--pot`
2. pot: `M-28 -23h56l-5 18h-46Z` `--pot-dark`
3. feet: ellipses (-10,-3) and (10,-3) r(6,4) `--loupiot-dark`
4. body: ellipse (0,-21) r(20,18) `--loupiot`
5. belly: ellipse (0,-13.7) r(13.2,9.9) `--belly`
6. eyes: (±6.8,-27) r(4.5,5.2) `--ink`, each with a r1.6 `--paper` glint up-left
7. smile: `M-4 -18q4 4 8 0`, stroke `--ink` 2.4 (shrug: `M-4 -15q4 -4 8 0`, eyes 1.5 lower)
8. steam: `M-5 -44q-6 -6 0 -12`, stroke `--soft` 4, class `steam`

Added for the game (not on the card): a wooden ladle in `<g class="ladle">` on the right, at the pot when idle, at the
mouth when `happy`.

### Words (`COMMON`)

| Key | en | fr |
|---|---|---|
| done | The feast is served! | Le festin est servi ! |
| yes | Yes! Loupiot tastes it. Delicious! | Oui ! Loupiot goûte. Délicieux ! |

All other keys as in Chartlands.

### Progress
Ten `♨` marks, styled like Chartlands `.lights`.

### `fairScene` (opening and closing)
Viewbox 400×300: warm sky and sun; striped awning across the top; a shelf of spice jars with swinging price tags
(left); a big bubbling pot on a stove with three rising steam curls (right); hanging ladles; ground; Loupiot (pose
`happy`) hopping in the middle at x115 y108, 170×156. Animate only under `body:not(.rm)`.

### New helpers (build once here, so games do not copy them)

| Helper | Does |
|---|---|
| `F.num(v, places)` | number as shown: decimal point in en, decimal **comma** in fr; space between thousands in fr |
| `F.money(v)` | en `$3.45`, fr `3,45 $` |
| `F.pct(v)` | en `25%`, fr `25 %` |
| `F.pad(onChange)` | digit buttons, decimal key, erase; `value()` is a point-decimal string or null |
| `F.numberLine(o)` | labelled ticks between `min` and `max`, marker moved by − / + buttons |
| `F.grid100(o)` | 10×10 grid, tap to shade, row and single buttons |

Rule for every game: `answer()`, `example` and ids use the point form (`"3.45"`); only the screen is localised. The old
engine never localised numbers, so this is new.

Read the "Shared by all games" and "Build conventions" sections of the scene doc, and scan its Build notes for further
shared needs before writing the reference game: builders may not edit the frame.

## 3. Reference game
`point-meaning-sort` (G3, variant g3). Pass assemble, validate and `test:game` before handing out the rest.

## 4. Builders (one sonnet agent each, `builder-brief.md`)
Island `decimals-percent-ratio`, world `proportia`. Maths ranges: the game's Build note in the scene doc, then
`shared/world-games/proportia.ts` and `common.ts`. `index.ts` (deleted by the builder) only names `family` / `kind`.
All are version 2.0.0 now, so each becomes **3.0.0**.

| Agent | Grade | Games |
|---|---|---|
| 1 | G3 (13) | decimal-duel, decimal-number-line-jump, decimal-place-value-mat, fraction-to-decimal-match, half-quarter-decimal-cards, point-meaning-sort (reference, done), quarter-coin-decimals, syllabus-g3-reads-decimal-in-price-and-measurement, syllabus-g4-compares-orders-decimals-to-two-places, syllabus-g4-says-value-of-decimal-digits-to-hundredths, syllabus-g4-tenths-hundredths-as-decimals-number-line, tenths-tape-measure, which-whole-snap |
| 2 | G4 (13) | benchmark-percent-line, decimal-between-hunt, decimal-duel-cards, decimal-number-line-pins, hundred-grid-painter, measure-sum-lab, percent-fraction-decimal-match, round-the-price-tag, syllabus-g4-add-subtract-decimals-two-places, syllabus-g4-rounds-decimals-to-nearest-whole-number, syllabus-g4-understands-percentage-as-out-of-100, syllabus-g5-compares-orders-decimals-three-places, syllabus-g5-understands-percent-out-of-100 |
| 3 | G5 a (12) | closest-to-half-sorter, fdp-card-match, fdp-ranking-ladder, fraction-to-decimal-machine, percent-by-building-blocks, percent-detective, reverse-the-sale, sale-sign-puzzle, syllabus-g5-calculates-percentage-increase-decrease, syllabus-g5-converts-fluently-fractions-decimals-percentages, syllabus-g5-finds-any-percentage-of-quantity, test-score-percent-cards |
| 4 | G5 b (11) | conversion-chain-builder, ratio-simplify-race, ratio-tower-match, recipe-ratio-mixer, share-the-prize-ratio, speed-and-rate-race, syllabus-g5-solves-simple-scaling-problems, syllabus-g5-understands-ratio-shares-quantity, unit-conversion-ratio-puzzle, unit-rate-grocery, what-percent-spinner |
| 5 | G6 (18) | add-or-multiply-sort, chain-the-change, direct-or-inverse, estimate-then-error, find-the-k, multiplier-machine, percent-error-dartboard, percent-to-multiplier-match, proportion-table-fill, ratio-recipe-split, ratio-simplifier, recipe-scaler-trap, sale-detective, three-part-share, undo-the-percent, which-mix-is-stronger, why-not-back-to-start, workers-and-days |

Ids with `g4` / `g5` in the name can belong to the grade below; the grade in `activity.json` is the one that counts.

Add to each brief: "Use F.num / F.money / F.pct for every number on screen; French strings use the decimal comma."

## 5. Integrate and check (skill step 4)
- No catalogue additions expected (67 of 67 catalogued).
- Screenshots: `shoot.mjs <maths dir> decimals-percent-ratio <outDir>`; look once in French as well.
- `shared/world-games/proportia.ts` and its test lose their last user: leave them, note it in spec.md (same as 102).
- Before any push: `node --experimental-strip-types scripts/testDeploy.ts <last deployed sha>`.
