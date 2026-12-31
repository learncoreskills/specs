# Metrovia: how to implement

Follow the `island-mini-games` skill from step 2. Step 1 (scenes) is done. Paths below are in `../subjects/mathematics`.

## 0. Before starting
- The maths tree must be clean. On 2026-12-31 it still held the uncommitted Chartlands games (spec 102): the owner
  must review and commit them first.
- No `scripts/finish` loop running.

## 1. World `worlds/metrovia/`
`worlds/Metrovia.md` (the plan) exists; the folder does not.

`world.json`: `id` metrovia, `name` Metrovia / Metrovia, `subjectArea` "measurement" (check against the world schema),
`mascot` 📏, `props` 📏 ⚖️ 🫗 🪢 📦, voice "Mètro the ruler-bug has a job that needs the right size. Busy and cheerful.
Celebrate trying.", rules as in Chartlands plus "Stretching, pouring and balancing are the maths."

Variants (one per grade):

| Variant | Place | --bg-top | --bg-mid | --ground |
|---|---|---|---|---|
| k | Little Dock | #a9dcff | #e6f5ff | #d9b27a |
| g1 | Rope Pier | #9fd8ee | #def3fa | #b98a5e |
| g2 | Market Quay | #ffcf94 | #ffecd2 | #c4a070 |
| g3 | Builders' Yard | #b8e0b0 | #e8f6e3 | #c9a46a |
| g4 | Shipwright's Shed | #c9c2f0 | #eeebff | #a97c5c |
| g5 | Cargo Warehouse | #f5b7a6 | #fde3da | #9a8a78 |
| g6 | Lighthouse Works | #8fa9dc | #d5e0f6 | #7f8798 |

`theme.css`: copy `worlds/chartlands/theme.css`, then change:
- `--ink:#12304a; --accent-ink:#12304a; --night:#14466b; --soft:#d8ecf8; --veil:rgba(20,70,107,.88)`
- replace `--barbu*` with `--metro:#f2c94c; --metro-dark:#b8902a; --metro-mark:#3a9ad9; --belly:#fdeeb2`
- `.counter` background: workbench planks with ruler ticks along the top edge (gradients of theme tokens)
- `.friend.happy .body` animation "stretch" (scale x 1.15 and back, 3 times) instead of `.stamp`
- scene classes: `.wave` (drift), `.gull` (bob), `.rope` (sway), `.hop`

## 2. Frame `worlds/metrovia/shell.js`
Copy **`worlds/chartlands/shell.js`** (`ui_` keys, `chart`, `table`). Keep protocol, rounds, helpers and `var Fair`.
Drop `tally`, `chart` and `table` if no game design needs them.

### Friend `metro(pose)`
Same shapes as the app card (`app/apps/web/src/components/sea/drawings/friends.tsx`, `metro`, middle size).
`viewBox="0 0 120 110"`, class `friend <pose>`, everything in `<g transform="translate(40 100) scale(1.6)">`, back to
front:

1. tail segment 1: circle (26,-11) r10 `--metro-mark`; ticks `M22 -17v5 M28 -18v8` stroke `--ink` 2
2. tail segment 2: circle (38,-11) r10 `--metro`; ticks `M34 -17v5 M40 -18v8`
3. feet: ellipses (-10,-3) and (10,-3) r(6,4) `--metro-dark`
4. body: ellipse (0,-21) r(20,18) `--metro`
5. belly: ellipse (0,-13.7) r(13.2,9.9) `--belly`
6. eyes: (±6.8,-27) r(4.5,5.2) `--ink`, each with a r1.6 `--paper` glint up-left
7. smile: `M-4 -18q4 4 8 0`, stroke `--ink` 2.4 (shrug: `M-4 -15q4 -4 8 0`, eyes 1.5 lower)
8. antennae: lines `M-5 -37l-5 -11` and `M5 -37l5 -11` stroke `--ink` 4; circles (±10,-49) r3.5 `--metro-mark`

Tail segments go in `<g class="body">` groups so the happy pose can stretch them.

### Words (`COMMON`)

| Key | en | fr |
|---|---|---|
| done | The workshop is all sorted! | L'atelier est prêt ! |
| yes | Yes! It fits. Mètro is delighted! | Oui ! C'est la bonne taille. Mètro est ravi ! |

