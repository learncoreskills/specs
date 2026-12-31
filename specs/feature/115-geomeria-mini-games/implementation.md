# Geomeria: how to implement

Follow the `island-mini-games` skill from step 2. Step 1 (scenes) is done. Paths below are in `../subjects/mathematics`.

## 0. Before starting
- The maths tree must be clean. On 2026-12-31 it still held the uncommitted Chartlands games (spec 102): the owner
  must review and commit them first.
- No `scripts/finish` loop running.
- Island folder `islands/shapes-angles` (code GEO): 159 activities, none has a `game.html` yet.

## 1. World `worlds/geomeria/`
`worlds/Geomeria.md` (the plan) exists; the folder does not.

`world.json`: `id` geomeria, `name` Geomeria / Geomeria, `subjectArea` "geometry" (check against the world schema),
`mascot` 🦊, `props` 📄 🪞 📐 🧊 🔷, mood "A folded-paper land of shapes and mirrors.", voice "Kubo the paper fox wants
to fold or build something. Curious and quick. Celebrate trying.", rules as in Chartlands, last one replaced by
"Folding, turning and building are the maths."

Variants (one per grade):

| Variant | Place (en / fr) | --bg-top | --bg-mid | --ground |
|---|---|---|---|---|
| k | Paper Meadow / La prairie de papier | #a9dcff | #eaf7ff | #a5d98a |
| g1 | Folding Harbour / Le port plié | #9fd4e8 | #e2f4fa | #d9b98a |
| g2 | Crease Orchard / Le verger aux plis | #ffd59a | #fff0d8 | #9bcb72 |
| g3 | Tile Town / La ville des carreaux | #ffc3a0 | #ffe9dc | #c99a78 |
| g4 | Compass Cliffs / Les falaises du compas | #a8c6f5 | #e5eefd | #b6a48c |
| g5 | Blueprint Yard / La cour des plans | #b7b0ea | #ebe8fb | #9aa6b8 |
| g6 | Surveyor's Peak / Le pic du géomètre | #8fa8d8 | #d9e3f7 | #9a9aa6 |

`theme.css`: copy `worlds/chartlands/theme.css`, then change:
- `--ink:#12304a; --accent-ink:#12304a; --night:#5a2c14; --soft:#ffe6d3; --veil:rgba(90,44,20,.88)`
- replace `--barbu*` and `--belly` with `--kubo:#f08c4a; --kubo-ear:#d96a28; --kubo-dark:#b55420; --belly:#fff4e4`
- `.counter` background: a paper mat with a faint square grid of `--soft` lines both ways on `--paper`
- `.friend.happy .ears` animation "flap" (ears tip out and back, 3 times) instead of `.stamp`
- scene classes: `.spin` (paper pinwheel), `.drift`, `.flap`, `.hop`
- `.tray` (row of shape buttons), `.pt` (round grid-point button, hit area at least 36px), `.shape` (button with no
  frame around an SVG), French text must wrap

## 2. Frame `worlds/geomeria/shell.js`
Copy **`worlds/chartlands/shell.js`** (newer than Chancery: `ui_` keys). Keep protocol, rounds, helpers and `var Fair`.
Drop `chart`, `tally`, `table` if no game needs them (the game 143 log may use `table`: keep it).

### Friend `kubo(pose)`
Same shapes as the app card (`app/apps/web/src/components/sea/drawings/friends.tsx`, `kubo`, middle size).
`viewBox="0 0 120 110"`, class `friend <pose>`, everything in `<g transform="translate(44 104) scale(1.75)">`, back to
front:

1. ears (`<g class="ears">`), for s = -1 and 1: `M(4s) -36 L(20s) -53 L(19s) -24 Z` `--kubo-ear`
2. tail: `M14 -6 L43 -22 L22 -25 Z` `--kubo-ear`
3. feet: ellipses (-10,-3) and (10,-3) r(6,4) `--kubo-dark`
4. body: ellipse (0,-21) r(20,18) `--kubo`
5. belly: ellipse (0,-13.7) r(13.2,9.9) `--belly`
6. chest fold: `M-9 -19h18L0 -9Z` `--belly`
7. eyes: (±6.8,-27) r(4.5,5.2) `--ink`, each with a r1.6 `--paper` glint up-left
8. smile: `M-4 -18q4 4 8 0`, stroke `--ink` 2.4 (shrug: `M-4 -15q4 -4 8 0`, eyes 1.5 lower, ears drooped 8°)

### Words (`COMMON`)

| Key | en | fr |
|---|---|---|
| done | It is all folded! | Tout est plié ! |
| yes | Yes! It snaps into shape. | Oui ! Tout s'emboîte. |

All other keys as in Chartlands.

