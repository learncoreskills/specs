# Numeria: how to implement

Follow the `island-mini-games` skill from step 2. Step 1 (scenes) is done. Paths below are in `../subjects/mathematics`.
Island folder `number-sense`, world `numeria`.

## 0. Before starting
- The maths tree must be clean. On 2026-12-31 it still held the uncommitted Chartlands games (spec 102): the owner
  must review and commit them first.
- No `scripts/finish` loop running.
- Ask the owner about the ten unlisted activities (recommended: not built; agent 12 is then skipped).

## 1. World `worlds/numeria/` (exists: extend, do not redesign)
`world.json`: keep `id`, `name` (fr "Numéria" as it is; the sea map writes "Numeria", owner point), `subjectArea`,
`mood`, `mascot`, `props`. Set `voice` to "Tizon the fire sheep is exploring and needs a way through. Cheerful and
playful. Celebrate trying, never scold." Add to `rules`: "Every colour also carries a shape."
Keep the three variants `meadow`, `market`, `playground` (the `_template` starter game uses the world; new-activity
scripts may pick them) and add one per grade:

| Variant | Place | --bg-top | --bg-mid | --ground | --accent |
|---|---|---|---|---|---|
| k | Counting Creek | #c6ecff | #eef9ff | #9fd98a | #ffb347 |
| g1 | Lantern Meadow | #d7f2c8 | #f3fbec | #e9d98a | #ff8fab |
| g2 | Market Bridge | #ffdfa8 | #fff4e0 | #e6b17e | #5ab4f8 |
| g3 | Stepping-Stone Valley | #bfe3d4 | #eaf7f1 | #b7a98c | #ffd43b |
| g4 | Signpost City | #cfdcff | #eef2ff | #c9b9a6 | #ffa94d |
| g5 | Cloud Observatory | #c9c2f5 | #efecff | #9db38a | #ffd166 |
| g6 | Mirror Lake | #a9cbe8 | #e2eff9 | #c4dcea | #ff9f80 |

`theme.css`:
- Keep the existing `:root` tokens and rules; append the class rules of `worlds/chartlands/theme.css` (`.lights`,
  `.goal`, `.counter`, `.row`, `.bin`, `.card`, `.chip`, `.foot`, `.friend`, `.say`, `.center`, `.sign`, `.play`, scene
  animations, reduced-motion guards, `aria-pressed`), replacing the older Numeria rule where both name one class.
  Drop the chart, wheel, tally and table rules.
- Add tokens `--red:#d93d44;--blue:#2f6fe0;--green:#1f8a4c;--yellow:#e0a100;--purple:#7c4ddb;--wood:#a9713d`.
- `engine/world.test.ts` demands that numeria and chronia declare the **same** tokens. Change that one test to
  "numeria declares every chronia token" (superset). Do not add tokens to chronia: its games would all need
  reassembling.
- Friend colours are **classes**, not tokens (literals are allowed in the theme only): `.tz-wool{fill:#5b3b48}`
  `.tz-shade{fill:#472c39}` `.tz-head{fill:#ff8552}` `.tz-brow{fill:#e0633a}` `.tz-horn{stroke:#ffe3bd;fill:none}`
  `.tz-flame{fill:#f2502b}` `.tz-flame2{fill:#ff9d5c}` `.tz-ink{fill:#12304a}` `.tz-glint{fill:#fff}`
  `.tz-mouth{stroke:#12304a;fill:none}`.
- `.counter` background: a soft stone path, `radial-gradient` dots of `--soft` on `--paper`.
- Reassemble `islands/_template/activities/_starter-game` after any theme change (its theme block must match).

## 2. Frame `worlds/numeria/shell.js` (new)
Copy `worlds/chartlands/shell.js`. Keep protocol, rounds, helpers, `ui_` keys and `var Fair`. Drop `wheel`, `chart`,
`tally`, `table`, `barbu`.

