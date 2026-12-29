# Brief: syllabus-g2-partitions-in-non-standard-ways

Decision: REDESIGN. Reference row: G2.PV.3 (flexible partitioning, 352 = 34 tens + 12 ones). G2.NUM.3 touched only incidentally. Verdict: THIN.

## Current state
- content.ts:902, `createNumericAnswerPlugin`; presentation = text "equation" + number keypad.
- Bank: 6 fixed items (3 labelled grade 1, 3 grade 2), all "N = T tens + ? ones". A 10-question session repeats the same 3 items.
- Strings baked inline in the bank (en/fr), no keys. No distractors, no feedback, no seeded generation.
- Only one pattern: tens + ones. Not covered: 1 hundred = 10 tens, hundreds + tens + ones in odd splits (352 = 2 hundreds + 15 tens + 2 ones), reverse (blocks -> total), trading.
- Grade-1 items (70 = 6 tens + 10 ones) are not G2 content; sibling `partitions-three-digit-numbers` (G2.PV.1) and `digit-value-in-three-digit-number` do not cover PV.3.
- Kid-friendliness: flat. The child reads a sentence and types a number.

## Objective
Child regroups a 2- or 3-digit number into a non-standard split by trading blocks (1 hundred -> 10 tens, 1 ten -> 10 ones) and states how many are left.

## Target experience
- Reuse CountersScene / TenFrameScene first; add a `PlaceValueBlocksScene` (flat=100, rod=10, unit=1, columns) shared with the sibling PV.1 brief.
- Mode A (trade): show 352 as 3 flats, 5 rods, 2 units. Prompt "Make 34 tens". Child taps a flat, which breaks into 10 rods. Number of tens is counted live.
- Mode B (fill): blocks show 34 rods and ? units; child dials or picks the missing units (12), with a "trade a rod" button to check.
- Mode C (match): pick which of 3 block pictures equals 416.
- Ladder: L1 two-digit, 1 ten -> 10 ones (45 = 3 tens + 15 ones); L2 3-digit, trade one hundred (275 = 1 hundred + 17 tens + 5 ones); L3 trade a hundred for tens and a ten for ones; L4 total = T tens + U ones with T >= 10 (352 = 34 tens + 12 ones).
- Seeded generator: random number per level (G2: 100-999), >=30 distinct items per level, no repeats within a 10-item session. Drop grade-1 items from G2 pool or move them to a G1 plugin.
- Targets >=56px, blocks tappable, big trade button.

## Misconception feedback
- Forgetting to remove the traded ten (352 = 34 tens + 22 ones): show the leftover blocks and the count of the units.
- Treating tens as ones (answering 340 for the remaining units): show a rod is 10 units.
- Adding rather than trading (answering 18 for 352 = 34 tens + ? ones): replay the trade animation.
- Feedback is show-the-blocks plus one short line, never "wrong".

## String keys (en + fr required, no baked text)
activity.pv3b.prompt.trade, activity.pv3b.prompt.fill, activity.pv3b.prompt.match, activity.pv3b.col.hundreds, activity.pv3b.col.tens, activity.pv3b.col.ones, activity.pv3b.btn.trade, activity.pv3b.btn.check, activity.pv3b.fb.correct, activity.pv3b.fb.leftover, activity.pv3b.fb.rodIsTen, activity.pv3b.fb.trade, activity.pv3b.aria.column, activity.pv3b.aria.block. French ~30% longer ("dizaines", "unités", "centaines"); allow wrap.

## Reduced motion / a11y
- prefers-reduced-motion: trades become an instant swap with a highlight outline, no break-apart animation.
- Column aria-labels via keys ("34 tens"); live region announces each trade and the result.
- Keyboard: blocks and trade button in tab order; shapes (not just colour) distinguish flat, rod and unit.

## Acceptance
- Seeded determinism tests; unique items across levels; all strings from keys in both locales.
- Mastery signal keeps competencyId math.place-value.partitions-in-non-standard-ways.
- 44px targets and reduced-motion fallback; validate.ps1 ALL PASS.

## Repos touched
subjects/mathematics (syllabus-content-g2), app (activity-engine scene + i18n), specs (sweep table).
