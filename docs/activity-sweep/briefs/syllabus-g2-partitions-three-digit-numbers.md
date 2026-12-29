# Brief: syllabus-g2-partitions-three-digit-numbers

Decision: REDESIGN. Reference rows: G2.PV.1 (primary), G2.NUM.3 (expanded form, partial). Coverage verdict: THIN.

## Current state
- content.ts:131, template-numeric-answer `createNumericAnswerPlugin`; presentation = text "equation" + number keypad.
- Bank has ONE grade-2 item ("6 hundreds + 0 tens + 7 units = ?", 607) and one grade-1 item (342).
  A 10-question session is the same question x10. No seeded generation, no distractors, no feedback.
- Prompt text baked into bank (en/fr strings inline, not keys). Child reads a sentence and types a number.
- Not covered: 100 = 10 tens, building a number from blocks, reverse (number -> H/T/O), zero placeholder
  beyond one item. Sibling `digit-value-in-three-digit-number` (G2.PV.2) and `partitions-in-non-standard-ways`
  (G2.PV.3) cover other rows, so PV.1 is only thinly met here.

## Objective
Child builds and reads 3-digit numbers (100-999) as hundreds/tens/ones with base-ten blocks, incl. zero
placeholders and trading 10 tens for 1 hundred.

## Target experience
- Reuse existing engine scenes first (CountersScene / PickGroupScene / TenFrameScene); add a small
  `PlaceValueBlocksScene` (flat=100, rod=10, unit=1, three columns) only if CountersScene cannot do 3 bins.
- Mode A (build): target numeral shown big (e.g. 307); child taps +/- on each column to build the blocks;
  check when column counts match. Mode B (read): blocks shown, child picks the numeral from 3-4 cards
  (or dials the digits). Mode C (trade): 10 rods glow, tap to bundle into a flat (PV.1 "100 = 10 tens").
- Ladder: L1 100-399 no zeros, build; L2 100-999 no zeros, read; L3 zero in tens or ones (305, 460);
  L4 trade 10 tens -> 1 hundred and numerals up to 999, mixed modes.
- Seeded generator: random H/T/O per seed, >=30 distinct items per level, never repeating in a 10-item session.
- Targets >=44px (aim 56px), +/- buttons large, blocks tappable.

## Misconception feedback
- Digit-order swap (435 -> 534): show blocks of the typed numeral beside the target, highlight differing column.
- Zero dropped (307 -> 37): show empty tens column "0 tens" and the placeholder zero.
- Counting blocks, not value (3+0+7 = 10): show a flat is 100 not 1.
- Feedback is show-the-blocks, one short line, never "wrong".

## String keys (en + fr required, no baked text)
activity.pv3.prompt.build, activity.pv3.prompt.read, activity.pv3.prompt.trade, activity.pv3.col.hundreds,
activity.pv3.col.tens, activity.pv3.col.ones, activity.pv3.btn.check, activity.pv3.btn.bundle,
activity.pv3.fb.correct, activity.pv3.fb.swap, activity.pv3.fb.zero, activity.pv3.fb.trade,
activity.pv3.aria.column (with count), activity.pv3.aria.block. French ~30% longer: columns "centaines/dizaines/unités"; allow wrap.

## Reduced motion / a11y
- prefers-reduced-motion: bundling/trade animates as instant swap with a highlight outline, no glide.
- Each column has aria-label "3 hundreds" style via key; live region announces count changes and result.
- Keyboard: +/- reachable in tab order; don't rely on colour only (hundreds/tens/ones differ in shape).

## Acceptance
- Plugin generates unique seeded items across range 100-999 with level ladder; unit tests for determinism, zero cases.
- No inline en/fr prompt text in bank; all strings from keys in both locales.
- Mastery signal keeps competencyId math.place-value.partitions-three-digit-numbers.
- Scene respects 44px targets and reduced motion; validate.ps1 ALL PASS.

## Repos touched
subjects/mathematics (syllabus-content-g2, possibly new template), app (activity-engine scene + i18n), specs (this sweep table).
