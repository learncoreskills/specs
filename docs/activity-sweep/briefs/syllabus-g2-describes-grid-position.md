# Brief: syllabus-g2-describes-grid-position

Decision: REDESIGN (+ NEW:grid-token-route for G2.POS.3)

## Current state
- Plugin built with createFillInBlankPlugin, bank in subjects/mathematics/packages/syllabus-content-g2/src/content.ts:485.
- Only 2 items (G1 "B4", G2 "D2"), fixed text prompts, typed answer. No grid is shown, so a child can answer by copying the letter and number from the sentence.
- No scene, no visual, no misconception feedback. Row G2.POS.2 is only partly covered: the "gives" direction is typed, and "finds a cell" is not covered.
- G2.POS.1 (turns) and G2.POS.3 (moves) have no activity on this competency.

## Objective
The child taps a cell on a visible lettered/numbered grid (find), and names a highlighted cell by choosing its letter and number (give).

## Target experience
- Reuse the engine's existing grid or counter scene types if one fits. Otherwise add a small GridScene (a scene reuses an existing type before a new one is added).
- Find mode: a character or object is named by reference ("B4"). The child taps the cell, and it lights up with a pop.
- Give mode: a cell is marked with a star. The child picks the column letter and the row number from two chip rows, and the reference assembles in a speech bubble.
- Ladder: 3x3 grid with column letters only, then 4x4 with letters and numbers, then 5x5 with a mix of find and give.
- Generate seeded items for every level so there are at least 20 distinct cells.
- Cell targets are at least 44px.

## Misconception feedback
- Row and column swapped (4B instead of B4): show "Letter first, across. Then number, up." with the path highlighted along the letter, then up the number.
- Off-by-one on the count: highlight the tapped cell's reference next to the target's reference.
- Only the column was found: flash the column and ask for the row.

## String keys (en and fr both, no baked text)
- grid.find.prompt ("Tap {ref}")
- grid.give.prompt ("Which square has the star?")
- grid.hint.letterFirst
- grid.hint.swap
- grid.hint.rowMissing
- grid.hint.offByOne
- grid.praise.correct
- grid.a11y.cell ("Column {col}, row {row}")
- grid.a11y.board
- French runs about 30% longer, so keep the strings short and leave room in the bubble.

## Reduced motion and a11y
- With prefers-reduced-motion, replace the pop and path animation with a static highlight and a colour outline.
- Each cell has an aria-label from grid.a11y.cell. The board has a role and a label.
- Keyboard: arrow keys move between cells, and Enter selects.

## NEW:grid-token-route (G2.POS.3)
Push a token to a target with arrow tiles in a sequence, then run it. Ladder: 2 to 5 moves, then add an obstacle. Feedback replays the path and marks where it went wrong. Same grid scene.

## Acceptance
- No typed answer is needed for the core task.
- A child can tell by looking whether they did the skill. Both en and fr strings exist for every key.
- Coverage tests in syllabus-content-g2 still pass for mathematics.G2.55.

## Repos touched
- subjects/mathematics (bank, generator, plugin)
- app (scene, i18n)
- specs (this brief)