### Friend `tizon(pose)`
Same shapes as the app card (`app/apps/web/src/components/sea/drawings/Creature.tsx`, `HAND_DRAWN.tizon.forms[1]`,
the middle size; `Eye`, `Smile`, `Line` from `shapes.tsx`). `viewBox="0 0 120 110"`, class `friend <pose>`, everything in
`<g transform="translate(60 100) scale(1.35)">`, back to front:

1. flames: `M0 0C-12-2-11-14-5-20-5-14-1-15 1-27 10-18 14-4 0 0Z` `.tz-flame`, over it
   `M0-1C-6-3-5-9 0-14 5-9 6-3 0-1Z` `.tz-flame2`; one group at (30,-34) scale .95, one at (6,-44) scale .55 (class `flame`)
2. legs: rects 8x18, rx 3, `.tz-ink`, at x = -20, -9, 8, 18 (y -18)
3. wool `.tz-wool` circles (cx,cy,r): (-12,-28,14) (2,-36,15) (18,-31,15) (4,-22,16) (-10,-20,11) (23,-21,11)
4. shade `.tz-shade` circles: (20,-25,11) (11,-17,9)
5. head: ellipse (-20,-43) r(16,15) `.tz-head`
6. brow: `M-14-57C0-54 0-30-13-28-8-36-8-49-14-57Z` `.tz-brow`
7. horns: `M-28-54C-38-58-42-48-36-44M-10-56C0-62 8-54 2-47` `.tz-horn`, width 6, round caps
8. eyes at (-26,-44) and (-13,-44): ellipse r(4.5,5.2) `.tz-ink`, glint circle r1.6 `.tz-glint` offset (-1.35,-1.8)
9. smile `M-25 -34q5 5 10 0` `.tz-mouth` width 2.4 (shrug: `M-25 -31q5 -5 10 0`)

Poses: `""` idle; `happy` hops and the flames flicker tall; `shrug` flames small (scale .6), head tilts 6 degrees.

### Words (`COMMON`)

| Key | en | fr |
|---|---|---|
| done | Every lantern is lit! | Toutes les lanternes sont allumées ! |
| yes | Yes! A lantern lights up for Tizon. | Oui ! Une lanterne s’allume pour Tizon. |

All other keys as in Chartlands.

### Progress
Ten small lanterns (SVG), dim until the round is done, laid out like Chartlands `.lights`.

### `fairScene` (opening and closing)
Viewbox 400x300: sky, sun, two drifting clouds; a toy village on the left with number plates on doors; a river with a
stone bridge; lanterns swaying on poles to the right; balloons with 1, 2, 3 bobbing; Tizon (pose `happy`) hopping in
the middle at x115 y108, 170x156. Animate only under `body:not(.rm)`. Colours from the variant tokens.

### New helpers (build once here; builders may not edit the frame)
If the proportia frame exists by then, copy `num`, `pad` and `numberLine` from it, with the same names.

| Helper | Does |
|---|---|
| `F.num(v)` | en `3,070,400` / `0.75`; fr `3 070 400` (narrow no-break space) / `0,75`; true minus sign |
| `F.words(n)` | number in words in the current language: port `numberWords` from `shared/world-games/text.ts`; check it reaches the billions |
| `F.ord(n, feminine)` | `1st 2nd` / `1er 1re 2e` |
| `F.say(text)` | the shell `speak`, exposed, for listen-then-answer games |
| `F.pad(onChange, opts)` | digit buttons, erase, optional minus, decimal and `000` keys; `value()` is a point-decimal string or null |
| `F.numberLine(o)` | ticks between `min` and `max`, labels chosen by the game, marker moved by − / + buttons (big and small step), negatives allowed |
| `F.blocks(o)` | thousand cubes, hundred flats, ten rods, ones (SVG) |
| `F.dots(n, layout)` | dots, die faces, fingers, ten-frames |
| `F.lantern(on)` | the reward lantern |

