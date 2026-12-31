# Operon Isles: how to implement

Follow the `island-mini-games` skill from step 2. Step 1 (scenes) is done. Paths below are in `../subjects/mathematics`.

## 0. Before starting
- The maths tree must be clean. On 2026-12-31 it still held the uncommitted Chartlands games (spec 102): the owner
  must review and commit them first.
- No `scripts/finish` loop running (its plan for this island is `scripts/finish/plan/OP.json`).
- If other island specs (103 to 111) are being built, build one island at a time or in separate folders only.

## 1. World `worlds/operon-isles/`
`worlds/Operon-Isles.md` (the plan) already exists; the folder does not.

`world.json` (fields as in `worlds/chartlands/world.json`; type in `engine/world.ts`): `id` operon-isles, `name`
Operon Isles / Operon Isles, `subjectArea` "operations", `mood` "Green islands joined by little ferries, loading and
sharing cargo.", `mascot` 🐌, `props` ⛵ 🐚 🥥 🪨 🍃, `voice` "Mossu the snail is crossing to the next island with
cargo. Gentle and patient. Celebrate trying.", rules as in Chartlands, the third one "Loading, sharing and bridging are
the maths."

| Variant | Place | --bg-top | --bg-mid | --ground |
|---|---|---|---|---|
| k | Duckling Beach | #a9e4ff | #e6f7ff | #f0d79a |
| g1 | Lighthouse Cove | #ffd6a8 | #fff0dc | #cdb076 |
| g2 | Market Harbour | #9fd8c8 | #e2f6ef | #c79a68 |
| g3 | Crate Docks | #a8cdf5 | #e2eefc | #b08a63 |
| g4 | Trader's Quay | #f6b8a8 | #fde6df | #a98566 |
| g5 | Shipwright Yard | #c5d79a | #edf4da | #9c7b58 |
| g6 | Beacon Reef | #9ca9e0 | #dde1f8 | #6f8f8a |

`theme.css`: copy `worlds/chartlands/theme.css`, then change:
- `--ink:#12304a; --accent-ink:#12304a; --night:#1d4d4a; --soft:#dcefdc; --hot:#ec5d57; --veil:rgba(18,60,66,.88)`
- replace `--barbu*` with `--mossu:#cfd98a; --mossu-dark:#a9b85f; --shell:#b9774a; --shell-dark:#935a34;
  --shell-line:#ecc59a; --leaf:#5dbb63; --leaf-dark:#3f8f4a; --sea:#4fb3d9`
- `.counter` background: deck planks, `repeating-linear-gradient` of thin `--wood` lines on `--paper`
- `.friend.happy .leaves` animation "sprout" (grow and sway, 3 times) instead of `.stamp`
- scene classes: `.wave` (drift), `.sail` (bob), `.sprout` (grow), `.hop`

## 2. Frame `worlds/operon-isles/shell.js`
Copy **`worlds/chartlands/shell.js`** (keeps `ui_` keys, `sorter`, `stepper`, `choice`, `table`). Keep protocol,
rounds, helpers and `var Fair`. Drop `wheel`, `chart`, `tally`.

### Friend `mossu(pose)`
Same shapes as the app card, middle size (`app/apps/web/src/components/sea/drawings/Creature.tsx`, `HAND_DRAWN.mossu.
forms[1]`; shape helpers in `shapes.tsx`: eyes are an `--ink` ellipse r(s, 1.15s) with a `--paper` glint, lines have
round caps). `viewBox="0 0 120 110"`, class `friend <pose>`, all in `<g transform="translate(60 100) scale(1.2)">`,
back to front:

