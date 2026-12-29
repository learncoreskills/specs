# Brief: syllabus-g2-times-tables-2-5-10

Decision: REDESIGN (text numeric-answer quiz -> array/skip-count manipulation scene)
Competency: math.multiplication.times-tables-2-5-10 (frameworkSkillId mathematics.G2.17), refs G2.MD.2 (+ G2.NUM.2 support).

## Current state
- Plugin built by createNumericAnswerPlugin (template-numeric-answer); typed number, exact match.
- Bank has exactly 2 hard-coded items: g1 "5 x 4 = ?" (20) and g2 "18 ÷ 2 = ?" (9). Every seed returns the same
  item per grade: no variety, no range, no ladder, no distractors, no feedback, no visual.
- Only the 2 table facts out of 30+ possible; 5 and 10 never appear at g2; division facts barely.
- Siblings cover G2.MD.1 (equal groups/arrays) and G2.MD.4 (commutative) but not recall of 2/5/10 tables.

## Objective
Child fluently recalls x2, x5, x10 (facts to x10) and the matching division facts, building from arrays/skip counting.

## Target experience
- Reuse existing scenes: CountPathScene / NumberLineScene (hop in 2s/5s/10s, tap landing spots) and CountersScene
  (build rows of N counters). Prefer a new item generator over a bank (seeded: table in {2,5,10}, factor 1..10).
- Ladder: L1 build the array/hops (groups of 5, tap each hop, count lands on product); L2 product with
  the array shown then hidden; L3 recall product with no scene (number pad / 3-4 choice buttons >=44px);
  L4 division fact "? x 5 = 30" / "30 / 5". Mix tables only once each is mastered (2 -> 10 -> 5 -> mixed).
- Variety: >=30 distinct seeded multiplication facts + 30 division facts, no repeats within a session of 10.
- Speech/hearing: prompt read aloud in en/fr; spoken skip count while hopping.

## Misconception feedback (teach, not just "wrong")
- Added instead of multiplied (5x4=9): replay hops, show 5+5+5+5.
- Off-by-one skip (5x4=25 or 15): highlight the missed/extra hop on the line.
- Confused 5 and 10 table (5x6=60): show ten-frame style half row; "5 is half of 10".
- x10 as "add a zero" wrongly; division inverse (30/5 answered 150): show array regroup.
- Distractors: product +/- table, sum of factors, neighbouring-table product.

## en + fr string keys
activity.times.prompt.mul ({a} groups of {b}), prompt.mulSym ({a} x {b} = ?), prompt.div ({n} / {b} = ?),
prompt.missing ({a} x ? = {n}), hint.hops, hint.repeatedAdd, hint.halfOfTen, hint.missedHop, hint.inverse,
feedback.correct, feedback.tryAgain, aria.array ({rows} rows of {cols}), aria.hop, aria.answerInput,
label.competency name/description. French ~30% longer: allow wrapping, no baked text in scenes.

## Reduced motion / a11y
- Hops and counters appear instantly (no bounce) under prefers-reduced-motion; keep step highlighting via outline.
- Each scene object has an aria-label; array announced "4 rows of 5"; keyboard-operable hops; targets >=44px.

## Acceptance
- Seeded generator covers x2/x5/x10 facts 1..10 plus division facts; deterministic per seed; grades 1-2 ranges
  (g1 skip count to 20/50 with x2/x5/x10 small; g2 full).
- Wrong answers trigger misconception-specific feedback; en/fr parity test passes; scene reuse (no new scene unless needed).
- Unit tests for generator, distractors, ladder; validate.ps1 ALL PASS.

## Repos touched
subjects/mathematics (syllabus-content-g2, template-numeric-answer or new item generator, locales), app (scene wiring only), specs (spec update).
