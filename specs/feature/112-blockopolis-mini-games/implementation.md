# Blockopolis: how to implement

Follow the `island-mini-games` skill from step 2. Step 1 (scenes) is done. Paths below are in `../subjects/mathematics`.

## 0. Before starting
- The maths tree must be clean. On 2026-12-31 it still held the uncommitted Chartlands games (spec 102): the owner
  must review and commit them first.
- No `scripts/finish` loop running.

## 1. World `worlds/blockopolis/`
`worlds/Blockopolis.md` (the plan) already exists; the folder does not.

`world.json`: `id` blockopolis, `name` Blockopolis / Blockopolis, `subjectArea` "place-value" (check against the world
schema), `mascot` 💧, `props` 🧱 🏗️ 🧊 🪣 ⛵, voice "Plouf the water friend is building and needs the right blocks.
Splashy and cheerful. Celebrate trying.", rules as in Chartlands plus "Bundling, trading and moving places are the
maths."

Variants (one per grade):

| Variant | Place | --bg-top | --bg-mid | --ground |
|---|---|---|---|---|
| k | Window Pond | #a8dcff | #e6f6ff | #8fd0e8 |
| g1 | Stick Beach | #ffd59a | #fff0d4 | #e3c27f |
| g2 | Hundred Harbour | #9fd0f0 | #dff1fb | #7fb8d0 |
| g3 | Thousand Towers | #ffc08a | #ffe7d0 | #c99a6a |
| g4 | Million Avenue | #c6b8f2 | #eee9ff | #8fa8b8 |
| g5 | Decimal Docks | #9ad8d0 | #e0f6f2 | #6fae9f |
| g6 | Power Skyline | #8aa0e0 | #d4defa | #7c86a8 |

`theme.css`: copy `worlds/chartlands/theme.css`, then change:
- `--ink:#12304a; --accent-ink:#12304a; --accent:#ffb347; --night:#12406b; --soft:#d6ecfb; --veil:rgba(18,64,107,.88)`
- replace `--barbu*` and `--belly` with `--plouf:#4da8e8; --plouf-dark:#2f7fc4; --foam:#eaf7ff; --horn:#fff1cf; --horn-line:#e0b96a`
- `.counter` background: a blueprint grid, `repeating-linear-gradient` of `--soft` lines both ways on `--paper`
- `.friend.happy .drops` animation "splash" (drops rise and fall, 3 times) instead of `.stamp`
- block classes: `.cube` (ones, `--blue`), `.rod` (`--green`), `.flat` (`--red`), `.big` is taken: use `.kube` for
  thousands (`--purple`); all with ink outlines and visible unit marks
- scene classes: `.wave` (slide sideways), `.drop` (rise), `.crane` (sway), `.hop`
- the plot must fit 390 px: a hundred flat drawn at about 60 px, rods 6 x 60 px

## 2. Frame `worlds/blockopolis/shell.js`
Copy **`worlds/chartlands/shell.js`** (newer than Chancery: `ui_` keys, `table`). Keep protocol, rounds, helpers and
`var Fair`. Drop `chart`, `tally` and `wheel` unless a design needs them.

### Friend `plouf(pose)`
Same shapes as the app's middle form (`app/apps/web/src/components/sea/drawings/Creature.tsx`, `plouf.forms[1]`; he is
a creature, not in `friends.tsx`). `viewBox="0 0 120 110"`, class `friend <pose>`, shapes in
`<g transform="translate(60 100) scale(1.2)">`, back to front:

