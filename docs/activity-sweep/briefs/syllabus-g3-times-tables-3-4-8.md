# Brief: syllabus-g3-times-tables-3-4-8

Decision: REDESIGN (text numeric-answer quiz -> array/skip-count manipulation scene, then recall)
Competency: math.multiplication.times-tables-3-4-8 (frameworkSkillId mathematics.G3.10), refs G3.MD.1 (+ G3.MM.3, G3.NUM.2 support).

## Current state
- Built by createNumericAnswerPlugin (template-numeric-answer); typed number, exact match, presentation kind "equation".
- Bank has exactly 2 hard-coded items: "3 x 7 = ?" (21) and "8 x 6 = ?" (48). Bank grades are 1 and 2 (competency
  gradeCount 2), so a given seed returns the same item per grade: no variety, ladder, distractors, feedback or visual.
- Covers 2 of 30 multiplication facts; no 4 table at all; division facts (stated in G3.MD.1) uncovered.
- Siblings: times-tables-6-7-9 (G3.MD.2), divides-by-thinking-multiplication (G3.MD.8) cover other rows; none recall 3/4/8 or division.

## Objective
Child recalls x3, x4, x8 facts to x10 and the matching division facts, building from arrays/doubling (4 = 2x2, 8 = 2x4).

## Target experience
- Reuse existing scenes: CountersScene (build rows of N counters), NumberLineScene/CountPathScene (hops in 3s/4s/8s).
  Prefer a seeded item generator over a bank (table in {3,4,8}, factor 1..10).
- Ladder: L1 build array / hop and count, product lands on number line; L2 array shown then hidden, answer product;
  L3 pure recall, 3-4 choice buttons >=44px or number pad; L4 division "24 / 8" and missing factor "4 x ? = 32".
  Order tables 4 -> 3 -> 8, then mixed; 8 taught as double the 4 table (doubling strategy shown in hint).
- Variety: >=30 distinct multiplication + 30 division facts, no repeats in a 10-item session; deterministic per seed.
- Prompt read aloud en/fr; skip count spoken during hops.

## Misconception feedback
- Added instead of multiplied (3x7=10): replay equal groups, show 7+7+7.
- Off-by-one skip (8x6=40 or 56): highlight the missed/extra hop on the line.
- Neighbouring-table confusion (8x6=42 from 7x6, 4x7=21): show doubling 4x6=24, 24+24=48.
- Division inverse (24/8 answered 192): regroup array into rows of 8.
- Distractors: product +/- table, sum of factors, neighbouring-table product, doubled/halved product.

## en + fr string keys
activity.times348.prompt.mul, prompt.mulSym ({a} x {b} = ?), prompt.div ({n} / {b} = ?), prompt.missing ({a} x ? = {n}),
hint.hops, hint.repeatedAdd, hint.doubleFour, hint.neighbourTable, hint.missedHop, hint.inverse,
feedback.correct, feedback.tryAgain, aria.array ({rows} rows of {cols}), aria.hop, aria.answerInput,
competency.math.multiplication.times-tables-3-4-8.name/description. French ~30% longer: allow wrapping, no baked text.

## Reduced motion / a11y
- Counters and hops appear instantly under prefers-reduced-motion; step highlight by outline, not bounce.
- Every scene object aria-labelled; array announced "4 rows of 8"; keyboard-operable hops; targets >=44px.

## Acceptance
- Generator covers x3/x4/x8 facts 1..10 and division facts; grade range follows gradeCount 2 (g1 = 4 and 3 with arrays, g2 = 8 and mixed + division).
- Misconception-specific feedback on wrong answers; en/fr parity test passes; no new scene unless needed.
- Unit tests for generator, distractors, ladder; validate.ps1 ALL PASS.

## Repos touched
subjects/mathematics (syllabus-content-g3, template-numeric-answer or new item generator, locales), app (scene wiring only), specs.
