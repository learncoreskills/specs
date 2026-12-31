# Primoria: how to implement

Follow the `island-mini-games` skill from step 2. Step 1 (scenes) is done. Paths below are in `../subjects/mathematics`.

## 0. Before starting
- The maths tree must be clean. On 2026-12-31 it still held the uncommitted Chartlands games (spec 102): the owner
  must review and commit them first.
- No `scripts/finish` loop running.
- Ask the owner about the four K games (spec.md): they already are hand-made mini-games.

## 1. World `worlds/primoria/`
`worlds/Primoria.md` (the plan) already exists; the folder does not.

`world.json` (same shape as Chartlands, checked by `engine/world.ts`): `id` primoria, `name` Primoria / Primoria,
`subjectArea` "number-theory", `mascot` 💎, `props` 💎 🏮 🔑 🚪 🪨, `mood` "Glowing crystal caves where numbers pair up,
split into teams and open stone doors.", voice "Krista the crystal friend needs a door opened with the right crystals.
Bright and curious. Celebrate trying.", rules as in Chartlands but the third is "Pairing, splitting and grouping are the
maths."

Variants (one per grade; light tops so `--ink` text stays readable):

| Variant | Place | --bg-top | --bg-mid | --ground |
|---|---|---|---|---|
| k | Glow-worm Nook | #d9c8ff | #f3edff | #a9c98f |
| g1 | Twin Pool Cavern | #b9d4ff | #e6f0ff | #8fb4c4 |
| g2 | Echo Tunnels | #c7b8f4 | #ebe5ff | #a58fb8 |
| g3 | Tile Hall | #f0c4ee | #fde9fb | #c0a184 |
| g4 | Lantern Gate | #ffd3a6 | #fff0dc | #9c86a8 |
| g5 | Prime Vault | #b3a4ee | #e2dcfd | #8a86a8 |
| g6 | The Deep Geode | #a89ae0 | #d9d2f5 | #7e6c99 |

`theme.css`: copy `worlds/chartlands/theme.css`, then change:
- `--ink:#22164a; --accent-ink:#22164a; --night:#2e1f66; --soft:#ece4ff; --veil:rgba(46,31,102,.88)`
- replace `--barbu*` with `--krista:#b595f5; --krista-dark:#6b45b8; --spike:#8f6ae0; --belly:#f1e9ff`
- `.counter` background: cave wall, faint `radial-gradient` dots of `--soft` on `--paper`
- `.friend.happy .spikes` animation "chime" (spikes glow and grow, 3 times) instead of `.stamp`
- scene classes: `.glint` (twinkle), `.lamp` (sway), `.drip` (fall and fade), `.hop`

## 2. Frame `worlds/primoria/shell.js`
Copy **`worlds/chartlands/shell.js`** (keeps `ui_` keys, `speak`). Keep protocol, rounds, helpers and `var Fair`.
Drop `chart`, `tally`, `table` if no design needs them (game 47/48 do not).

### Friend `krista(pose)`
Same shapes as the app card (`app/apps/web/src/components/sea/drawings/friends.tsx`, `krista`, middle size).
`viewBox="0 0 120 110"`, class `friend <pose>`, everything in `<g transform="translate(60 100) scale(1.8)">`, back to
front:

1. spikes in `<g class="spikes">`, fill `--spike`, six triangles: for i = 0..5, a = π(0.08 + 0.168·i),
   base centre (−20·cos a, −21 − 18·sin a), tip (−32·cos a, −21 − 30·sin a); path from (x−4, y+3) to the tip to
   (x+4, y+3), closed
2. feet: ellipses (±10,−3) r(6,4) `--krista-dark`
3. body: ellipse (0,−21) r(20,18) `--krista`
4. belly: ellipse (0,−13.7) r(13.2,9.9) `--belly`
5. eyes: (±6.8,−27) r(4.5,5.2) `--ink`, each with a r1.6 `--paper` glint up-left
6. smile: `M-4 -18q4 4 8 0`, stroke `--ink` 2.4 (shrug: `M-4 -15q4 -4 8 0`, eyes 1.5 lower)

Happy pose adds three small `--glow` stars around the spikes. The shape is checked against her app card after building.

### Words (`COMMON`)

| Key | en | fr |
|---|---|---|
| done | The great door is open! | La grande porte est ouverte ! |
| yes | Yes! The crystals ring. | Oui ! Les cristaux tintent. |
| again | Not yet. Look at the dark crystal, then try again. | Pas encore. Regarde le cristal éteint, puis réessaie. |

All other keys as in Chartlands.

### Progress
Ten `◆` marks, styled like Chartlands `.lights` (lit: `--hot`).

### `fairScene` (opening and closing)
Viewbox 400×300: cave mouth framing the sky; hanging lantern swaying (top left); crystal clusters twinkling on both
sides; a round stone door (right) that stands ajar with light on the closing screen; a few drips; ground; Krista
(pose `happy`) hopping in the middle at x115 y108, 170×156. Animate only under `body:not(.rm)`.

### New helpers (build once here, so games do not copy them)