1. tail `M22-18C34-18 34-38 47-46 44-32 48-28 49-18 44-4 28 0 16-6Z` `--plouf-dark`
2. body `M-40-24C-40-54 4-58 24-30 34-12 22 0-4 0-30 0-40-8-40-24Z` `--plouf`
3. back `M6-48C26-36 34-10 10-1 24 0 32-12 24-30 19-39 12-45 6-48Z` `--plouf-dark`
4. belly `M-39-18C-24-9-4-9 10-16 8-3-2 0-8 0-28 0-37-7-39-18Z` `--foam`
5. crest `M0-49C2-62 14-64 22-60 16-54 16-46 14-42Z` `--plouf-dark`
6. fin `M-2-14C10-10 14 2 4 6-8 2-12-6-2-14Z` `--plouf-dark`
7. horn `M-30-44L-44-70-17-50Z` `--horn`; stripes `M-37-57L-31-59M-33-50L-25-53` stroke `--horn-line` 3
8. eyes at (-28,-30) and (-12,-31), r(4.5,5.2) `--ink`, each with a r1.6 `--paper` glint up-left
9. smile `M-27-20q6 6 12 0`, stroke `--ink` 2.4 (shrug: `M-27-17q6-6 12 0`, eyes 1.5 lower)

Added for the game: three `--foam` drops with ink outline in `<g class="drops">` above the back, shown when `happy`;
a small puddle ellipse under him when `shrug`.

### Words (`COMMON`)

| Key | en | fr |
|---|---|---|
| done | The city is built! | La ville est construite ! |
| yes | Yes! Splash! The tower rises. | Oui ! Plouf ! La tour monte. |

All other keys as in Chartlands.

### Progress
Ten brick marks `▰`, styled like Chartlands `.lights`.

### `fairScene` (opening and closing)
Viewbox 400x300: sky and sun; block skyscrapers of cubes, rods and flats on the left with lit windows; a crane swinging
a block (top right); a lighthouse; water with two moving wave bands and a little boat; ground jetty; Plouf (pose
`happy`) hopping in the middle at x115 y108, 170x156, with drops. Animate only under `body:not(.rm)`.

### New helpers (build once here, so games do not copy them)
`F.num`, `F.money`, `F.pct` and `F.pad` are also planned by Proportia (103): copy them from the proportia frame if it
exists by then, with the same names. Money and percent are not used here.

| Helper | Does |
|---|---|
| `F.num(v, places)` | number as shown: en `4,306` `3.45`; fr `4 306` (no-break space) `3,45`; keeps trailing zeros when `places` is given |
| `F.pad(onChange)` | digit buttons, decimal key, erase; `value()` is a point-decimal string or null |
| `F.blocks(counts, opts)` | SVG of thousands, hundreds, tens, ones (also scattered or in fives) |
| `F.tray(o)` | +/- buttons per block size adding blocks to a plot; `counts()`; no total shown |
| `F.columns(o)` | place-value chart (names en/fr, decimal columns), digits set by tap; used by the shift games |
| `F.tenFrame(o)` | 2 x 5 cells, each a button or static (K) |
| `F.numberLine(o)` | ticks between `min` and `max`, marker moved by - / + buttons |
| `F.pow(base, exp)` | `10⁴` as a node with a real superscript |
| `F.words(n, lang)` | only if more than one game needs it; otherwise keep in the Million Number Words game |

Rule for every game: `answer()`, `example` and ids use the point form; only the screen is localised.
Read "Shared by all games" and "Build conventions" in the scene doc before writing the reference game: builders may not
edit the frame.

## 3. Reference game
`build-it-with-blocks` (G1, variant g1): exercises F.blocks, F.tray and judging by value. Pass assemble, validate and
`test:game` before handing out the rest.

## 4. Builders (one sonnet agent each, `builder-brief.md`)
Island `place-value`, world `blockopolis`. Maths ranges: the game's Build note in the scene doc, then
`shared/world-games/blockopolis.ts` (plus `towerframe.ts`, `shutter.ts`, `tellflash.ts` for K) and `common.ts`.
`index.ts` (deleted by the builder, with `generate.test.ts`) only names `family` and settings.