1. body: `M-44-30C-44-44-24-44-22-30-20-17-8-14 4-14H40C46-5 40 0 32 0H-26C-40 0-42-14-44-30Z` `--mossu`
2. foot: `M-22-11C-8-6 22-6 43-9 43-2 38 0 32 0H-26C-31 0-34-2-36-6Z` `--mossu-dark`
3. feelers: `M-39-40L-44-54M-28-40L-26-55` stroke `--mossu-dark` 4; knobs circles (-44,-55) and (-26,-56) r4
4. shell: ellipse (11,-28) r(26,23) `--shell`; shade `M20-50C44-44 44-10 18-6 32-14 32-40 20-50Z` `--shell-dark`
5. swirl: `M11-28m-4 0a5 5 0 1 1 7 5a13 13 0 1 1 8-17` stroke `--shell-line` 4
6. leaves, in `<g class="leaves">`: ellipses (-2,-52) r(11,9) and (25,-51) r(11,9) `--leaf-dark`, (11,-58) r(14,12)
   `--leaf`
7. eyes: size 4.5 at (-39,-29) and (-28,-29)
8. smile: `M-39-20q5 5 10 0`, stroke `--ink` 2.4 (shrug: `M-39-17q5-5 10 0`)

The card's three small mushrooms are detail: copy the `Mushroom` drawing only if it stays under ten lines.
`happy` adds two small leaves above the shell; `shrug` points a feeler at the deck.

### Words (`COMMON`)

| Key | en | fr |
|---|---|---|
| done | All the islands are reached! | Toutes les îles sont atteintes ! |
| yes | Yes! A leaf sprouts on the dock. | Oui ! Une feuille pousse sur le quai. |

All other keys as in Chartlands.

### Progress
Ten `❦` leaves, styled like Chartlands `.lights`.

### `fairScene` (opening and closing)
Viewbox 400×300: sky, sun, two drifting clouds; sea with waves; two green islets with palms; a little ferry with a sail
crossing between them; a dock with crates and coconuts and a sprouting leaf; Mossu (pose `happy`) hopping on the dock at
x115 y108, 170×156. Animate only under `body:not(.rm)`.

### New helpers (build once here, so games do not copy them)

| Helper | Does |
|---|---|
| `F.num(v, places)`, `F.money(v)`, `F.pad(onChange, opts)` | copy from the proportia frame if it exists by then, same names; `opts.neg` adds a minus key; comma decimal and space thousands in fr, comma thousands in en |
| `F.expr(text)` | shows `× ÷ −` expressions with localised numbers |
| `F.move(zones, items)` | objects moved between zones by tap then tap (ducks, coins, crates); `value()` = items per zone |
| `F.column(o)` | column sum grid with answer, carry and exchange boxes, optional decimal point, typed with the pad |
| `F.blocks(o)` | base-ten blocks: add, remove, bundle ten, break one |
| `F.array(o)` | rows × columns of dots or tiles, movable cut lines |
| `F.frame10(o)` | ten-frame with tappable cells |
| `F.numberLine(o)` | same name as proportia: ticks, marker moved by − / + buttons |
| `F.story(events)` | replayable "arrive / leave" animation for K, with a replay button |

Every number on screen goes through `F.num` or `F.expr`; `answer()`, `example` and ids use the point form. Read the
"Shared by all games" and "Build conventions" sections of the scene doc before writing the reference game: builders may
not edit the frame.

## 3. Reference game
`preschool-act-out-add-take` (K, variant k): it proves tap-to-move, no-reading goals and the story replay. Pass
assemble, validate and `test:game` before handing out the rest. Also build one column game by hand (`carry-the-crate`)
if `F.column` is in doubt.

## 4. Builders (one sonnet agent each, `builder-brief.md`)
Island `operations`, world `operon-isles`; variant = grade in lower case. Maths ranges: the game's Build note in the
scene doc, then `shared/world-games/operon.ts`, `common.ts` and the per-family files named there (`ashore.ts`,
`ferry.ts`, ...). The old K renderers in `shared/scenes/world/*.tsx` show the interaction to keep. Reuse the wording of
each activity's existing strings files (K stories, hints, French). `index.ts` and `generate.test.ts` are deleted;
`bank.json` too (`groups-of-snap`, `how-many-left`).