Also: (a) a round may set `r.competency`, used in the item message instead of `cfg.competency` (baseline game);
(b) in variant `k` the goal is spoken when a round starts if sound is on, and the K goal card keeps text small beside a
large speaker button. Read "Shared by all games" and "Build conventions" in the scene doc, and scan the Build notes for
more shared needs before the reference game.

## 3. Reference game
`preschool-give-n` (K, variant k). Pass assemble, validate and `test:game` before handing out the rest. It also shows
that the frame works with no reading.

## 4. Builders (one sonnet agent each, `builder-brief.md`)
Maths ranges and rules: the game's Build note in the scene doc, then:
- K: `shared/world-games/<family>.ts` and the matching `shared/scenes/world/<Name>Game.tsx` (port the interaction).
- G1: the activity's own `index.ts` / `bank.json` (the builder deletes both); `syllabus-g1-*` ranges are in their `index.ts`.
- G2 to G6: `shared/world-games/numeria.ts`, `numeriaHints.ts`, `common.ts`; `meet-ten-thousand` has its own `index.ts`.

| Agent | Grade | Games |
|---|---|---|
| 1 | K a (16) | count-the-teens, preschool-count-to-thirty, preschool-how-many-all-together, preschool-how-many-last-tag, preschool-one-to-one, dot-pattern-snap, preschool-flash-dots, ten-frame-flash, preschool-still-the-same, preschool-which-row-has-more, same-in-a-circle, preschool-empty-basket, preschool-is-zero-a-number, preschool-which-has-more, preschool-same-or-not, preschool-compare-groups |
| 2 | K b (16) | grab-a-handful, preschool-give-n, preschool-take-n, preschool-numeral-twins, preschool-show-the-number, preschool-number-hunt, pop-up-one-more, preschool-neighbour-houses, preschool-one-more-less, preschool-count-backward, preschool-count-on-from, preschool-hidden-bag, rocket-countdown, line-up-the-cards, missing-card-hard, preschool-number-track |
| 3 | K c (14) | number-showdown, preschool-bigger-number, preschool-bigger-smaller-same, decompose-to-ten, preschool-another-way, preschool-two-hands, preschool-colour-the-nth, preschool-ordinal-or-count, preschool-who-is-nth, preschool-pick-the-right-way, trace-the-numeral, trace-the-teens, skip-count-hops, tens-staircase |
| 4 | G1 a (11) | count-on-hop-chart, missing-number-chart-patch, backwards-stairs, count-back-rocket, skip-count-frog-hops, ten-jump-hundred-square, five-hand-count, three-step-tracks, numeral-match-dash, syllabus-g1-reads-writes-to-100, syllabus-g1-number-words-to-20 |
| 5 | G1 b (11) | word-number-snap, count-and-ordinal-race, ordinal-queue-puzzle, syllabus-g1-one-more-less-ten-more-less, ten-more-chart-slide, crocodile-mouth-compare, syllabus-g1-compares-two-digit-numbers, number-line-lander, syllabus-g1-orders-numbers-to-100, guess-jar-check, syllabus-g1-estimates-up-to-50 |
| 6 | G2 a (12) | syllabus-g2-counts-reads-writes-to-1000, hundreds-odometer-count, count-back-bridge-the-hundred, syllabus-g2-counts-in-steps-of-2-3-5-10, skip-count-rhythm-track, skip-count-stepping-stones, double-the-double-count, four-and-eight-train, fifty-coin-count, hundred-hop-rocket, number-dictation-cheque, number-name-match |
| 7 | G2 b (12) | syllabus-g2-reads-writes-numbers-digits-words-expanded, digit-card-biggest-number, syllabus-g2-orders-numbers-to-1000, last-digit-odd-even-sort, odd-even-pairing-party, mystery-point-on-line, number-line-darts, syllabus-g2-places-numbers-on-number-line-0-1000, big-number-slide-reader, meet-ten-thousand, roman-clock-faces, roman-numeral-builder |
| 8 | G3 (16) | number-word-builder, syllabus-g3-reads-writes-orders-to-10000, biggest-number-cards, thousands-sorting-race, syllabus-g3-places-numbers-on-number-line-to-10000, midpoint-finder, zoom-line-lander, skip-count-frog, syllabus-g3-counts-in-multiples, quarter-coin-count, thousand-steps, syllabus-g3-reads-roman-numerals-to-100, colder-or-warmer-cards, thermometer-hop, below-zero-lift, zero-crossing-count |
| 9 | G4 (14) | number-word-match, syllabus-g4-reads-writes-orders-to-million, bigger-number-duel, population-lineup, group-by-three-reader, how-big-is-a-billion, big-number-zoom-line, halfway-hunt, roman-clock-tower, syllabus-g4-reads-roman-numerals-to-1000, comma-style-compare, lakh-crore-reader, temperature-swing-cards, thermometer-walk |
| 10 | G5 (17) | place-value-billion-reader, syllabus-g5-reads-orders-numbers-to-ten-million, billion-scale-explorer, how-long-is-a-billion-seconds, big-number-duel, population-ranking-board, about-how-many-sign, round-the-headline, distance-from-zero-walk, syllabus-g5-orders-negatives-intervals-across-zero, temperature-ladder-order, hop-the-line-integers, integer-lift-game, temperature-gap-across-zero, one-line-zoom, which-number-is-hiding, number-line-sort-race |
| 11 | G6 (16) | sign-rules-tug-of-war, sign-pattern-detective, divide-and-check-machine, sign-slip-hunt, sign-sprint, sign-chain-relay, rational-line-lander, order-the-rationals, rational-arithmetic-relay, rational-jump-walk, number-family-sort, which-family-wall, between-any-two, midpoint-hunt, distance-across-zero, elevator-gap |
| 12 | Unlisted, only if the owner says (10) | baseline-counting-quantities, number-sense-counting-range, number-sense-negative-numbers, number-sense-odd-even, number-sense-ordinals, number-sense-roman-numerals, number-sense-skip-counting, preschool-count-in-order-10, preschool-count-in-order-5, preschool-trace-the-numeral |

