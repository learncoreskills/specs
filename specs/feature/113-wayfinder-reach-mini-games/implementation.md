# Wayfinder Reach: how to implement

Follow the `island-mini-games` skill from step 2. Step 1 (scenes) is done. Paths below are in `../subjects/mathematics`.

## 0. Before starting
- The maths tree must be clean. Chartlands (spec 102) was uncommitted on 2026-12-31: the owner must review and commit
  it first. Other island preparations (specs 103 onward) may be built in between.
- No `scripts/finish` loop running.

## 1. World `worlds/wayfinder-reach/`
`worlds/Wayfinder-Reach.md` (the plan) exists; the folder does not. Confirm `engine/world.ts` accepts a hyphenated id.

`world.json`: `id` wayfinder-reach, `name` Wayfinder Reach / Wayfinder Reach, `subjectArea` "position", `mood` "Open
sea charts, small islands and robot routes, growing with the child.", `mascot` 🐉, `props` 🧭 📍 ➡️ 🗺️ 🚩, voice
"Bousso the compass dragon knows the way but needs you to say it or draw it. Calm and keen. Celebrate trying.", rules
as in Chartlands plus "The route, the turn and the point are the maths."

| Variant | Place | --bg-top | --bg-mid | --ground |
|---|---|---|---|---|
| k | Teddy Cove | #a6ddff | #e6f6ff | #f0d69a |
| g1 | Harbour Walk | #ffcf9e | #fff0de | #b98a5e |
| g2 | Grid Isles | #93dccb | #dff6f0 | #8fcb78 |
| g3 | Compass Point | #9ec6f5 | #e0eefd | #a9a294 |
| g4 | Mirror Lagoon | #8fd6e6 | #dcf5fa | #5fb3a6 |
| g5 | Four-Quarter Reef | #b9b0ee | #eae6ff | #d69a8a |
| g6 | The Chartmaker's Tower | #f2c48d | #fbe7cc | #8a7a6a |

`theme.css`: copy `worlds/chartlands/theme.css`, then change:
- `--ink:#12304a; --accent-ink:#12304a; --night:#0f4a37; --soft:#d8f3e6; --glow:#ffe58a; --veil:rgba(15,74,55,.88)`
- replace `--barbu*` with `--bousso:#3fbf8a; --bousso-dark:#1f7a54; --belly:#dcfbe9; --needle:#4a6a82; --sea:#7cc4e8`
- `.counter` background: chart paper, `repeating-linear-gradient` of `--soft` lines both ways on `--paper`
- replace `.friend.happy .stamp` with `.friend.happy .needle` animation "spin" (one full turn, twice)
- add `.board` (square CSS grid, max-width 100%), `.board>button{min-width:0;min-height:0;padding:0;border-radius:6px;aspect-ratio:1}`,
  `.pad` (3x3 nudge arrows, 48px), scene classes `.wave` (drift), `.beam` (turn), `.flag` (sway). All motion only under
  `body:not(.rm)`.
- drop the `.chart`, `.axis`, `.col`, `.well`, `.fill`, `.tally`, `.sheet`, `.wheel` rules if no game uses them.

## 2. Frame `worlds/wayfinder-reach/shell.js`
Copy `worlds/chartlands/shell.js`. Keep protocol, rounds, helpers, `var Fair`. Remove `chart`, `tally`, `table`,
`wheel`.

### Friend `bousso(pose)`
Same shapes as the app card (`app/apps/web/src/components/sea/drawings/friends.tsx`, `bousso`, middle size).
`viewBox="0 0 120 110"`, class `friend <pose>`, everything in `<g transform="translate(60 100) scale(2)">`, back to front:

1. tail: `M14 -7q18 6 14 -10q-2 -10 -10 -4`, stroke `--bousso` 7, round caps
2. four spikes, fill `--bousso-dark`: `M-23.4 -22.5L-28.1 -27.7L-15.4 -22.5Z`, `M-12.5 -34.3L-12.3 -45.4L-4.5 -34.3Z`,
   `M4.5 -34.3L12.3 -45.4L12.5 -34.3Z`, `M15.4 -22.5L28.1 -27.7L23.4 -22.5Z`
3. feet: ellipses (-10,-3) and (10,-3) r(6,4) `--bousso-dark`
4. body: ellipse (0,-21) r(20,18) `--bousso`
5. belly: ellipse (0,-13.7) r(13.2,9.9) `--belly`
6. compass: circle (0,-9.9) r7 `--paper`, stroke `--ink` 1.5; group `needle`: `M0 -15.9l3 6h-6Z` `--red`,
   `M0 -3.9l3 -6h-6Z` `--needle`