| Helper | Does |
|---|---|
| `F.num(v)` | en `12345` / `4.5`; fr space between thousands, decimal **comma** (copy from the proportia frame if it exists by then, same name) |
| `F.pad(onChange)` | digit pad; `value()` string or null (copy from the proportia frame if it exists by then, same name) |
| `F.dial(label, min, max, start, steps, onChange)` | `stepper` with a small and a big step (±1, ±10, ±100) |
| `F.pow(b, e)` | `2³` as text |
| `F.gems(n, o)` | SVG gems in rows of two or ten, some dark (`o.dark`) |
| `F.grid(rows, cols, o)` | tile rectangle, optional tap per cell (real buttons) |
| `F.picks(items, onChange)` | toggle buttons; `value()` = ascending ids joined by `,`, or null |
| auto speak | if `make()` returns `say: true`, the goal is spoken at the start of the round (all K games) |

Rule for every game: `answer()`, `example` and ids use the plain point form; only the screen is localised.

Read "Shared by all games" and "Build conventions" in the scene doc, and scan its Build notes for further shared needs
before writing the reference game: builders may not edit the frame.

## 3. Reference game
`square-number-spotter` (G4, variant g4). Pass assemble, validate and `test:game` before handing out the rest.

## 4. Builders (one sonnet agent per line, `builder-brief.md`)
Island `number-theory`, world `primoria`. Maths ranges: the game's Build note in the scene doc, then
`shared/world-games/primoria.ts` (K: `fixpairs.ts`, `dancepairs.ts`, `lonelysock.ts`, `gemdoors.ts`, whose task and
verdict rules are kept). `index.ts` (deleted by the builder) only names `family` / `kind`.
K games are 3.0.0, so each becomes **4.0.0**; all others are 2.0.0 and become **3.0.0**.

| Agent | Grade | Games |
|---|---|---|
| 1 | K (4) | preschool-pairs, pair-up-partners, even-odd-sort, left-over-sock |
| 2 | G1 (6) | odd-even-pairing-trains, pair-up-party, hundred-square-patterns, last-digit-sorter, syllabus-g2-odd-even-numbers-and-doubles, double-it-split |
| 3 | G2 (6) | multiples-hundred-chart, multiple-or-not-bingo, frog-lands-on-multiples, table-pattern-hunt, even-or-odd-product-predict, last-digit-clues |
| 4 | G3 (5) | multiple-hunt, factor-pair-rectangles, factor-pair-sweep, factor-or-multiple-sorter, which-word-fits |
| 5 | G4 (15) | syllabus-g4-finds-factor-pairs-recognizes-multiples, factor-rainbow, multiple-hopper, common-factor-venn-sort, shared-factor-match, sieve-sweep, syllabus-g4-decides-prime-or-composite-to-100, divisible-sort-chutes, syllabus-g4-uses-divisibility-rules-2-5-10, square-and-cube-builder, square-number-spotter (reference, done), cube-stack-counter, power-notation-match, common-multiple-hopper, shared-multiple-grid |
| 6 | G5 (17) | syllabus-g5-finds-factors-common-multiples, prime-sieve-race, prime-or-composite-sorter, factor-tree-builder, prime-factor-fingerprint, coprime-matchmaker, tile-the-floor-hcf, hcf-lcm-word-puzzles, lcm-lights-flash, syllabus-g5-knows-divisibility-tests, divisible-or-not-sorter, divisibility-detective, explore-divisible-by-8-and-11, square-and-cube-flashmatch, square-cube-staircase, triangular-number-stairs, handshake-triangle-numbers |
| 7 | G6 a (10) | square-garden, root-or-not-wall, cube-stack-builder, root-match-up, root-squeeze, guess-and-square, factor-tree-forest, prime-or-break, biggest-tile, overlap-circles-hcf |
| 8 | G6 b (9) | gear-meet, overlap-circles-lcm, perfect-power-test, root-by-factors, euclid-rectangles, factor-count-predictor, clock-remainders, sieve-and-pattern-hunt, nines-check-clock |

Not built: `number-sense-primes-factors`, `number-sense-squares` (retired, `catalogue/unlisted.json`; designs 73 and 74
are kept in case the owner wants them back).

`syllabus-g2-...` is a G1 game despite its id; the grade in `activity.json` is the one that counts.

Add to each brief: "Use F.num for every number of four digits or more and every decimal; in French, factor is
« diviseur »."

## 5. Integrate and check (skill step 4)
- No catalogue additions expected (72 of 72 are catalogued; the other 2 stay unlisted).
- `shared/world-games/slipCoverage.baseline.json` and `feedback.baseline.json` list old ids: run their tests; if a
  stale entry fails, remove the entry.
- Screenshots: `shoot.mjs <maths dir> number-theory <outDir>`; look once in French. Check the K games with sound on.
- `shared/world-games/primoria.ts`, its test, `dancepairs.ts`, `fixpairs.ts`, `lonelysock.ts`, `gemdoors.ts`,
  `shared/scenes/world/{DancePairs,FixPairs,LonelySock,GemDoors}Game.tsx` and `scripts/world-games/primoria.mjs` lose
  their last user: leave them, note it in spec.md (same as 102).
- Before any push: `node --experimental-strip-types scripts/testDeploy.ts <last deployed sha>`.
