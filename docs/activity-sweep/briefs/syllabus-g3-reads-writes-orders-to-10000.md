# Brief: syllabus-g3-reads-writes-orders-to-10000

Decision: REDESIGN. Coverage THIN (G3.NUM.1 partial: reads/writes only; compare and order uncovered). G3.NUM.3 (number line to 10,000) not checked as sibling; propose separately if no sibling covers it.

## Current state
- content.ts:85, createNumericAnswerPlugin, bank of 2 fixed items (3215, 9006), typed numeric answer.
- Child reads a word-sentence and types digits. No scene, no seeded variety (2 items), no ladder, no misconception feedback. Flat.

## Objective
Child reads, writes, compares and orders 4-digit numbers (0-10,000) by building and manipulating them.

## Target experience
- Reuse existing scene types (CountersScene for place value, PickGroupScene for compare/order). Avoid new scene types.
- Mode A (build): number shown as words or digits; child taps place-value columns (thousands/hundreds/tens/ones) +/- to build it; live digits display.
- Mode B (compare): two numbers, tap the greater/smaller (place-value counters shown under each).
- Mode C (order): drag/tap 3-4 numbers into ascending or descending order.
- Ladder: L1 no zeros in the middle, 1000-5000; L2 zero placeholders (9006, 4050), to 9999; L3 close numbers sharing leading digits, 10,000, 4 numbers.
- Seeded generator (not fixed bank), distinct items per seed; digits shown via numerals, words text kept short.

## Misconception feedback
- Zero placeholder dropped (9006 written 96 or 906): show empty hundreds/tens columns and the 0s.
- Concatenating parts (3000 200 15 -> 300020015): highlight columns.
- Comparing by the number of digits in later places / first digit only: highlight the first differing column.
- Digit-reversal in order: show number line position.

## String keys (en + fr; French ~30% longer)
activity.g3.number10000.prompt.build / .compare.greater / .compare.smaller / .order.asc / .order.desc;
.feedback.zeroPlaceholder / .feedback.concatenate / .feedback.firstDiffColumn / .feedback.correct;
.column.thousands / .hundreds / .tens / .ones; .ariaLabel.column / .ariaLabel.number; number-words keys via locale number-to-words helper (en + fr, incl. "quatre-vingts", "mille").

## Reduced motion / a11y
- Counter moves and column highlights have a static fallback (outline + text) under prefers-reduced-motion.
- Targets >=44px; each column control has aria-label with value; number announced as words.
- Drag has a tap-to-swap alternative.

## Acceptance
- Range 0-10,000, with zero placeholders appearing at L2+; all three modes appear.
- Seeded: >=20 distinct items; no baked text; en and fr present for every key.
- Misconception feedback tests per distractor type; tests and coverage gate pass.

## Repos touched
- mathematics (syllabus-content-g3 content.ts and string keys), app (scene config only if CountersScene lacks 4 columns).
