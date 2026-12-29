# syllabus-g1-doubles-and-near-doubles (G1, refs G1.MM.2)

Decision: REDESIGN (text equation typing -> two-ten-frame "same on both sides" scene, then near-double step)

## Current state
- `createNumericAnswerPlugin` bank, `syllabus-content-g1/src/content.ts:2435`. 14 hand-written items:
  G1 = only 3+3 .. 7+7 (5 items); G2 = 8+8, 9+9, 10+10 and the near doubles 6+7, 7+8, 8+9.
- Reference G1.MM.2 asks doubles to 10+10 AND near doubles (6+7) at G1. At G1 the bank has no doubles
  past 7+7 and NO near doubles (they are filed under grade 2). Coverage: PARTIAL.
- toPresentation is `{kind:"equation"}` text; child types a number. No scene, no feedback, no
  distractors, no strategy shown ("double + 1"). EN and FR prompts are identical bare equations.
- Siblings: doubles-and-halves (G1.MD.3) covers doubling as multiplication, not the near-double strategy.

## Objective
Child recalls doubles to 10+10 and uses a double to solve a near double (6+7 = 6+6+1).

## Target experience
- Reuse `TenFrameScene` (two frames, `filled` + `emoji`) or `CountersScene` (two equal rows).
  Seeded generator replaces the static bank (a in 1..10; near double a + (a+1)).
- Interaction: child builds the double by tapping counters into the second row until it mirrors the
  first, then picks the total from a big number-button row (>=48px). Near-double rungs: one extra
  counter pops in a different colour; child answers "double + 1".
- Ladder: (1) doubles 1..5 with counters visible (2) doubles 6..10 visible (3) doubles hidden after a
  flash (4) near double with the double highlighted (5) bare near doubles a+(a+1), a in 5..9.
  Move the near doubles into grade 1 and drop the grade split; G2 keeps doubles-and-halves to 50.
- 10 seeded items cover >=8 distinct (a, rung) pairs; deterministic per seed.
- Distractors (choice): 2a-1 and 2a+1 (off by one), a+1 (added only once), a+(a+1) with the +1 missed
  (the double) on near-double items.

## Misconception feedback
- Answered a+1 or a: "Count both sides. There are two groups."
- Off by one on near double: extra counter pulses: "It is the double, plus one more."
- Correct: both rows join, equation shows `a + a = 2a` or `a + b = 2a + 1`.

## String keys (en + fr, no baked text)
activity.doubles.prompt.build ("Make the same on both sides" / "Fais pareil des deux côtés"),
prompt.total, prompt.nearDouble ("Double, plus one"), prompt.equation, feedback.correct ({a} + {b} = {t}),
feedback.bothSides, feedback.plusOne, feedback.offByOne, a11y.scene ("{a} and {b} counters" / fr),
a11y.answerButton, a11y.counter

## Reduced motion / a11y
- No flash or pop animation under reduced motion: counters stay visible, extra counter shown by colour
  and outline. Scene aria-label states both row counts; buttons labelled with numerals.
- Text <=8 words en; French fits ~30% longer.

## Acceptance
- G1 reaches doubles 1..10 and near doubles 5/6..9/10; en+fr keys complete; targets >=44px;
  determinism, ladder, distractor tests; mastery signals still emit for
  math.mental-mathematics.doubles-and-near-doubles; remove grade-2 items from this bank.

## Repos touched
subjects/mathematics (syllabus-content-g1 generator, tests, i18n); app only if a mirror-row interaction
needs a new prop on CountersScene or TenFrameScene.
