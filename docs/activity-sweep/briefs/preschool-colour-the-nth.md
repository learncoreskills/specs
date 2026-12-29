# preschool-colour-the-nth (grade P) - REDESIGN

Decision: REDESIGN. Refs: K.NUM.14 (mathematics.P.38, competency math.number-sense.preschool-ordinals). Coverage PARTIAL.

## Current state
- Source: syllabus-content-p/src/content.ts:352; bank buildColourTheNthBank in src/banks/ordinals.ts:91.
- Multiple-choice text quiz. Prompt is an emoji row plus the sentence "Which one would you colour to show the 2nd?".
  Options are the emoji themselves; nothing is coloured. Tapping a button is not colouring.
- Fixed target per level: L1 2nd of 3, L2 3rd of 5, L3 4th of 5. So 3 targets total; 1st, 5th, "last" never asked here.
- 10-ish seeds per level, only the emoji start offset varies. Distractors are just the other row items (no misconception logic).
- Siblings: who-is-nth covers 1st-5th incl. reversed row (still text MC); "last" as an ordinal position is uncovered by all siblings.
  (first-next-last is routine sequencing, not row position.)
- Long English text for a PK child; no spoken/visual cue of direction; no teaching feedback.

## Objective
Child taps the object in the Nth position of a row and sees it fill with colour. Uses 1st-5th and "last".

## Target experience
- Scene: reuse PickGroupScene / CountersScene tap-one pattern (scenes/ dir) if it supports a single-select row; otherwise
  add a small `ordinal-row` scene type. Row of 3-5 identical blank shapes (same shape, so only position matters), a start flag/arrow on the left.
- Prompt: spoken + short text ("Colour the 2nd"), with a numbered ordinal chip. Tap = shape fills with colour and a pop.
- Ladder: L1 3 shapes, 1st-3rd. L2 5 shapes, 1st-5th. L3 5 shapes with "last", and start flag on the right (row reversed).
  Randomise n per seed (not fixed per level), 30+ distinct seeds (n x size x colour x shape).
- Wrong-answer feedback (teaching): animate a count-along "1st, 2nd, 3rd" hopping along the row to the target;
  distinct messages for "counted from wrong end" (picked mirror position) and "picked cardinal" (picked 2 of 5 as in the 5th... i.e. last-vs-count).
  Distractors: mirror position, neighbour (off by one), and the first item.

## Strings (en + fr, keys only)
ordinal.colour.prompt (with {ordinal}), ordinal.1..5 and ordinal.last, ordinal.startHere, ordinal.row.aria (row of {count} shapes),
ordinal.shape.aria (shape {n} of {count}), ordinal.feedback.correct, ordinal.feedback.mirror, ordinal.feedback.offByOne,
ordinal.feedback.countAlong. French ordinals 1er/1re, 2e... ~30% longer; no baked text in the scene.

## Reduced motion / a11y
- Count-along hop and fill-pop replaced by instant colour + static numbered labels under shapes when prefers-reduced-motion.
- Targets >=44px (5 shapes fit at 360px width, 56px each). Each shape a button with aria-label "<n> of <count>". Never rely on colour alone: add a check mark on the coloured shape.

## Acceptance
- Child's only action is tapping a shape in the row; no text options.
- Each level draws all permitted n incl. "last" at L3; both row directions at L3.
- Bank >=30 distinct seeds; en and fr keys complete; tests updated (tests/colour-the-nth.test.ts).
- Reduced-motion and aria verified.

## Repos touched
- mathematics: syllabus-content-p (bank + test), possibly template.
- app: activity-engine scenes (reuse or add ordinal-row), locale files en/fr.
