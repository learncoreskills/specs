# Patternia: how to implement

Follow the `island-mini-games` skill from step 2. Step 1 (scenes) is done. Paths below are in `../subjects/mathematics`.

## 0. Before starting
- The maths tree must be clean. On 2026-12-31 it still held the uncommitted Chartlands games (spec 102): the owner
  must review and commit them first.
- No `scripts/finish` loop running.

## 1. World `worlds/patternia/`
`worlds/Patternia.md` (the plan) already exists; the folder does not.

`world.json`: `id` patternia, `name` Patternia / Patternia, `subjectArea` "algebra", `mascot` 🎵, `props` 🥁 🔔 📿 ⚖️ ⚙️,
voice "Trilli the songbird is making a tune or running a machine. Bright and playful. Celebrate trying.", rules as
in Chartlands plus "Repeating, balancing and setting a dial are the maths." and "Sound is never the only clue."

Variants (one per grade):

| Variant | Place | --bg-top | --bg-mid | --ground |
|---|---|---|---|---|
| k | Drumbeat Dell | #a9e2a0 | #e6f7df | #6fbf63 |
| g1 | Balance Bay | #9fd6e8 | #e0f4fa | #d9bf86 |
| g2 | Stepping Stone Stream | #b4e3d2 | #e6f6ef | #8dab9a |
| g3 | Cog Orchard | #ffd59a | #fff0d2 | #8fbf58 |
| g4 | Clockwork Terrace | #e9c2a0 | #f9e8d9 | #a98a6a |
| g5 | Letter Conservatory | #c6dcb0 | #eef6e2 | #7a9a6a |
| g6 | The Great Organ Hall | #c3b4ea | #ebe5fb | #8d80a8 |

`theme.css`: copy `worlds/chartlands/theme.css`, then change:
- `--ink:#17361f; --accent-ink:#17361f; --night:#1f5a2c; --soft:#dcf2d8; --veil:rgba(23,54,31,.88); --wood:#a9713d`
- replace `--barbu*` with `--trilli:#6cc96f; --trilli-dark:#2f8a45; --belly:#fff3b0; --beak:#f0a030; --foot:#e08a2a`
- `.counter` background: garden trellis, `repeating-linear-gradient` of `--soft` lines both ways on `--paper`
- `.friend.happy .baton` animation "beat" (swing, 3 times) instead of `.stamp`
- scene classes: `.note` (bob, already there), `.drum` (squash), `.cog` (turn), `.pipe` (grow), `.hop`
- token cards: `.token` (big square button with an icon over a short word), `.slot` (dashed), `.slot.miss` (ring)

## 2. Frame `worlds/patternia/shell.js`
Copy **`worlds/chartlands/shell.js`** (newer than Chancery: `ui_` keys, `chart`, `table`). Keep protocol, rounds,
helpers and `var Fair`. Drop `chart` / `tally` / `wheel` if no design needs them.

### Friend `trilli(pose)`
Same shapes as the app card (`app/apps/web/src/components/sea/drawings/friends.tsx`, `trilli`, middle shape; body
w 20, h 18, built by `build()`). `viewBox="0 0 120 110"`, class `friend <pose>`, everything in
`<g transform="translate(52 104) scale(1.75)">`, back to front:

1. tail leaves: `M16 -18q20 -6 22 -14q-12 0 -23 14Z` `--trilli-dark`; `M16 -18q20 -15 22 -23q-12 0 -23 14Z` `--blue`
2. head stem: `M0 -36q-7 -11 4 -16`, stroke `--trilli-dark` 5
3. feet: ellipses (-10,-3) and (10,-3) r(6,4) `--foot`
4. body: ellipse (0,-21) r(20,18) `--trilli`
5. belly: ellipse (0,-13.7) r(13.2,9.9) `--belly`
6. wings: `M-17 -20q6 4 2 12M17 -20q-6 4 -2 12`, stroke `--trilli-dark` 5
7. beak: `M-5 -19h10l-5 7Z` `--beak`
8. eyes: (±6.8,-27) r(4.5,5.2) `--ink`, each with a r1.6 `--paper` glint up-left
9. smile: `M-4 -18q4 4 8 0`, stroke `--ink` 2.4 (shrug: `M-4 -15q4 -4 8 0`, eyes 1.5 lower, stem drooping)