All other keys as in Chartlands. Keep the speaker (`say`) on every goal: K games rely on it.

### Progress
Ten ruler notches (▮), styled like Chartlands `.lights`.

### `fairScene` (opening and closing)
Viewbox 400×300: sky, sun and two gulls (bobbing); sea with drifting waves; a wooden pier; a crane with a swaying crate
on a rope (left); a balance scale and a jug on a barrel (right); a long ruler along the pier edge; Mètro (pose `happy`)
hopping at x115 y108, 170×156. Animate only under `body:not(.rm)`.

### New helpers (build once here, so games do not copy them)

| Helper | Does |
|---|---|
| `F.num(v, places)` | point in en, decimal **comma** and space thousands in fr (copy from the proportia frame if it exists by then) |
| `F.qty(v, unit)` | `F.num` plus no-break space plus unit |
| `F.pad(onChange)` | digit buttons, decimal key, erase; `value()` is a point string or null (copy from the proportia frame if it exists by then) |
| `F.ruler(o)` | SVG ruler / number line: min, max, step, labelled ticks, optional object above, markers moved by − / + buttons |
| `F.dial(o)` | round scale with labelled ticks and a needle |
| `F.jug(o)` | marked jug or thermometer column, level set by buttons |
| `F.balance(o)` | two-pan balance drawn left, right or level |
| `F.cells(o)` | square grid: tap to place or mark cells; row button; draws L and compound shapes |

Rule for every game: `answer()`, `example` and ids use the point form; only the screen is localised. Read the "Shared by
all games" and "Build conventions" sections of the scene doc before writing the reference game: builders may not edit
the frame.

## 3. Reference game
`ruler-snap-measure` (G2, variant g2): uses `F.ruler`, tags and the friend. Pass assemble, validate and `test:game`.
Also port `balance-play` (K) yourself as the pattern for the scene ports, before handing out the rest.

## 4. Builders (one sonnet agent per row, `builder-brief.md`)
Island `measurement`, world `metrovia`. Maths ranges: the game's Build note in the scene doc, then
`shared/world-games/` (`metrovia.ts`, one file per K/G1 family, `common.ts`) and the matching scene in
`shared/scenes/world/`. `index.ts` (deleted by the builder) only names `family` / `kind`.

Add to each brief: "Read the scene doc's port rule. Use F.num / F.qty for every number and unit on screen; French
strings use the decimal comma. Never import from shared/: rewrite in game.html."

