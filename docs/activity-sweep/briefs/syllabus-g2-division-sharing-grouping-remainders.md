# Brief: syllabus-g2-division-sharing-grouping-remainders (grade G2, G2.MD.3, G2.MD.5 / mathematics.G2.18)

Decision: REDESIGN (text word problem, numeric keypad, one fixed G2 item).

## Current state
- createNumericAnswerPlugin, bank inline in syllabus-content-g2/src/content.ts:243.
- Bank: 1 item for G1 (12 sweets / 3 kids = 4) and 1 item for G2 (13 buns, boxes of 4, leftover = 1). Every G2 session repeats the same question 10 times.
- toPresentation is a plain "equation" showing the English prompt; no picture, no distractors, no feedback, no ladder.
- Coverage: G2.MD.3 (sharing vs grouping, ÷ sign, link to ×) partial, only one sharing and one grouping phrase, no ÷ notation. G2.MD.5 (remainders) partial, one item. Sibling syllabus-g2-meets-remainders-in-sharing covers remainders with a larger bank; times-tables-2-5-10 covers division facts. Verdict THIN.

## Objective
Child physically shares or groups a pile of objects, sees what is left, and links it to a ÷ sentence and a × fact.

## Target experience
- Reuse CountersScene (tap/drag counters) with PickGroupScene for the sharing-vs-grouping choice; add a "plates / boxes" target variant if CountersScene has no multi-target mode (check the engine first; same need as preschool-fair-shares).
- L1 sharing: deal N items (<=20) onto 2-5 plates, one at a time; answer = items per plate. No remainder.
- L2 grouping: drag items into boxes of size k (2, 3, 4, 5, 10); answer = number of boxes. Then a pile that cannot fill a box stays visible as "left over".
- L3 remainders: N not a multiple (<=30); child tells how many are left over; then picks the matching sentence (13 ÷ 4 = 3 left 1) with icons.
- L4 link: pick the sharing or grouping picture for a given ÷ sentence; match with its × fact.
- Seeded variety: object (buns, stickers, beads), N, divisor, plate vs box layout; bank of >=40 generated items, not a fixed pair.
- Preserve both existing items in the pool.

## Misconception feedback
- Answered N (total): replay dealing and count each plate aloud.
- Answered divisor instead of quotient: highlight the plates and "How many on each?".
- Reported remainder as quotient (or the reverse): highlight full boxes vs the loose items.
- Remainder >= divisor: "You can still fill another box."

## Strings (en + fr, keys only)
divRem.prompt.share, divRem.prompt.group, divRem.prompt.leftOver, divRem.prompt.pickSentence, divRem.prompt.pickPicture,
divRem.btn.done, divRem.fb.eachGets, divRem.fb.boxesFull, divRem.fb.leftOver, divRem.fb.keepFilling, divRem.fb.countPlates,
divRem.aria.plate (child number, count), divRem.aria.box (full/not), divRem.aria.pile, divRem.object.* (bun, sticker, bead).
One short sentence per prompt; French is about 30% longer, verify layout. Replace baked prompt strings in content.ts with keys.

## Reduced motion / a11y
- Dealing animation falls back to an instant move plus highlight.
- Tap-to-select, tap-to-place alternative to drag; targets >=44px.
- Plates and boxes carry screen-reader labels with counts; announce the result and the remainder.

## Acceptance
- Child never reads more than one short sentence; audio covers it.
- >=40 distinct seeded G2 items, ladder L1-L4 works, G1 grade still has items.
- Syllabus-coverage test for mathematics.G2.18 updated and passing; en and fr keys present, no baked text.

## Repos touched
- app (scene variant, i18n), subjects/mathematics (syllabus-content-g2 bank/plugin), specs (test notes).
