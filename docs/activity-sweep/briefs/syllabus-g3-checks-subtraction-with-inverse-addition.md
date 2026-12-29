# Brief: syllabus-g3-checks-subtraction-with-inverse-addition (G3)

Decision: REDESIGN. Refs: G3.AS.2 (inverse half), G2.AS.6, G2.PSR.4, G1.AS.3. Coverage THIN.

## Current state
- createTrueFalsePlugin, bank of 2 hard-coded items (content.ts:122), both isTrue=true, grade 1/2 tiers only.
- Child reads a sentence ("To check that 82 - 35 = 47, you can add...") and taps True/False. No scene, no doing.
- Always-true answer means the child can guess "True" every time; no misconception is tested; no variety.
- Range: two-digit only; G3 expects up to 3-digit subtraction (see sibling three-digit columns).
- Estimate half of G3.AS.2 is covered by sibling syllabus-g3-estimates-by-rounding (partial); not NEW.

## Objective
Child checks a subtraction by building the inverse addition and judging whether the answer is right.

## Target experience
- Template/scene: reuse an existing engine scene (equation-builder / number-bond or part-whole bar; check app/apps/web/src/activity-engine/scenes/ for the closest). Part-whole bar: whole on top, two parts below.
- Interaction: shown "a - b = c" (seeded, possibly wrong). Child drags c and b into the addition slots "c + b = ?", sees the sum, then taps "Matches" / "Does not match, fix it". On wrong results the child taps the correct difference from 3 choices.
- Ladder: L1 two-digit no regroup, L2 two-digit regroup, L3 three-digit, L4 mix with 50% wrong claimed answers.
- Seeded generator: a in 20..999, b < a, claimed c = a-b or a plausible error; >=30 distinct items, balanced right/wrong.
- Distractors/errors: swapped subtrahend (b-a digitwise, e.g. 82-35=53), forgot-borrow (82-35=57), off by ten, added instead of subtracted.

## Misconception feedback (keys)
- Add-back sum does not equal whole: show bar with mismatch highlighted, "47 + 35 = 82. Same as the start? Yes!" style.
- Digit-swap error: show column with borrow ring highlighted.
- Child adds wrong pair (a + b): show bar, "Put the answer and the small part together".

## String keys (en + fr, no baked text; fr ~30% longer)
- math.g3.inverseCheck.prompt, .slot.answer, .slot.part, .result.sum, .btn.matches, .btn.notMatches
- .fix.prompt, .feedback.correct, .feedback.mismatch, .feedback.borrow, .feedback.addedWrong
- .aria.bar, .aria.slot, .hint

## Reduced motion / a11y
- Drag has tap-to-place alternative; sum count-up and bar highlight become instant swap under prefers-reduced-motion.
- Targets >=44px; screen-reader labels for whole/part slots and the sum result; equations read aloud as words.

## Acceptance
- No item is a text quiz; both languages complete; >=30 distinct seeded items; right/wrong balanced; each ladder level reachable; tests for generator and error distractors; scoreInput id unchanged.

## Repos touched
- subjects/mathematics (syllabus-content-g3 content.ts, bank/generator, i18n); app (scene reuse only if config needed).
