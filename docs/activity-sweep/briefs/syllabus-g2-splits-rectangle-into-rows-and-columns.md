# Brief: syllabus-g2-splits-rectangle-into-rows-and-columns

Decision: REDESIGN. Reference: G2.GEO.5 (Partitioning, rows and columns; lead-in to G3.MEA.5 area).

## Current state
- `createNumericAnswerPlugin`, bank of 6 fixed text items (3 tagged grade 1, 3 tagged grade 2).
- Every prompt is "A rectangle is split into R rows of C equal squares. How many?" and the child reads it and types or picks a number.
- No picture, no splitting, no feedback, no variation. Max product 30. Covers only the counting half of G2.GEO.5. The child never splits a rectangle.

## Objective
The child splits a blank rectangle into rows and columns of equal squares and counts the squares. The child should see that rows x columns gives the total (lead-in to area).

## Target experience
- New scene `RectGridSplitScene`, built on the existing CountersScene/TenFrameScene grid primitives. Reuse those first and add a scene type only if needed.
- Level 1 (rows only, 2-4 rows x 2-5 cols): a rectangle appears. The child drags or taps horizontal cut lines to make R rows. Each row then fills with squares, and the child taps each square to count it (touch-once counting, spec 050).
- Level 2 (rows and columns, up to 5x6): the child taps to place both row cuts and column cuts, then picks the total from 3 choices.
- Level 3 (up to 6x8, or 10x10 as a stretch): a partly split grid is shown. The child completes it and gives the total. Include a "how many rows, how many columns" step.
- Seeded generator: R and C drawn from the level range, no repeats within a session, and R != C on most items. At least 12 distinct items per level.
- Optional bridge: after counting, a skip-count by C along the rows (5, 10, 15...).

## Misconception feedback
- Answer R + C (e.g. 5 + 6 = 11): highlight one row, then the rows stacked, and say "each row has C squares".
- Answer R x R or C x C: flash the missed rows or columns.
- Counts that are off by one: re-count with the squares lighting up in order.
- Uneven squares or cuts: the scene snaps them to equal sizes.

## String keys (en + fr, no baked text; fr is about 30% longer)
activity.splitRect.prompt.splitRows, .splitCols, .countSquares, .howManyRows, .howManyCols, .total
activity.splitRect.feedback.correct, .addedInstead, .eachRowHas, .recount
activity.splitRect.aria.rectangle, .rowCut, .columnCut, .square, .total
Prompts are one short sentence (7 words or fewer in en). The old bank prompts are replaced with keys.

## Reduced motion and a11y
- Under reduced motion, cuts snap in place and squares light up without animation.
- Cut handles and squares are at least 44px. Tapping a cut line works as well as dragging.
- Screen-reader labels give the current "R rows, C columns" and the count so far.
- Text is read aloud through the existing TTS keys.

## Acceptance
- The scene is used for all three levels. Seeded items stay in range and have no duplicates.
- The wrong-answer distractors listed above appear, each with its feedback.
- en and fr keys are complete. Tests cover the generator, the scene and the a11y labels.
- Coverage gate passes.

## Repos touched
- `app` (scene and engine registration)
- `mathematics` (`syllabus-content-g2`: plugin, strings)
- `specs` (spec note)
