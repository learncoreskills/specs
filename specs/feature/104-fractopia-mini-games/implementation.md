# Fractopia: how to implement

Follow the `island-mini-games` skill from step 2. Step 1 (scenes) is done. Paths below are in `../subjects/mathematics`.

## 0. Before starting
- The maths tree must be clean. On 2026-12-31 it still held the uncommitted Chartlands games (spec 102): the owner
  must review and commit them first.
- No `scripts/finish` loop running.

## 1. World `worlds/fractopia/`
`worlds/Fractopia.md` (the plan) already exists; the folder does not.

`world.json`: `id` fractopia, `name` Fractopia / Fractopia, `subjectArea` "fractions" (check against the world schema),
`mascot` 🐭, `props` 🍞 🍕 🎂 🧱 🔪, voice "Miettou and friends are waiting for equal shares. Cosy and kind. Celebrate
trying.", rules as in Chartlands plus "Cutting, folding and laying pieces side by side are the maths."

Variants (one per grade):

| Variant | Place | --bg-top | --bg-mid | --ground |
|---|---|---|---|---|
| k | Crumb Corner | #ffd9c2 | #fff0e6 | #d8a86e |
| g1 | Bun Lane | #ffe1a6 | #fff4d9 | #cf9a5c |
| g2 | Slice Market | #ffc9a8 | #ffe9dc | #c48a58 |
| g3 | Brick Oven Yard | #f3b48c | #fce0cf | #a9714f |
| g4 | Pastry Workshop | #e9c4d6 | #f9e9f0 | #b08464 |
| g5 | Great Bakery Hall | #c6c2ec | #ebe9fa | #9c8270 |
| g6 | Night Bakery | #7f8fc8 | #cdd4ee | #6f6470 |

`theme.css`: copy `worlds/chartlands/theme.css`, then change:
- `--ink:#12304a; --accent-ink:#12304a; --night:#5a2f1c; --soft:#fbe8c8; --wood:#a86d3c; --veil:rgba(90,47,28,.88)`
- replace `--barbu*` with `--miettou:#e0a86a; --miettou-dark:#a86d3c; --miettou-ear:#f4b6a8; --belly:#fbe8c8`
- `.counter` background: a wooden board with a checked cloth edge, from `--paper` and `--soft` gradients
- `.friend.happy .crumb` animation "nibble" (bob to the mouth 3 times) instead of `.stamp`
- add `.frac` (stacked: two centred rows with a `--line` rule between, inline-flex), `.piece` (shared part: hatched),
  and scene classes `.steam`, `.hop`, `.sway`

## 2. Frame `worlds/fractopia/shell.js`
Copy **`worlds/chartlands/shell.js`**. Keep protocol, rounds, helpers (`wheel`, `sorter`, `stepper`, `choice`, `bar`,
`table`) and `var Fair`. Drop `chart` and `tally`.

### Friend `miettou(pose)`
Same shapes as the app card (`app/apps/web/src/components/sea/drawings/friends.tsx`, `miettou`, middle size; helpers in
`shapes.tsx`). `viewBox="0 0 120 110"`, class `friend <pose>`, everything in
`<g transform="translate(56 100) scale(1.75)">`, back to front:

1. ears: circles (±15,-37) r9 `--miettou`, each with a circle r4.95 `--miettou-ear`
2. tail: `M17 -8q18 2 14 -22`, stroke `--miettou-dark` 4, round caps, no fill
3. feet: ellipses (-10,-3) and (10,-3) r(6,4) `--miettou-dark`
4. body: ellipse (0,-21) r(20,18) `--miettou`
5. belly: ellipse (0,-13.7) r(13.2,9.9) `--belly`
6. eyes: (±6.8,-27) r(4.5,5.2) `--ink`, each with a r1.6 `--paper` glint up-left
7. smile: `M-4 -18q4 4 8 0`, stroke `--ink` 2.4 (shrug: `M-4 -15q4 -4 8 0`, eyes 1.5 lower)
8. crust marks: `M-8 -35l4 5` and `M0 -35l4 5`, stroke `--miettou-dark` 3

Added for the game (not on the card): a crumb (small rounded bread cube) in `<g class="crumb">` by the right foot when
idle, at the mouth when `happy`.

### Words (`COMMON`)