Variant = the grade (k, g1..g6); unlisted use `meadow`. The reference game is in the K lists (already done).
Add to each brief: "Use F.num / F.words / F.ord for every number on screen; French strings use the decimal comma and
French spoken number words. Delete bank.json where present. Keep the grade field of activity.json as it is (the
unlisted ones have none)."

## 5. Versions
Next major of each activity's current version:

| Now | Becomes | Activities |
|---|---|---|
| 1.0.0 | 2.0.0 | 26 |
| 2.0.0 | 3.0.0 | 91 |
| 2.1.0 | 3.0.0 | 1 |
| 2.2.0 | 3.0.0 | 1 |
| 2.3.0 | 3.0.0 | 1 |
| 3.0.0 | 4.0.0 | 45 |

## 6. Integrate and check (skill step 4)
- No catalogue additions are required.
- `tests/resolve.test.ts` uses `preschool-flash-dots`, `sign-rules-tug-of-war` and `baseline-counting-quantities` as
  examples of question activities. Once they are games, point those assertions at question activities of another
  island (the third only if the unlisted ones are built).
- `app/apps/web` tests and strings name `preschool-count-in-order-5` and `baseline-counting-quantities`: check them
  before building the unlisted group.
- Screenshots: `shoot.mjs <maths dir> number-sense <outDir>` (look at them in batches); once in French; check the K games
  ignoring all text.
- `node engine/play/serve.mjs 3100` for the owner.
- Loses its last user: `shared/world-games/numeria.ts`, `numeriaHints.ts`, their tests, the creek families and their
  `shared/scenes/world` components, `strings-ns.ts` (grep first for users outside this island). Leave them and note it
  in spec.md (same as 102).
- Before any push: `node --experimental-strip-types scripts/testDeploy.ts <last deployed sha>`.