Added for the game (not on the card): a twig baton in `<g class="baton">` from the right wing, low when idle, raised
with two music notes when `happy`.

### Words (`COMMON`)

| Key | en | fr |
|---|---|---|
| done | The whole song! | Toute la chanson ! |
| yes | Yes! Trilli sings it. | Oui ! Trilli le chante. |

All other keys as in Chartlands.

### Progress
Ten `♪` marks, styled like Chartlands `.lights`.

### `fairScene` (opening and closing)
Viewbox 400×300: morning sky and sun; a garden fence of organ pipes (`.pipe`) behind; a big drum (`.drum`) left; a
balance scale with a fruit on one pan (right); two turning cogs; a bead string hanging across the top; drifting music
notes; ground with flowers; Trilli (pose `happy`) hopping in the middle at x115 y108, 170×156. Animate only under
`body:not(.rm)`.

### New helpers (build once here, so games do not copy them)

| Helper | Does |
|---|---|
| `F.icon(key)` | SVG for drum, bell, horn, keys, guitar, violin, clap, stomp, wave, jump, and small animals (frog, cat, bear, rabbit, panda, fox, duck, pig, cow, monkey, lion, tiger) |
| `F.token(key, onclick)` | a `.token` button with icon, word and `aria-label`; plays the key's tone when sound is on |
| `F.play(keys, o)` | plays a row one beat at a time (highlight, tone), stops at `o.stopAt`; instant under `rm` |
| `F.slots(o)` | a row of fillable `.slot` buttons with a pad of tokens: place, take back, `value()` null until full |
| `F.pad(onChange, o)` | digits and erase (minus when `o.neg`); **copy from the proportia frame if it exists by then**, same name |
| `F.money(v)` | en `$3`, fr `3 $`; **copy from the proportia frame if it exists by then**, same name |
| `F.scale(left, right)` | a propped balance scale or seesaw; `.release()` tips it by the values |
| `F.tiles(list)` | expression builder from token buttons (numbers, `n`, `+ − × ÷`, brackets); `value()` is the token string |
| `F.evalExpr(tokens, vars)` | evaluates a token string, for judging by value (no `eval`) |

Read the "Shared by all games" and "Build conventions" sections of the scene doc, and scan its Build notes for further
shared needs before writing the reference game: builders may not edit the frame. 103 games share this frame, so give
it a wider pass than usual before handing out.

## 3. Reference game
`pattern-train` (K, variant k): uses icons, slots and play. Pass assemble, validate and `test:game` before handing out
the rest.

## 4. Builders (one sonnet agent each, `builder-brief.md`)
Island `patterns-algebra`, world `patternia`. Maths ranges: the game's Build note in the scene doc, then
`shared/world-games/patternia.ts` and `common.ts`; for a "port" game also `shared/world-games/<file>.ts` and its
component under `shared/scenes/world/`. These are read only: builders never edit or delete them. `index.ts` (deleted
by the builder) names the family.

Versions are the next major: activities at 3.0.0 become **4.0.0** (all K, most G1,
`syllabus-g2-finds-missing-number-in-equation`); activities at 2.0.0 become **3.0.0** (`mystery-box-sums` and all other
G2 to G6). Check each `activity.json`.