| Agent | Grade | Games |
|---|---|---|
| 1 | K (17) | preschool-what-to-measure, size-word-match, size-word-sort, build-a-longer, line-up-the-ends, preschool-longer-or-shorter, preschool-heavy-or-light, balance-play (done), heavy-light-bins, preschool-holds-more, pour-and-see, preschool-measuring-tools, tool-match, preschool-order-objects, preschool-goes-in-the-middle, size-train, baseline-direct-comparison |
| 2 | G1 (17) | g1-compare-order-length, syllabus-g1-orders-and-compares-lengths, fit-through-the-door, string-stick-compare, g1-nonstandard-units, lay-it-end-to-end, syllabus-g1-length-in-cm, guess-the-clips, gaps-and-overlaps-error-hunt, syllabus-g1-compares-masses-on-a-balance, g1-mass-balance, cubes-to-balance, how-many-cubes-weigh, syllabus-g1-compares-capacities, g1-capacity-pouring, syllabus-g1-measurement-vocabulary, full-half-empty-fill |
| 3 | G2 a (13) | syllabus-g2-measures-lengths-chooses-tool-and-unit, which-tool-sort, cm-or-m-pick, ruler-snap-measure (done), measure-the-trail, syllabus-g2-estimates-lengths-in-cm-and-m, guess-then-measure, benchmark-body-lengths, longer-by-how-much, ribbon-cut-puzzle, syllabus-g2-finds-how-much-longer-in-standard-units, difference-jump-line, ruler-as-number-line |
| 4 | G2 b (12) | syllabus-g2-lengths-and-differences-on-number-line, balance-the-bag, kitchen-scale-reader, syllabus-g2-mass-and-capacity, jug-fill-reader, pour-to-the-mark, syllabus-g2-metric-units-relationships, thousand-link-match, unit-sort-kitchen, syllabus-g2-reads-temperature-in-celsius, thermometer-weather-report, hot-or-cold-sort |
| 5 | G3 a (10) | unit-match-memory, measure-order-lineup, which-holds-more, syllabus-g3-compares-adds-subtracts-metric-measures, ribbon-cut-lengths, syllabus-g3-converts-between-adjacent-metric-units, unit-converter-machine, syllabus-g3-reads-scales-with-intervals, ruler-and-jug-reader, missing-labels-scale |
| 6 | G3 b (9) | syllabus-g3-estimates-measures-with-benchmarks, syllabus-g3-measures-perimeter-rectangle-compound, fence-the-garden, mystery-side, cover-the-floor, syllabus-g3-finds-area-by-counting-squares, array-to-area, l-shape-split, tile-the-floor |
| 7 | G4 a (10) | syllabus-g4-knows-metric-unit-relationships, length-ladder-converter, kg-g-l-ml-matchup, conversion-table-builder, syllabus-g4-estimates-length-mass-volume, estimate-then-measure-lab, syllabus-g4-reads-scale-with-unlabelled-divisions, scale-reader-dials, recipe-and-ribbon-problems, syllabus-g4-solves-measurement-problems-four-operations |
| 8 | G4 b (9) | area-formula-tiles, square-metres-floor-plan, syllabus-g4-calculates-area-rectangle-compound, split-the-l-shape, rectilinear-perimeter-trace, syllabus-g4-uses-perimeter-and-missing-sides, missing-side-detective, same-area-different-fence, fence-budget-puzzle |
| 9 | G5 a (11) | syllabus-g5-converts-metric-units-two-steps, decimal-unit-converter, unit-ladder-climb, which-unit-matchmaker, syllabus-g5-knows-imperial-metric-rough-equivalence, pound-or-kilo-guess, foot-mile-pint-guess, syllabus-g5-has-reliable-body-ruler, pace-it-out-estimator, shear-the-rectangle, base-and-height-hunt |
| 10 | G5 b (10) | syllabus-g5-area-triangles-parallelograms, half-a-rectangle-triangle, syllabus-g5-area-perimeter-compound-rectilinear, l-shape-garden-planner, same-area-different-perimeter, syllabus-g5-calculates-volume-cuboid, stack-the-unit-cubes, compound-box-builder, fill-the-tank-capacity, syllabus-g5-relates-millilitres-cubic-centimetres |
| 11 | G6 a (9) | string-around-it, wheel-roll-pi, circumference-estimate-check, fence-the-circle, circle-cut-and-unroll, radius-or-diameter-hunt, pizza-or-two, which-circle-bigger, layer-counter |
| 12 | G6 b (10) | prism-stack, prism-or-not-sort, slice-the-prism, tent-volume, can-or-box, stack-of-coins, dst-triangle-sort, sprinter-vs-cyclist, speed-converter-race, unit-chain-puzzle |

The grade in `activity.json` is the one that counts (ids with `g4` may be reused by G3 skills).

### Versions (next major of each current version)
- **4.0.0** (now 3.0.0): every K and G1 activity, except the four below.
- **3.0.0** (now 2.0.0): all G2 to G6 activities, and `build-a-longer`, `preschool-longer-or-shorter`,
  `syllabus-g1-compares-capacities`.
- **2.0.0** (now 1.0.0): `baseline-direct-comparison`; also add `"grade":"K"` and tiers `[1,2,3]`.

## 5. Integrate and check (skill step 4)
- Catalogue: add `baseline-direct-comparison` under K-MEA-2 (`role` reuse, `status` built).
- Screenshots: `shoot.mjs <maths dir> measurement <outDir>`; look once in French as well.
- `shared/world-games/metrovia.ts`, its family files (`seesaw.ts` ... `toolpairs.ts`, `jobdocks.ts`, `gatesorter.ts`,
  `fibfact.ts`) and the matching `shared/scenes/world/*Game.tsx` lose their last user: check with a search (the scene
  index and tests may still import them), leave them, note it in spec.md (same as 102).
- Before any push: `node --experimental-strip-types scripts/testDeploy.ts <last deployed sha>`.