| Agent | Grade (variant) | Games |
|---|---|---|
| 1 | K a (13) | preschool-act-out-add-take (reference, done), preschool-all-together, preschool-how-many-altogether, one-more-one-less, preschool-how-many-left, snack-nibbles, preschool-story-plus-or-minus, preschool-which-picture, draw-the-story, preschool-solve-it, preschool-number-sentences, sentence-builder, make-ten-friends |
| 2 | K b (12) | preschool-make-ten, ten-pairs-match, five-fact-fishing, preschool-facts-within-five, bridge-to-twenty, teen-train, fair-or-not-plates, preschool-fair-shares, equal-groups-bags, groups-of-snap, how-many-left, baseline-concrete-addition-subtraction |
| 3 | G1 a (14) | bond-pairs-memory, syllabus-g1-number-bonds-within-10, swap-and-check-towers, syllabus-g1-swap-and-group-addends, friendly-pairs-trio, three-dice-ten-hunt, difference-towers, missing-part-bag, three-kinds-of-minus, fact-family-houses, syllabus-g1-related-addition-subtraction-facts, syllabus-g1-adds-to-two-digit-number, tens-ones-blocks-add, syllabus-g1-subtracts-multiples-of-ten |
| 4 | G1 b (14) | syllabus-g2-adds-subtracts-within-100-fluently, tens-then-ones-jump-line, regroup-the-blocks, trade-ten-for-ones, sticker-sheet-groups, syllabus-g2-writes-equal-groups-and-arrays-as-multiplication, array-turner, syllabus-g2-arrays-show-multiplication-commutative, fair-share-picnic, share-or-group-sort, array-rows-skip-count, table-track-runner, ten-frame-facts-puzzle, within-ten-flash-race |
| 5 | G2 a (13) | bond-bubble-pop, fact-flash-race, syllabus-g2-number-bonds-within-20, subtraction-lighthouse, g2-check-subtraction-with-addition, syllabus-g2-addition-commutative-subtraction-not, column-carry-machine, sum-bridge-puzzle, syllabus-g2-add-subtract-two-digit-with-regrouping, trade-a-ten-subtraction, g2-add-four-2digit, shopping-list-total, syllabus-g2-adds-up-to-four-two-digit-numbers |
| 6 | G2 b (13) | draw-the-blocks-subtract, g2-add-within-1000-models, syllabus-g2-adds-subtracts-within-1000-base-ten, column-and-blocks-link, syllabus-g3-add-subtract-three-digit-columns, zero-trouble-columns, array-to-sentence, equal-groups-to-times, division-from-the-table, table-tennis-2-5-10, syllabus-g2-times-tables-2-5-10, double-for-four, syllabus-g3-times-tables-3-4-8 |
| 7 | G2 c (13) | three-and-four-array-builder, syllabus-g3-times-tables-6-7-9, syllabus-g3-multiplication-commutative-division-not, turn-the-array, zero-and-one-magic-doors, grid-method-tiles, syllabus-g3-multiplies-by-multiple-of-10, syllabus-g3-multiplies-two-digit-by-one-digit-written, syllabus-g3-divides-by-thinking-multiplication, syllabus-g2-division-sharing-grouping-remainders, share-the-leftovers, syllabus-g2-meets-remainders-in-sharing, syllabus-g3-divides-with-remainder |
| 8 | G3 a (10) | carry-the-crate, exchange-station, zero-bridge-subtract, broken-column-hunt, syllabus-g4-knows-tables-to-12x12, table-gap-puzzle, twelve-pack-division, grid-method-builder, share-out-leftovers, short-division-stack |
| 9 | G3 b (10) | area-model-multiplier, partial-products-sum-race, bracket-first, bracket-or-not-pairs, three-factor-shortcut, split-and-multiply, vanishing-multiplier, zero-and-one-facts, syllabus-g3-checks-subtraction-with-inverse-addition, syllabus-g3-all-facts-to-10-x-10 |
| 10 | G4 a (14) | column-regroup-blocks, subtraction-error-hunt, inverse-check-detective, line-up-the-point, syllabus-g5-adds-subtracts-whole-decimals-columns, area-model-builder, syllabus-g4-multiplies-three-digit-by-one-digit, partial-product-lanes, syllabus-g5-multiplies-four-digit-by-two-digit, decimal-times-whole-grid, share-out-long-division, short-division-stairs, syllabus-g4-divides-three-digit-by-one-digit-with-remainder, remainder-sort-stories |
| 11 | G4 b (14) | syllabus-g4-decides-what-to-do-with-remainder, chunking-by-tens, syllabus-g4-tells-times-as-many-from-more-than, times-or-more-sort, regroup-factors-race, split-and-multiply-builder, operation-order-race, order-of-operations-error-hunt, bracket-bonanza, bracket-or-not-match, two-by-two-box-method, syllabus-g4-add-subtract-four-digit-across-zeros, syllabus-g4-checks-results-rounding-inverse, syllabus-g4-uses-distributive-associative-properties |
| 12 | G5 (18) | partial-products-grid, money-times-whole-machine, area-of-a-decimal-rectangle, decimal-scaling-machine, long-division-error-hunt, syllabus-g5-divides-by-two-digit-expresses-remainder, remainder-in-the-story, share-the-leftover, equal-quotient-pairs, how-many-quarters-fit, syllabus-g5-applies-order-of-operations, expression-tower-puzzle, power-first-spotter, method-matchmaker, syllabus-g5-picks-method-mental-written-calculator, column-slip-hunt, line-up-the-point-columns, syllabus-g5-multiplies-divides-decimals-by-whole-numbers |
| 13 | G6 (10) | bracket-bandit, order-chain-builder, power-order-puzzle, which-first-sort, column-why, distribute-detective, binomial-area-lab, match-area-to-product, index-law-machine, index-law-slip-hunt |