### Progress
Ten `◆` marks styled like Chartlands `.lights`, filled ones drawn as folded diamonds.

### `fairScene` (opening and closing)
Viewbox 400×300: sky with a folded-paper sun and two drifting paper clouds; faceted paper mountains; a turning
pinwheel (left); a house made of a square and a triangle with a mirror pond (right); three paper birds; ground; Kubo
(pose `happy`) hopping in the middle at x115 y108, 170×156. Animate only under `body:not(.rm)`.

### New helpers (build once here, so games do not copy them)

| Helper | Does |
|---|---|
| `F.shape(o)` | SVG paper polygon, circle or oval from a kind or points, with turn, size, colour mark and outline |
| `F.solid(kind, o)` | cube, cuboid, sphere, cylinder, cone, pyramid, prisms; flat-shaded faces, `turn` |
| `F.nudge(label, onStep, o)` | − / + pair, optional big step (turn, slide, swing, open) |
| `F.grid(o)` | dot or square grid of real buttons; returns picked points or cells; draws segments |
| `F.angle(o)` / `F.protractor(o)` | two arms with arc or square mark; protractor with two scales |
| `F.pick2(items, bins)` | tap item then target (thin wrapper over `F.sorter` for drawn shapes) |
| `F.say(key)` / `F.speak(text)` | reads a text aloud; in variant `k` the goal is read at each round start when sound is on |
| `F.num(v, places)` | number as shown, French decimal comma |
| `F.pad(onChange)` | digit buttons, decimal key, erase; `value()` is a point-decimal string or null |

`F.num` and `F.pad`: copy from the proportia frame if it exists by then, with the same names.

Read "Shared by all games" and "Build conventions" of the scene doc, and scan its Build lines for further shared needs
before the reference game: builders may not edit the frame.

## 3. Reference game
`preschool-name-shapes` (K, variant k): exercises shapes, speech, picture-only play and a port. Pass assemble,
validate and `test:game` before handing out the rest. Check `vertex-tap-count` or `angle-type-sort` next if the frame
changes.

## 4. Builders (one sonnet agent each, `builder-brief.md`)
Island `shapes-angles`, world `geomeria`, variant = grade in lower case. Maths ranges: the game's Build line, then
`shared/world-games/<name>.ts` ("port X") or `geomeria.ts` ("engine family/kind"), and `shared/scenes/world/<Name>Game.tsx`
for the play of ported games. Read `index.ts` before deleting it (`preschool-shapes-around` also has session mixing
rules).