| Key | en | fr |
|---|---|---|
| done | Everyone has a fair share! | Chacun a sa juste part ! |
| yes | Yes! Miettou nibbles. Fair shares! | Oui ! Miettou grignote. Des parts justes ! |

All other keys as in Chartlands, without its "notebook" and "Barbu" wording.

### Progress
Ten `◒` bun marks, styled like Chartlands `.lights`.

### `fairScene` (opening and closing)
Viewbox 400×300: warm sky and sun; a bakery front with striped awning; a brick oven with three rising steam curls
(left); a window shelf of round loaves and a cut pizza whose slices bob (right); a hanging wooden sign; ground with a
checked cloth; Miettou (pose `happy`) hopping in the middle at x115 y108, 170×156. Animate only under `body:not(.rm)`.

### New helpers (build once here, so games do not copy them)

| Helper | Does |
|---|---|
| `F.frac(n, d, w)` | stacked fraction node (optional whole), with an aria-label in words |
| `F.words(n, d)` | "three quarters" / "trois quarts", for goals and the speaker button |
| `F.fracDial(o)` | − / + dials for top and bottom (and whole when `o.mixed`); `value()` is `n/d` or `w n/d`, null until touched |
| `F.pizza(o)` | round or square food in d equal or given-size parts; tap to shade or lift; parts hatched as well as coloured |
| `F.strip(o)` | the same for a bar, with optional ruler underneath |
| `F.line(o)` | number line with `den`, `max`, labels `all / ends / none`, marker moved by − / + buttons, several flags |
| `F.slots(o)` | tap a card then a place: ordering, ladders, washing lines, links |
| `F.num(v)`, `F.pad(onChange)` | decimal comma in fr; number pad. Copy from the proportia frame if it exists by then |

Rules for every game: `answer()`, `example` and ids use the plain form (`"3/4"`, `"0.6"`); only the screen is stacked
and localised. Fractions are compared with integers.

Read the "Shared by all games" and "Build conventions" sections of the scene doc, and scan its Build notes for further
shared needs before writing the reference game: builders may not edit the frame.

## 3. Reference game
`fraction-ruler-slider` (G2, variant g2: line, stacked fractions, friend, explain). Pass assemble, validate and
`test:game` before handing out the rest. Then, for the ports, do `shape-splitter` (G1) as a second example if wanted.

## 4. Builders (one sonnet agent each, `builder-brief.md`)
Island `fractions`, world `fractopia`. Maths ranges: the game's Build note in the scene doc, then
`shared/fractopia-games/` (`families.ts`, `arith.ts`, `rational.ts`, the family files) and, for ports, the React scene
in `shared/scenes/fractopia/games/` for behaviour. `index.ts` (deleted by the builder) only names `family` / `kind`.

Versions: the next major of each activity's current version, so 4.0.0 becomes **5.0.0**, 3.0.0 becomes **4.0.0** and
2.0.0 becomes **3.0.0**. Read each `activity.json`.