7. eyes: (±6.8,-27) r(4.5,5.2) `--ink`, glint r1.6 `--paper` at (x-1.35, y-1.8)
8. smile: `M-4 -18q4 4 8 0`, stroke `--ink` 2.4 (shrug: `M-4 -16q4 -4 8 0`, eyes 1.5 lower)

Poses: idle; `happy` (needle spins, `hop`); `shrug`.

### Words (`COMMON`)

| Key | en | fr |
|---|---|---|
| done | You found the way! | Tu as trouvé le chemin ! |
| yes | Yes! Bousso is there. | Oui ! Bousso est arrivé. |
| yes (alternate) | The route lights up! | La route s'allume ! |

All other keys as in Chartlands. Add shared words: left/right (gauche/droite), up/down (haut/bas), forward
(avance), turn left / turn right (tourne à gauche / à droite), quarter, half, three-quarter, whole turn (quart de
tour, demi-tour, trois quarts de tour, tour complet), clockwise / anticlockwise (sens des aiguilles d'une montre /
sens inverse), across/up (abscisse/ordonnée for G5 and up, "vers la droite / vers le haut" below), N NE E SE S SO O NO.

### Progress
Ten `📍`-style pins drawn as `●` under a flag, styled like Chartlands `.lights`.

### `fairScene` (opening and closing)
Viewbox 400x300: sky and sun; drifting clouds; sea with two bands of waves; a small island with a striped lighthouse
and a slowly turning beam (right); a dotted route with three swaying flags; a large compass rose with a turning needle
(left); a little sailing boat; sand in the foreground; Bousso (pose `happy`) hopping at x115 y108, 170x156. Animate only
under `body:not(.rm)`.

### New helpers (build once here; builders may not edit the frame)

| Helper | Does |
|---|---|
| `F.num(v, places)` | decimal point in en, comma in fr. Copy from the proportia frame if it exists by then, same name |
| `F.say(text)` | speech in the current language (export the existing `speak`); for K cards and speaker buttons |
| `F.pt(x, y)` | `(3, 5)` in en, `(3 ; 5)` in fr, with `−` for negatives |
| `F.dir(code)` | compass letters and full name per language (O, SO, NO in fr) |
| `F.grid(o)` | cell board of buttons: `cols`, `rows`, `labels` (letters/numbers, row 1 at the bottom), `cell(c,r)`, `onTap`; returns `set(c,r,content)` |
| `F.plane(o)` | point board with axes `xmin..xmax`, `ymin..ymax`: tap a point, draw segments, mirror lines; `value()` |
| `F.nudge(onMove, onPlace)` | four arrow buttons (and Place); used with grid and plane when more than 6 lines |
| `F.turtle(o)` | robot with a visible nose on a grid: `run(moves)` returns frames, bumped, end; animates (instant under `.rm`) |
| `F.program(cards, o)` | tap-to-add card rail with remove last and clear; `value()` as a comma list |
| `F.compass(o)` | compass rose of 4 or 8 buttons, rotatable |

`F.sorter`, `F.stepper`, `F.choice` are reused from Chartlands. Most games need only these plus their own SVG.
On a 390px screen a board of 11 lines gives about 31px targets: tap then nudge is required there.

Rule for every game: `answer()`, `example` and ids use language-neutral strings (`B3`, `3,5`, `NE`, `F,L,F`, decimal
point); only the screen is localised.

## 3. Reference game
`name-the-cell` (G2, variant g2): uses `F.grid`, labels, ids and both languages. Then pass
`syllabus-g4-plots-reads-coordinates-first-quadrant` through `F.plane` before handing out the rest, so both board
helpers are proven. Both pass assemble, validate and `test:game`.

## 4. Builders (one sonnet agent each, `builder-brief.md`)
Island `position-movement`, world `wayfinder-reach`. Ranges: the game's Build note in the scene doc, then
`shared/world-games/wayfinder.ts`, `common.ts` and, for K games, the per-game file named after the family (for example
`toyroom.ts`, `notedrive.ts`), which holds rules worth copying. `index.ts` and `generate.test.ts` are deleted by the
builder. Version = next major of each activity's current version.

