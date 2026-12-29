# Brief: syllabus-g2-checks-answers-with-inverse-and-estimating

Decision: REDESIGN (no NEW rows)
Grade: G2. Refs: G2.PSR.4 (primary), G2.AS.6, G2.MM.5 (estimate check, partial).
Source: subjects/mathematics/packages/syllabus-content-g2/src/content.ts:3382 (createMultipleChoicePlugin).

## Current state
- Static bank of 7 hand-written text MCQ items, 3 options each. 4 are G1 (+/- within 20), 2 G2 inverse (5x4, 63-28), 1 estimate (39+41).
- Not seeded or generated: a child sees the same 7 prompts. Correct index is rarely random (mostly 0/1).
- Child reads a sentence and picks an equation. No visual, no teaching feedback.
- Coverage: inverse with + and - good, x/÷ only one item; estimation only one item and options are not rounding-based. No "check my friend's answer" action.

## Objective
Child checks a worked answer: (a) with the inverse operation, (b) by rounding to nearest 10 and judging if the answer is sensible, to 100 (add/sub) and x/÷ tables 2,5,10.

## Target experience
- Reuse an existing engine scene (see app/apps/web/src/activity-engine/scenes/): a number-line / bar-model scene for "undo" and a drag-to-slot equation builder.
- Mode A (inverse): a character shows "47 + 25 = 72". Child drags the three numbers into a fact-family triangle/bar and builds the undo equation (72 - 25 = 47), then a green tick or a red mismatch ("Not equal 47: the answer was wrong").
- Mode B (estimate): numbers 39 + 41 snap to 40 + 40 on a number line; child slides a marker to the estimate, then taps "sensible" or "too far" on a proposed answer.
- Seeded generator, not static bank: a, b in 10..99 (G2 mostly 10..60 sums under 100), half the items show a wrong answer (off by 10, swapped operation, forgot to regroup) so the child must decide. Include x/÷ items (2,5,10 tables).
- Ladder: L1 within 20 inverse; L2 within 100 no regroup; L3 regroup + x/÷; L4 estimate-and-judge with wrong answer.
- Distinct seeded items >= 30 per level.

## Misconception feedback
- Wrong-operation (17 + 5 for 12 + 5 = 17): show both sides as bars, "Undo means go back".
- Same-operation "check": replay the first equation, show it only repeats.
- Estimate off by 100 or digit slip: show rounded numbers on the number line, bar shows gap.
- Wrong answer accepted because both digits "look right": highlight tens column.

## String keys (en + fr, no baked text; fr ~30% longer)
checks.inverse.prompt.add, checks.inverse.prompt.sub, checks.inverse.prompt.mul, checks.inverse.prompt.div,
checks.estimate.prompt, checks.estimate.sensible, checks.estimate.tooFar, checks.judge.right, checks.judge.wrong,
checks.hint.undo, checks.hint.round, checks.feedback.correct, checks.feedback.wrongOp, checks.feedback.sameOp,
checks.feedback.estimateFar, checks.a11y.scene, checks.a11y.slot, checks.a11y.marker.

## Reduced motion / a11y
- Snap-to-round animation and marker slide replaced by instant jump; tick/cross shown by icon plus text, not color alone.
- All draggables and buttons >= 44px with tap-to-place alternative (tap number, tap slot). aria-labels per slot and equation; live-region reads the verdict.
- Short sentences (<= 8 words) for G2; numbers carry the meaning.

## Acceptance
- No static prompt text in bank; items generated from seed, en/fr parity test passes.
- Items stay in range, answers unique, distractors map to the misconceptions above.
- Covers inverse for + - x ÷ and estimate-judge; scene reuse, no new scene unless required.
- validate.ps1 -Repo mathematics and app pass.

## Repos touched
subjects/mathematics (syllabus-content-g2, banks/templates), app (activity-engine scene config, en/fr locale strings).