| Agent | Grade | Games |
|---|---|---|
| 1 | K (7) | fair-cut-or-not, fold-the-half, half-or-not, fold-halves-quarters, pizza-quarters, half-of-my-toys, half-the-set |
| 2 | G1 (16) | fair-halves-sort, fold-and-compare, fraction-card-match, fraction-pizza-orders, g2-count-halves-quarters, quarter-the-cubes, same-share-different-shape, shade-three-quarters, shape-splitter, syllabus-g1-half-and-quarter-of-a-set, syllabus-g2-counts-in-halves-and-quarters, syllabus-g2-finds-fraction-of-a-quantity, syllabus-g2-reads-writes-fractions-and-matches-pictures, syllabus-g2-splits-shapes-into-equal-shares, syllabus-g2-thirds-quarters-fifths, two-quarters-make-a-half |
| 3 | G2 a (15) | bigger-slice-battle, colour-the-fraction, equal-or-not-split, fold-and-match-halves, fraction-bar-match, fraction-of-a-set-shop, fraction-order-train, fraction-ruler-slider (reference, done), fraction-strip-join, fraction-train-past-one, fraction-wall-twins, half-step-staircase, justify-the-bigger, pizza-slice-names, quarter-step-line-hop |
| 4 | G2 b (14) | share-in-four-groups, syllabus-g3-add-subtract-fractions-same-denominator, syllabus-g3-compares-fractions-same-numerator-denominator, syllabus-g3-counts-in-tenths, syllabus-g3-finds-equivalent-fractions-simplifies, syllabus-g3-finds-quarter-and-three-quarters-of-20, syllabus-g3-fraction-as-number-on-number-line, syllabus-g3-understands-unit-and-non-unit-fractions, take-away-slices, tenth-hop-line, tenths-strip-count, which-fraction-is-this, which-pizza-more, whole-as-fraction-sort |
| 5 | G3 (16) | bigger-slice-duel, build-the-fraction, fraction-hop-past-one, fraction-line-lander, fraction-order-line, fraction-take-away, fraction-wall-match, hundredths-grid-count, over-the-whole-wall, parts-of-one-over-b, pizza-pieces-add, share-the-stickers-fractions, ten-hundredths-make-a-tenth, tenths-to-hundredths-zoom, whole-as-fraction-match, whole-wall-slices |
| 6 | G4 a (10) | syllabus-g4-generates-equivalent-fractions-and-simplifies, factor-peel-simplifier, syllabus-g5-simplifies-fractions-lowest-terms, fraction-duel-cards, half-or-more-sort, common-denominator-lineup, syllabus-g4-compares-orders-fractions-different-denominators, mixed-number-stack, syllabus-g4-converts-improper-fractions-mixed-numbers, fraction-strip-add |
| 7 | G4 b (10) | wholes-and-parts-puzzle, denominator-match-builder, syllabus-g4-adds-subtracts-related-denominator-fractions, mixed-number-borrow, recipe-mixed-totals, fraction-split-puzzle, syllabus-g4-decomposes-fraction-into-sum, fraction-groups-builder, syllabus-g4-multiplies-fraction-by-whole-number, syllabus-g4-finds-fraction-of-quantity |
| 8 | G5 a (11) | common-denominator-matcher, fraction-wall-find-the-match, fraction-sum-race, syllabus-g5-adds-subtracts-fractions-different-denominators, mixed-number-error-hunt, fraction-number-line-sorter, syllabus-g5-compares-orders-fractions-mixed-numbers, share-pizzas-fairly, syllabus-g5-interprets-fraction-as-division, fraction-of-a-crowd, times-whole-bar |
| 9 | G5 b (11) | area-model-fraction-grid, syllabus-g5-multiplies-fraction-by-whole-or-fraction, smaller-or-bigger-product-sorter, share-a-slice-fairly, syllabus-g5-divides-unit-fractions-and-wholes, fraction-strip-division, how-many-fit-tracks, find-the-whole-bar-puzzle, part-to-whole-restorer, lowest-terms-fraction-wall, simplify-with-common-factors |
| 10 | G6 (17) | fraction-balance-signs, signed-fraction-walk, how-many-quarters, sign-fraction-slip-hunt, signed-decimal-mixer, fraction-of-fraction-folds, overlap-grid-fractions, complex-match, stacked-fraction-solver, rate-per-one-cards, slow-snail-rates, cross-multiply-duel, cross-why-explorer, recurring-detective, terminate-or-repeat-sort, is-point-nine-nine-one, five-faces-of-a-fraction |
| none | retired (3) | count-the-halves-hop, fraction-of-a-quantity-check, syllabus-g1-half-and-quarter (leave untouched) |

Ids with `g2` / `g3` in the name can belong to the grade below; the grade in `activity.json` is the one that counts.

Add to each brief: "Show fractions with F.frac, never as a typed slash; French strings use the decimal comma. Do not
touch the 3 retired activities."

## 5. Integrate and check (skill step 4)
- No catalogue additions expected (127 of 127 catalogued; 3 stay in `catalogue/unlisted.json`).
- Screenshots: `shoot.mjs <maths dir> fractions <outDir>`; look once in French as well.
- The retired quizzes keep the island with a small bundle: check the build still handles an island holding both.
- `shared/fractopia-games/`, `shared/scenes/fractopia/` and their tests lose their last user: leave them, note it in
  spec.md (same as 102). Removing them also touches the coverage gate.
- Before any push: `node --experimental-strip-types scripts/testDeploy.ts <last deployed sha>`.