| Agent | Grade | Games |
|---|---|---|
| 1 | K (12) | preschool-what-comes-next, ab-bead-string, clap-stomp-copy, pattern-train (reference), preschool-fill-the-gap, fix-the-pattern, abb-clap-stomp, abc-parade, pattern-maker, pattern-gallery, preschool-pattern-translate, sound-to-colour |
| 2 | G1 (13) | syllabus-g1-equals-means-the-same-as, balance-the-scale, equation-sorter, true-or-false-sentences, syllabus-g1-finds-missing-number, mystery-box-sums, hidden-start-puzzles, syllabus-g1-continues-repeating-pattern, pattern-train-builder, pattern-detective, rule-machine-peek, growing-tile-staircase, next-shape-builder |
| 3 | G2 (17) | syllabus-g2-finds-missing-number-in-equation, hidden-weight-scale, missing-number-fix-it, hidden-array-rows, times-mystery-box, syllabus-g2-continues-sequences-and-states-rule, sequence-train, step-rule-match, hundred-stairs-sequence, count-down-code, sequence-rule-detective, fill-the-gap-sequence, balance-scale-reasoning, greater-lesser-equal-flip, syllabus-g2-compares-expressions-by-reasoning, equal-sides-scale, make-it-balance-cards |
| 4 | G3 (10) | mystery-box-multiply, syllabus-g3-solves-missing-number-equations, division-detective, syllabus-g3-explains-patterns-in-tables, table-pattern-spotter, syllabus-g3-completes-function-machine-tables, g3-finds-machine-rule, syllabus-g3-continues-number-sequence-states-rule, sequence-detective, rule-in-a-sentence |
| 5 | G4 (13) | syllabus-g4-generates-pattern-from-rule, pattern-machine-builder, pattern-feature-hunt, rule-or-not-sort, growing-matchstick-patterns, shape-pattern-predictor, syllabus-g4-uses-symbol-box-for-unknown, balance-the-mystery-box, undo-the-steps-solver, syllabus-g4-describes-relationship-between-columns, function-machine-tables, two-step-machine, guess-my-rule-table |
| 6 | G5 (18) | expression-story-match, syllabus-g5-writes-expressions-with-a-letter, formula-machine, syllabus-g5-uses-letter-for-unknown-substitutes, balance-scale-equation-puzzle, syllabus-g5-solves-one-step-equation-checks, two-step-mystery-number, undo-the-steps-machine, syllabus-g5-finds-pairs-two-unknowns, sum-ten-pairs-grid, matchstick-pattern-rule, syllabus-g5-expresses-general-rule-for-sequence, rule-to-term-machine, term-fifty-predictor, syllabus-g5-generates-two-patterns-pairs-terms, twin-pattern-table, pair-relationship-spotter, plot-the-twin-patterns |
| 7 | G6 a (10) | function-machine-build, word-to-expression-match, algebra-tiles-lab, like-terms-sorter, simplify-slip-hunt, tile-collector, substitution-scavenger, value-or-not, bracket-your-negative, negative-sub-sprint |
| 8 | G6 b (10) | bracket-boxes, expand-slip-hunt, function-machine-reverse, mystery-machine-guess, balance-scales-two-step, check-your-x, equation-from-story, think-of-a-number, difference-detective, nth-term-matchsticks |

Ids with `g2` / `g4` in the name can belong to another grade in the catalogue; the grade in `activity.json` is the one
that counts.

Add to each brief: "Never show a result (tilt, total, count, match glow) before Check. Every sound has a picture. K
games must work without reading. Letters in italics; money through F.money."

## 5. Integrate and check (skill step 4)
- No catalogue additions expected (103 of 103 catalogued).
- Screenshots: `shoot.mjs <maths dir> patterns-algebra <outDir>`; look once in French as well, and once with reduced
  motion.
- 10 different questions: check every K and G1 game over many seeds and tiers (narrow sources).
- These lose their last user: `shared/world-games/patternia.ts`, its family generators (`beads`, `echo`, `lights`, ...),
  `strings-al.ts`, `algHints.ts`, their scene components in `shared/scenes/world/`, and the tests
  `patternia.test.ts`, `algG1Pairs.test.ts`, `algEqual*`, `algEquationReadability.test.ts`. Leave them, note it in
  spec.md (same as 102). `tests/nxIslands.test.ts` and `shared/world-games/feedback*`, `slip*` tests read activities or
  their baselines: run them and, if they fail because an `index.ts` is gone, report it rather than editing engine code.
- Before any push: `node --experimental-strip-types scripts/testDeploy.ts <last deployed sha>`.