Ids with `g2` / `g3` / `g4` / `g5` in the name can belong to the grade below; the grade in `activity.json` is the one
that counts. `how-many-left` and
`baseline-concrete-addition-subtraction` have no grade: add `"grade": "K"` (and integer `tiers` [1,2,3] for the
baseline).

### Versions (next major of each activity's current version)
- Most activities 2.0.0 -> **3.0.0**.
- K at 3.0.0 -> **4.0.0**; `preschool-fair-shares` 4.0.0 -> **5.0.0**.
- `groups-of-snap`, `how-many-left`, `baseline-concrete-addition-subtraction` 1.0.0 -> **2.0.0**.

## 5. Integrate and check (skill step 4)
- No catalogue additions. `catalogue/unlisted.json` keeps the two uncatalogued ids.
- Assemble and validate all 168; `npm run lint`, `typecheck`, `catalogue:check`, `activities:versions`; vitest
  `engine/gameConformance.test.ts src scripts shared` in the background (long).
- `shared/world-games/operon.ts` **keeps a user**: `islands/mental-fluency/activities/
  syllabus-g2-adds-subtracts-multiples-of-10`. Leave it and its tests. Check `slipCoverage.baseline.json`,
  `feedback.baseline.json`, `headless*` and `scripts/world-games/operon.mjs`, which may expect operations bundles; an
  island made only of games has no bundle. Per-family files with no other user are left in place, noted in spec.md.
- The old games tagged misconceptions (`forgot-carry` and others). Standalone games report only items: that signal is
  lost, as on Chancery.
- Screenshots: `shoot.mjs <maths dir> operations <outDir>`; look once in French as well, and K with sound off.
- Before any push: `node --experimental-strip-types scripts/testDeploy.ts <last deployed sha>`.
