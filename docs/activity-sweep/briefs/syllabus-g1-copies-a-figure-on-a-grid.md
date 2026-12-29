# Brief: syllabus-g1-copies-a-figure-on-a-grid

Decision: REDESIGN. Ref: G1.GEO.5 (Reproduce on a grid, mathematics.G1.44). Coverage THIN. Kid rating: flat.

## Current state
- createMultipleChoicePlugin with a fixed static bank (about 8 items, en+fr) in
  subjects/mathematics/packages/syllabus-content-g1/src/content.ts:4250.
- Text-only questions with 3 buttons ("How many corners to join?", "3 squares wide, copy must be?"). No picture, no copying.
- The correct answer is always index 0 and the distractors are n-1 / n+1.
- Several items are grade 2 (area 4x2, 3x3) and are not copying.
- No sibling activity covers dot or square paper copying.

## Objective
The child copies a simple figure onto a square or dot grid by tapping dots or cells. The skill is reproduction, not reading counts.

## Target experience
- New engine scene `GridCopyScene` in app/apps/web/src/activity-engine/scenes/. No existing scene fits, so this is the one new scene.
- Layout: model figure on the left (or on top), empty grid of the same size on the right. Dots or cells are at least 44px.
- Interaction:
  - Dot mode: tap dots in order and a line draws between them. Tapping the first dot again closes the shape.
  - Cell mode: tap cells to colour them.
  - An undo button and a check button (touch-once style, spec 050).
- Ladder, seeded and generated:
  1. 3x3 dot grid, a triangle or square, with the model's dots highlighted as a guide.
  2. 4x4 grid, a rectangle or L-shape, no highlights.
  3. 5x5 square paper, a 4 to 6 cell shape, the model shown only on demand ("peek").
- Variety: at least 12 seeded figures (squares, rectangles, triangles, L, T, stairs), with random flips and offsets.
- Keep the grade 1 range. Move the grade 2 area items out to the G2 area activity.

## Misconception feedback
- Off-by-one dots or cells: the wrong vertex or cell pulses and the matching model dot lights up.
- Wrong count (3 dots for a square): show the model's corners numbered 1..4.
- Copy shifted or rotated: gently overlay the model on the copy and say "same shape, check the corners".
- Right result: the copy glows and the two figures slide together.

## String keys (en + fr; French about 30% longer, no baked text)
activity.copyGrid.prompt.dots, activity.copyGrid.prompt.cells, activity.copyGrid.hint.corners,
activity.copyGrid.hint.sameWidth, activity.copyGrid.hint.sameHeight, activity.copyGrid.fb.correct,
activity.copyGrid.fb.missingDot, activity.copyGrid.fb.extraDot, activity.copyGrid.fb.shifted,
activity.copyGrid.btn.check, activity.copyGrid.btn.undo, activity.copyGrid.btn.peek,
activity.copyGrid.aria.grid, activity.copyGrid.aria.dot, activity.copyGrid.aria.cell, activity.copyGrid.aria.model

## Reduced motion and accessibility
- prefers-reduced-motion: no sliding or pulsing. Use a static outline and colour change instead.
- Dots and cells are buttons with an aria-label (row/column, filled or not). The model figure has a text description.
- Do not rely on colour alone. Use outline plus thickness.
- Tapping works by keyboard (arrow keys and Enter).

## Acceptance
- A child can copy at least 3 figure types on a 3x3 grid without reading any text.
- Seeded determinism test: the same seed gives the same figure, different seeds give at least 12 distinct figures.
- Checker accepts a figure only if the vertex or cell set matches (translation allowed on a blank grid, as long as the shape is equal).
- en and fr key parity check passes. 44px targets. Coverage gate passes.

## Repos touched
- app (new scene and a plugin template wiring)
- subjects/mathematics (replace the MC bank in syllabus-content-g1 with a scene plugin)
- locale files (en and fr)
