# Puzzleton: how to implement

Follow the `island-mini-games` skill from step 2. Step 1 (scenes) is done. Paths below are in `../subjects/mathematics`.

## 0. Before starting
- The maths tree must be clean. On 2026-12-31 it still held the uncommitted Chartlands games (spec 102): the owner
  must review and commit them first.
- No `scripts/finish` loop running.

## 1. World `worlds/puzzleton/`
`worlds/Puzzleton.md` (the plan) already exists; the folder does not.

`world.json`: `id` puzzleton, `name` Puzzleton / Puzzleton, `subjectArea` "problem-solving" (check against the world
schema), `mascot` 🐱, `props` 🧩 🔍 🗂️ 🎭 ⚙️, voice "Nouk has a case to solve and needs a partner. Curious and
patient. Celebrate trying.", rules as in Chartlands plus "Acting, building, testing and proving are the maths."

Variants (one per grade):

| Variant | Place | --bg-top | --bg-mid | --ground |
|---|---|---|---|---|
| k | Clue Corner | #b9d3ee | #eaf3fc | #c9b48a |
| g1 | Story Street | #f2c6a0 | #fbe8d8 | #a9907a |
| g2 | Bar Model Boulevard | #a9d8c4 | #e1f4ec | #9aa488 |
| g3 | Evidence Avenue | #c9c0e8 | #ece8f8 | #968a7c |
| g4 | Counterexample Court | #e8c98a | #f8ecd2 | #8f7458 |
| g5 | Mistake Mews | #9fc4d6 | #dcedf4 | #7f8a93 |
| g6 | Proof Plaza | #8fa0c8 | #d5ddef | #7a7f94 |

`theme.css`: copy `worlds/chartlands/theme.css`, then change:
- `--ink:#12243a; --accent-ink:#12243a; --night:#34465c; --soft:#dfe6ef; --veil:rgba(52,70,92,.88)`
- replace `--barbu*` with `--nouk:#f29ac0; --nouk-dark:#b0487a; --nouk-ear:#d9679a; --belly:#fff0f6; --town:#6f8296`
- `.counter` background: cork evidence board (`--soft` dots on `--paper`), wood border as is
- `.friend.happy` animation "pounce" (two small hops) instead of `.stamp`
- scene classes: `.piece` (puzzle piece drops and clicks), `.lens` (sweeps), `.lamp`, `.hop`

## 2. Frame `worlds/puzzleton/shell.js`
Copy **`worlds/chartlands/shell.js`** (newer than Chancery: `ui_` keys, `table`). Keep protocol, rounds, helpers and
`var Fair`. Drop `chart` and `tally` unless a game needs them.

### Friend `nouk(pose)`
Same shapes as the app card (`app/apps/web/src/components/sea/drawings/friends.tsx`, `nouk`, middle size).
`viewBox="0 0 120 110"`, class `friend <pose>`, everything in `<g transform="translate(50 102) scale(1.8)">`, back to
front:

1. ears: `M-4 -36l-13 -13l-2.4 18Z` and `M4 -36l13 -13l2.4 18Z`, `--nouk-ear`
2. tail: `M16 -8q22 0 16 -27`, stroke `--nouk-ear` 6, round caps; ball circle (33,-38) r5 `--blue`
3. feet: ellipses (-10,-3) and (10,-3) r(6,4) `--nouk-dark`
4. body: ellipse (0,-21) r(20,18) `--nouk`
5. belly: ellipse (0,-13.7) r(13.2,9.9) `--belly`
6. two puzzle pieces: `M-12 -12h4a3 3 0 1 1 5 0h4v8h-13Z` `--blue`, and the same starting at x -2 `--yellow`
7. eyes: (±6.8,-27) r(4.5,5.2) `--ink`, each with a r1.6 `--paper` glint up-left
8. smile: `M-4 -18q4 4 8 0`, stroke `--ink` 2.4 (shrug: `M-4 -15q4 -4 8 0`, eyes 1.5 lower)
9. whiskers: `M-6 -19l-12 -1M-6 -15l-11 3M6 -19l12 -1M6 -15l11 3`, stroke `--ink` 1.5