| Agent | Grade (variant) | Games (current version) |
|---|---|---|
| 1 | K (15, k) | find-the-toy (3), preschool-where-is-the-ball (3), teddy-room-tidy (3), behind-or-in-front (3), hide-the-teddy (2), copy-my-layout (3), preschool-copy-build (3), move-like-me (3), preschool-robot-says (2), robot-dance-moves (3), preschool-routes (3), robot-grid-moves (3), tell-the-robot (3), treasure-map-route (3), baseline-positional-language (1) |
| 2 | G1 (9, g1) | left-right-simon, syllabus-g1-left-and-right, syllabus-g1-describes-route, follow-my-steps, turn-the-puppet, g1-route-robot-grid, floor-robot-obstacle-course, classroom-plan-hunt, syllabus-g1-locates-objects-on-a-plan (all 2) |
| 3 | G2 (15, g2) | syllabus-g2-describes-turns-quarter-half-three-quarter, robot-turn-trainer, clock-hand-turns, clockwise-or-not-sort, spinner-turn-code, name-the-cell (reference, done), syllabus-g2-describes-grid-position, treasure-grid-find, grid-battle-places, map-landmark-refs, grid-token-route, shortest-route-challenge, syllabus-g2-writes-moves-to-reach-grid-target, route-debug-robot, turn-and-move-maze (all 2) |
| 4 | G3 (9, g3) | compass-rose-run, syllabus-g3-uses-compass-directions-quarter-half-turns, syllabus-g3-relates-turns-to-right-angles, robot-turn-commands, map-square-finder, syllabus-g3-uses-grid-references-and-routes, route-describer, across-then-up-hop, treasure-point-plot (all 2) |
| 5 | G4 (14, g4) | syllabus-g4-plots-reads-coordinates-first-quadrant (second reference, done), treasure-map-coordinates, connect-the-vertices, mystery-polygon-points, compass-rose-navigator, syllabus-g4-uses-compass-points-and-turns, robot-turn-routes, clock-turn-match, slide-the-shape, syllabus-g4-translates-reflects-shape-on-grid, mirror-point-hop, syllabus-g4-reflects-point-in-mirror-line-on-grid, mirror-grid-shapes, mirror-line-mystery (all 2) |
| 6 | G5 (16, g5) | syllabus-g5-uses-first-quadrant-coordinates-real-world, four-quadrant-battleship, syllabus-g5-plots-coordinates-all-four-quadrants, complete-the-rectangle, mirror-point-hunt, map-distance-measurer, syllabus-g5-uses-scale-on-plan-or-map, scale-a-room-plan, scale-ratio-match, slide-to-target-grid, describe-the-move-coordinates, syllabus-g5-translates-reflects-shapes-on-grid, mirror-line-grid-reflector, reflect-in-axes-coordinates, syllabus-g5-rotates-shape-about-point, turn-it-90-explorer (all 2) |
| 7 | G6 (6, g6) | enlarge-from-centre, ray-and-measure, shrink-ray, similar-or-not, photocopier-puzzle, square-count-grow (all 2) |

Total 84. A "3" becomes 4.0.0, a "2" becomes 3.0.0, the "1" becomes 2.0.0. Ids with `g2` / `g4` in the name can belong
to another grade; the grade in `activity.json` is the one that counts. No activity has a `game.html` yet.

`baseline-positional-language` has no `grade` in `activity.json`: keep it that way, use variant k, and confirm
validate accepts it; skip it if the owner retires it (see spec.md).

Add to each brief: "Judge programs and routes by running them. Use F.pt / F.dir / F.num for anything shown; answer
strings stay language-neutral. Shapes that are slid, flipped or turned must be asymmetric."

## 5. Integrate and check (skill step 4)
- No catalogue additions needed (83 of 84 catalogued; the baseline is left out as today).
- Screenshots: `shoot.mjs <maths dir> position-movement <outDir>`; look once in French (coordinates, O/NO/SO) and check
  that the large boards fit 390x700.
- Play checks worth a unit-less manual pass: judge() accepts alternative routes (13, 22, 46), both half-turn ways
  (20, 77, 78), any untangled order (52).
- `shared/world-games/wayfinder.ts`, `wayfinder.test.ts`, the per-game K files and their scenes in `shared/scenes/world`
  lose their last user: leave them, note it in spec.md (same as 102).
- `worlds/Wayfinder-Reach.md`: tick the built games if the owner wants the plan kept current.
- Before any push: `node --experimental-strip-types scripts/testDeploy.ts <last deployed sha>`.
