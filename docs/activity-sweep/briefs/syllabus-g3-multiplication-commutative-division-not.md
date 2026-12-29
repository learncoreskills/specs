# Brief: syllabus-g3-multiplication-commutative-division-not

Decision: REDESIGN. Reference: G3.MD.4 (commutative part; G2.AS.6 is the addition/subtraction precursor). Coverage THIN.

## Current state
- `createTrueFalsePlugin`, 2-item hard-coded bank (content.ts:189): "6 x 4 = 4 x 6" (true), "12 / 3 = 3 / 12" (false).
- Child reads a sentence and taps True/False. No scene, no seeded variety, no teaching feedback; items repeat quickly.
- Row G3.MD.4 also lists x0, x1, associative and distributive. Only commutativity is touched, and nothing is built with the hands. No sibling covers it.

## Objective
Child sees that swapping factors keeps a product (array turned 90 degrees) and that swapping a division breaks it (12 shared by 3 is not 3 shared by 12).

## Target experience
- Reuse existing scene types first: CountersScene or PickGroupScene to draw an array/groups. Add a small "rotate array" variant only if neither fits.
- Level 1: array a x b is shown. Child taps Rotate and picks the matching sentence (b x a). Both products shown as the same total.
- Level 2: pick the true twin from 2-3 equations (a x b = b x a, with a, b within 2..10).
- Level 3: division. Show 12 / 3 as 12 counters shared into 3 groups. Child drags counters and sees 4 per group, then tries 3 / 12 ("not enough to give each of 12 a counter"). Taps "same" or "different".
- Seeded generation: factors 2..10 (not equal), swap order randomised, 12+ distinct items per level. Division pairs only where a/b is a whole number.
- Ladder: array swap, then equation twin, then multiplication vs division sort, then use the swap to solve (7 x 8 = ? given 8 x 7 = 56).
- Optional follow-up (a separate NEW if wanted): x0 / x1 strategies.

## Misconception feedback
- "Division also swaps": show 12 / 3 = 4 beside 3 / 12, which cannot be shared out. Message key `fb.divNotCommutes`.
- "Swapped array is a different total": overlay the rotated array on the original and highlight the matching cells.
- Subtraction and division mixed up: a short hint that links to G2.AS.6.

## String keys (en + fr; FR about 30% longer, no baked text)
`g3.comm.prompt.rotate`, `g3.comm.prompt.sameOrDifferent`, `g3.comm.prompt.pickTwin`, `g3.comm.btn.same`, `g3.comm.btn.different`, `g3.comm.btn.rotate`, `g3.comm.fb.sameTotal`, `g3.comm.fb.divNotCommutes`, `g3.comm.fb.cannotShare`, `g3.comm.aria.array` (params: rows, cols), `g3.comm.aria.groups`.
Keep each prompt to 8 words or fewer, with numbers as params.

## Reduced motion and accessibility
- Rotation is an instant swap with a highlighted outline under prefers-reduced-motion. Otherwise a 300 ms turn.
- Targets at least 44px. Counters are draggable and also tap-to-place.
- Array labelled "3 rows of 4" via aria; the result is announced through a live region.
- Colour is not the only match cue (outline plus shape).

## Acceptance
- No True/False sentence quiz remains. Each item has a visible array or groups.
- At least 12 seeded distinct items per level. Division items never produce a remainder or a false equality.
- Wrong answers trigger the matching misconception message.
- en and fr keys are complete. Tests cover the generator (whole division, swap) and scoring.
- Competency id and framework skill mapping stay unchanged.

## Repos touched
- mathematics: syllabus-content-g3 (content.ts, bank or generator, i18n strings).
- app: activity-engine scenes (reuse; optional rotate-array variant). Spec/blog follow-up per project rule.