| Agent | Grade | Games |
|---|---|---|
| 1 | K a (9) | baseline-shape-recognition (variant k), preschool-name-shapes (reference, done), shape-bingo, shape-sorter-box, preschool-is-it-a-rectangle, tilted-shapes, preschool-match-shapes, shape-pairs-trail, shape-shadow-match |
| 2 | K b (9) | preschool-count-the-sides, side-tapper, preschool-sides-or-corners, corners-and-curves, corner-pop, preschool-name-the-thing, preschool-solid-match, solid-bingo, preschool-solid-or-flat |
| 3 | K c (9) | shadow-guess, preschool-roll-or-stack, solids-roll-bins, stack-the-tower, preschool-bigger-shape, tangram-two, two-make-one, preschool-shape-hunt, preschool-shapes-around |
| 4 | G1 a (9) | shape-name-hunt, syllabus-g1-names-2d-3d-shapes, syllabus-g1-shape-orientation-invariance, tilted-shape-sort, sides-and-corners-count, what-makes-a-triangle, mystery-solid-bag, shape-scavenger-hunt, syllabus-g1-matches-3d-shapes-to-objects |
| 5 | G1 b (9) | block-tower-model, syllabus-g1-builds-composite-shapes, tangram-house, syllabus-g1-copies-a-figure-on-a-grid, dot-paper-twin, curved-or-straight-sort, syllabus-g1-straight-and-curved-lines, connect-the-dots-ruler, ruler-line-draw |
| 6 | G2 a (14) | polygon-name-match, syllabus-g2-describes-polygons-by-sides-and-vertices, vertex-tap-count, syllabus-g2-counts-shape-properties, shape-twins, mystery-shape-clues, syllabus-g2-counts-faces-edges-vertices-of-3d-shapes, solid-sticker-count, faces-of-the-solid, sort-shapes-by-properties, odd-one-out-shape, draw-on-dot-grid, shape-recipe-draw, syllabus-g2-draws-shapes-with-given-attributes |
| 7 | G2 b (14) | fold-and-mirror-butterfly, syllabus-g2-recognises-line-of-symmetry, symmetric-or-not, corner-checker, right-angle-room-hunt, syllabus-g2-recognises-right-angles, draw-segment-ruler, measure-the-segment-trail, syllabus-g2-line-segments-and-points-on-a-straight-line, ruler-line-up, connect-the-straight-dots, rows-times-columns-link, syllabus-g2-splits-rectangle-into-rows-and-columns, tile-the-rectangle |
| 8 | G3 a (10) | rectangle-club, square-is-a-rectangle, lean-the-rectangle, kite-and-trapezoid-spot, syllabus-g3-classifies-quadrilaterals, quad-sorting-hoops, syllabus-g3-splits-shapes-into-equal-parts-unit-fractions, name-the-piece, fair-share-cutter, same-area-different-look |
| 9 | G3 b (9) | syllabus-g3-identifies-right-angles, corner-checker-hunt, angle-compare-sort, syllabus-g3-identifies-parallel-perpendicular-lines, horizon-and-plumb, line-drawing-challenge, straws-and-clay-build, build-and-view, syllabus-g3-recognizes-3d-shapes-from-views |
| 10 | G4 a (14) | line-family-sort, syllabus-g4-identifies-points-lines-segments-rays-parallel-perpendicular, parallel-perpendicular-hunt, draw-parallel-perpendicular-tool, angle-type-sort, syllabus-g4-names-acute-right-obtuse-straight-reflex-angles, syllabus-g4-measures-draws-angle-with-protractor, protractor-reader, angle-builder, syllabus-g4-angles-on-line-and-around-point, straight-line-missing-angle, pizza-slice-angles, triangle-sides-sort, syllabus-g4-classifies-triangles-by-sides-and-angles |
| 11 | G4 b (13) | syllabus-g3-classifies-triangles, triangle-angle-sort, regular-or-not-checker, syllabus-g4-distinguishes-regular-from-irregular-polygons, fold-and-find-mirrors, syllabus-g4-finds-lines-of-symmetry, diagonal-mirror-puzzle, symmetric-completion, circle-parts-label-match, compass-circle, syllabus-g4-names-parts-of-a-circle, solid-sorter, syllabus-g4-describes-prisms-and-pyramids-by-faces-edges-vertices |
| 12 | G5 a (11) | shape-family-tree-builder, syllabus-g5-classifies-2d-shapes-in-hierarchy, mystery-shape-twenty-questions, diagonal-detective, syllabus-g5-names-parts-of-circle, circle-label-and-measure, radius-diameter-flipper, circle-in-a-box-measure, syllabus-g4-triangle-angles-sum-180, missing-angle-triangle-puzzle, quad-angle-tear-and-fit |
| 13 | G5 b (11) | syllabus-g5-finds-unknown-angles-angle-sums, crossing-lines-angle-pairs, find-the-crossed-angle, compass-circle-pattern, protractor-triangle-builder, syllabus-g5-draws-shape-accurately-from-specification, draw-the-net, net-fold-tester, syllabus-g5-identifies-net-of-cube-solids, build-from-views, top-front-side-match |
| 14 | G6 a (9) | angle-chase, line-and-point-fill, cross-lines-explorer, opposite-or-not, parallel-lines-explorer, f-or-z-hunt, co-interior-check, angle-chain-puzzle, reason-card-match |
| 15 | G6 b (9) | reason-or-wrong, compass-studio, treasure-by-bisector, stick-triangle-lab, arc-triangle-builder, will-it-close, longest-side-limit, same-triangle-sorter, flexible-frame |

The grade in `activity.json` counts, not the one in the id. Run the agents a few at a time.

Version = next major of each activity's current version: most are 2.0.0 → **3.0.0**; those at 3.0.0 (the K and G1
ported games) → **4.0.0**; `baseline-shape-recognition` 1.0.0 → **2.0.0** (no grade: keep it so; `tiers` [1,2,3]).

Add to each brief: "No single yes/no round. No readout that solves the task. K games play without reading. French
numbers use the decimal comma."

Ported games are richer than the brief's 80 to 180 lines: allow up to about 300.

## 5. Integrate and check (skill step 4)
- No catalogue additions (158 of 158 graded ids catalogued; baseline is in `catalogue/unlisted.json`).
- Baseline is referenced by `src/curriculum.ts` and the alias map: keep its id and competency.
- Screenshots: `shoot.mjs <maths dir> shapes-angles <outDir>`; look once in French.
- Variety: 10 different questions per game over several seeds and tiers, above all the K games with 4 solids.
- Lose their last user (leave them, note it in spec.md as in 102): `shared/world-games/geomeria.ts`, the Geomeria
  generator modules beside it, `strings-ge.ts`, and the matching `shared/scenes/world/*Game.tsx`. Their tests stay.
- Before any push: `node --experimental-strip-types scripts/testDeploy.ts <last deployed sha>`.