| Agent | Group | Games |
|---|---|---|
| 1 | K (4) + G1 (11), variants k, g1 | fill-the-frame, hide-the-counters, preschool-ten-frame, which-frame-is-right, bundle-the-sticks, ten-frame-trade-up, tens-hundred-square-jump, ten-rod-shop, build-it-with-blocks (reference, done), preschool-teen-numbers, teen-towers, place-value-mat-flip, read-the-blocks, digit-value-detective, swap-the-digits |
| 2 | G2 (18) | block-builder-trade-mat, bundle-the-hundred, syllabus-g2-partitions-three-digit-numbers, digit-spotlight, place-value-mystery-number, syllabus-g2-digit-value-in-three-digit-number, swap-the-zero, zero-keeper-game, regroup-shuffle, syllabus-g2-partitions-in-non-standard-ways, many-ways-to-build, partition-swap-puzzle, hundred-chart-ten-moves, syllabus-g2-adds-subtracts-10-or-100, ten-more-ten-less-lift, hundred-tower-builder, odometer-100-more, syllabus-g2-adds-subtracts-100 |
| 3 | G3 a (10) | digit-spotlight-4-digit, digit-worth-cards, syllabus-g3-digit-value-and-partitioning-4-digit, partition-puzzle, zero-placeholder-spot, number-hop, odometer-roll, which-digit-changes-4-digit, syllabus-g3-adds-subtracts-1-10-100-1000, nearest-ten-sort |
| 4 | G3 b (9) | syllabus-g3-rounds-to-nearest-10, round-to-ten-hill, round-it-right, syllabus-g3-rounds-to-nearest-100, which-hundred-snap, digit-slide, where-did-the-zero-go, four-digit-place-peek, thousand-block-stack |
| 5 | G4 (13) | syllabus-g4-extends-place-value-to-millions, digit-value-sort, expanded-form-builder, ten-times-ladder, decimal-place-value-hundredths, hundredths-magnifier, syllabus-g5-extends-place-value-right-of-decimal, round-to-the-landmark, rounding-place-chooser, syllabus-g4-multiplies-divides-by-10-100-1000, digit-slider-machine, shift-or-zero-trap, undo-the-shift |
| 6 | G5 (14) | digit-shift-machine, powers-of-ten-slider, bigger-or-smaller-sorter, scale-down-slider, exponent-tower-tens, ten-power-match, nearest-hundredth-hopper, syllabus-g5-rounds-decimals-to-given-places, how-precise-is-enough, round-to-fit-the-job, decimal-place-value-chart, thousandths-magnifier, decimal-order-duel, decimal-zoom-line |
| 7 | G6 (13) | digit-highlighter, which-digits-count, sf-snap, round-or-wrong, measure-to-sf, how-precise-headline, planet-scale-cards, standard-or-not, biggest-by-exponent, giant-showdown, exponent-match-up, place-value-ladder, powers-of-ten-zoom |
| 8 | Unlisted (4), only if the owner says build | place-value-multiply-divide-ten, place-value-powers-of-ten, place-value-rounding, place-value-understanding |

Ids with `g4` / `g5` in the name can belong to the grade below; the grade in `activity.json` is the one that counts.

Add to each brief: "Use F.num for every number on screen; French uses the decimal comma and a space between
thousands." For agent 8: activities have no `grade`; do not add one; variants g4, g3, g4, g4.

### Versions (next major)
`fill-the-frame`, `hide-the-counters`, `preschool-ten-frame`: 3.0.0 -> **4.0.0**. The four unlisted: 1.0.0 ->
**2.0.0**. All others (including `which-frame-is-right`): 2.0.0 -> **3.0.0**.

## 5. Integrate and check (skill step 4)
- No catalogue additions needed (92 in the grade catalogues, 4 in `catalogue/unlisted.json`).
- Screenshots: `shoot.mjs <maths dir> place-value <outDir>`; look once in French as well.
- `shared/world-games/blockopolis.ts` does **not** lose its last user: the mental-fluency activity
  `syllabus-g3-multiplies-by-10-100-mentally` still imports it. Keep it and its test. The scenes used only by the K
  games (tower frame, shutter, tell flash) lose their user: leave them, note it in spec.md (same as 102).
- Old hint and reason strings of the K games (`hint.1-3`, `reason.*`) can seed `explain()`.
- Run the maths `tests/` too: `node --experimental-strip-types scripts/testDeploy.ts <last deployed sha>` before any
  push.