`happy` also raises a magnifying glass on the left (added for the game, not on the card).

### Words (`COMMON`)

| Key | en | fr |
|---|---|---|
| done | Case closed! | Affaire résolue ! |
| yes | Yes! Click, the pieces fit. | Oui ! Clic, les pièces s'emboîtent. |
| again | Not yet. One piece is loose. Try again. | Pas encore. Une pièce bouge. Réessaie. |

All other keys as in Chartlands.

### Progress
Ten `🧩`-shaped marks (inline SVG puzzle piece; filled when done, outline when not), placed like Chartlands `.lights`.

### `fairScene` (opening and closing)
Viewbox 400×300: dusk sky; a row of town houses with lit windows (`.lamp`); a clock tower; an evidence board on the
left with pinned cards and string; a magnifying glass sweeping on the right; puzzle pieces dropping into place
(`.piece`); cobbled ground; Nouk (pose `happy`) hopping in the middle at x115 y108, 170×156. Animate only under
`body:not(.rm)`.

### New helpers (build once here, so games do not copy them)

| Helper | Does |
|---|---|
| `F.num(v, places)`, `F.money(v)`, `F.pct(v)`, `F.pad(onChange)` | **copy from the proportia frame if it exists by then**, same names and behaviour (French decimal comma, `3,45 $`, `25 %`; pad `value()` is a point-decimal string or null) |
| `F.say(text)` | speaks a line (wraps the frame's `speak`); in variants k and g1 the goal is also spoken at the start of each round when sound is on |
| `F.story(lines)` | story card: short lines, each with a speaker button |
| `F.stage(o)` | a scene where tokens are tapped on and off (`add(kind)`, `remove(i)`, `count(kind)`), real buttons |
| `F.bars(o)` | labelled bars with − / + ends, optional parts, shading and bracket; no numbers on moving ends |
| `F.slots(slots, tiles)` | tap a tile then a slot (number sentences, plans, flowcharts, hints); `value()` null until something is placed |
| `F.icon(name)` | SVG icons for the story things (apple, marble, sticker, coin, cookie, balloon, shell, card, pencil, stamp) |

`F.sorter` and `F.table` already exist. Read the "Shared by all games" and "Build conventions" sections of the scene
doc and scan its Build notes before writing the reference game: builders may not edit the frame.

## 3. Reference game
`act-it-out-stories` (G1, variant g1): it exercises `F.story`, `F.stage`, `F.icon` and speech. Pass assemble, validate
and `test:game` before handing out the rest.

## 4. Builders (one sonnet agent each, `builder-brief.md`)
Island `problem-solving`, world `puzzleton`. Ranges: the game's Build note in the scene doc, then
`shared/world-games/puzzleton.ts` (K: the family files beside it and `shared/scenes/world/*Game.tsx` for the mechanic
to reproduce) and `strings-ps.ts` for en/fr wording. `index.ts` (deleted by the builder) only names `family` / `kind`.

| Agent | Grade | Games |
|---|---|---|
| 1 | K (10) | bigger-smaller-basket, make-it-fair, preschool-quantity-words, preschool-explain-answer, show-me-how, preschool-enough-for-all, party-table, bridge-builder, build-it-again, puzzle-try-again |
| 2 | G1 (13) | act-it-out-stories (reference, done), plus-or-minus-story-sort, syllabus-g1-choose-addition-or-subtraction, story-type-detective, hidden-number-stories, syllabus-g1-unknown-start-change-or-result, cube-bar-story, story-to-sentence-match, syllabus-g1-represents-problem-as-number-sentence, explain-it-to-the-puppet, tell-how-you-know, spot-the-wrong-answer, syllabus-g1-checks-an-answer-another-way |
| 3 | G2 a (11) | choose-the-operation, story-to-number-sentence, syllabus-g2-solves-one-step-word-problem, equal-groups-stories, times-or-divide-pick, step-by-step-split, syllabus-g2-solves-two-step-addition-subtraction-problems, two-step-shop-story, always-sometimes-never-sort, find-a-counter-example, syllabus-g2-notices-and-tests-general-statements |
| 4 | G2 b (11) | bar-model-builder, syllabus-g2-uses-part-whole-and-comparison-bar-models, which-bar-fits, compare-bars-story, difference-bracket, ice-cream-scoop-combos, outfit-maker, syllabus-g2-finds-all-combinations-in-small-problems, list-it-in-order, missing-combo-finder, answer-checker-two-ways |
| 5 | G3 (15) | syllabus-g3-solves-two-step-word-problem, two-step-story-equation, which-operation-sorter, bar-model-match, syllabus-g3-draws-bar-model-to-represent-problem, g3-bar-model-comparison-times-as-many, sensible-or-silly, syllabus-g3-judges-whether-an-answer-makes-sense, missing-piece-problems, syllabus-g3-spots-missing-or-unneeded-information, extra-facts-eraser, syllabus-g3-explains-a-method-and-compares-methods, two-ways-compare, syllabus-g3-uses-organised-lists-to-find-all-solutions, all-the-outfits-table |
| 6 | G4 (14) | convert-then-solve, two-step-story-chain, syllabus-g4-solves-multi-step-mixed-operations-units, syllabus-g4-uses-bar-models-for-multiplicative-comparison-and-fractions, fraction-bar-story, all-the-outfits-lister, missing-solution-hunt, syllabus-g4-works-systematically-all-solutions, explain-it-to-a-friend, syllabus-g4-explains-method-aloud, spot-the-flawed-method, always-sometimes-never-cards, counterexample-challenge, syllabus-g4-makes-conjectures-and-finds-counterexamples |
| 7 | G5 (18) | syllabus-g5-tackles-unfamiliar-problem, work-backwards-puzzles, look-for-a-pattern-puzzles, try-a-simpler-case, syllabus-g5-solves-problem-missing-surplus-info, what-do-we-need-to-know, spot-the-slip-worked-solution, syllabus-g5-finds-own-mistake-in-wrong-answer, syllabus-g5-refutes-statements-with-counterexamples, shop-trip-puzzles, syllabus-g5-solves-multi-step-fraction-decimal-percent-problems, draw-the-bar-first, syllabus-g5-uses-bar-models-for-fractions-ratios-percentages, sense-check-stamp, syllabus-g5-judges-whether-answer-reasonable, calculator-keystroke-detective, syllabus-g5-uses-calculator-correctly-checks-estimate, when-not-to-use-calculator |
| 8 | G6 (12) | picture-proof-match, prove-it-with-dots, consecutive-sum-lab, letters-prove-it, counterexample-court, true-or-find-a-counter, enough-evidence-sort, pattern-claim-lab, error-type-sort, mistake-museum, fix-the-student, teach-it-back |

The grade in `activity.json` is the one that counts (some ids say another grade).

Versions, next major of each: `bigger-smaller-basket`, `bridge-builder`, `make-it-fair`, `party-table`,
`preschool-enough-for-all`, `preschool-quantity-words`, `puzzle-try-again`, `show-me-how` are 3.0.0 and become
**4.0.0**; the other 96 are 2.0.0 and become **3.0.0**.

Add to each brief: "Use F.num / F.money / F.pct for every number on screen; French strings use the decimal comma and
agree in gender with the story's name. K and G1 must work without reading."

## 5. Integrate and check (skill step 4)
- No catalogue additions expected (104 of 104 catalogued).
- Screenshots: `shoot.mjs <maths dir> problem-solving <outDir>`; look once in French, and play K with sound.
- Variety: check 10 different rounds over many seeds, especially the bank games (43, 54-56, 79, 80, 82, 92-94, 98-100,
  104) and the small K cases (bridge).
- What loses its last user: **not** `shared/world-games/puzzleton.ts` or `wordbaskets.ts`, because
  `position-movement/activities/teddy-room-tidy` still imports them. The K scenes in `shared/scenes/world/`
  (Bridge, EvenUp, KitCheck, PartyCups, SayTray, ShowHow, TagBaskets, WontFit) lose their games; they are still wired
  into `WorldGameScene`, so leave everything and note it in spec.md (same as 102).
- `tests/resolve.test.ts` counts descriptions: every strings file needs `description`.
- Before any push: `node --experimental-strip-types scripts/testDeploy.ts <last deployed sha>`.
