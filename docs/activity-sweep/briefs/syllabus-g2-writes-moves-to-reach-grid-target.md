# Brief: syllabus-g2-writes-moves-to-reach-grid-target

Decision: REDESIGN (the sibling brief syllabus-g2-describes-grid-position proposes NEW:grid-token-route for the same row G2.POS.3. This activity is the owner of it. Build one shared GridScene.)

## Current state
- createMultipleChoicePlugin, bank at subjects/mathematics/packages/syllabus-content-g2/src/content.ts:2923. Competency math.geometry.writes-moves-to-reach-grid-target (mathematics.G2.56), reference G2.POS.3 (also touches G1.POS.2, G2.POS.2).
- 6 hand-written items: 3 for G1 (one move), 3 for G2 (two moves, plus one "which moves" item). 3 options each, with no seeded generation.
- Text-only prompts and no grid is shown. The child reads "B2 moves up 1" and picks a label.
- The row says "WRITES a sequence of moves". Only one item has the child choose moves, and none has the child write or build them. The row is partial.
- No feedback, no scene. Distractors are partly arbitrary. (Some are real: the swapped axis A4 vs D1, and the wrong direction.)

## Objective
The child builds a short sequence of arrow moves that takes a token to a star on a visible grid, then runs it and watches the token move.

## Target experience
- Reuse the engine scene types first (CountersScene, CountPathScene). If none fits, add one shared GridScene, which is also used by describes-grid-position.
- Show a lettered/numbered grid with a token and a star. The child taps arrow tiles (up/down/left/right) into a program strip, then taps Go. The token hops cell by cell. Arrow tiles are at least 44px.
- Ladder:
  - L1: 3x3 grid, 1 axis, 1 to 2 moves, with the strip pre-sized.
  - L2: 4x4, 2 axes, 2 to 3 moves.
  - L3: 5x5, 3 to 5 moves, target given as a reference ("reach D4") rather than a star.
  - L4: an obstacle cell, and "fewest moves" mode.
- Variants: (a) build the route, (b) predict where the token ends up (tap the cell), (c) pick the matching route from 3 shown paths. Keep the existing text items as a fallback for (b) and (c) only.
- Seed generation per level (start, target, obstacle) so there are at least 20 distinct items. Grades 1 and 2 share the generator, with the G1 ladder confined to L1.

## Misconception feedback
- Axis swap (right 3 vs up 3): replay the path and highlight where the token left the target row or column.
- Overshoot or undershoot by one: show the count of cells moved next to the count needed.
- Reversed direction (left instead of right): flash the token on the wrong side.
- Moves counted from the wrong start cell: pulse the start cell and ask "Where do you start?".
- Feedback is always a replay of the path, with at most 8 words of text.

## String keys (en and fr both, no baked text)
- gridRoute.prompt.build ("Get the token to the star")
- gridRoute.prompt.reach ("Reach {ref}")
- gridRoute.prompt.predict ("Where will it land?")
- gridRoute.button.go, gridRoute.button.clear, gridRoute.button.undo
- gridRoute.arrow.up, .down, .left, .right (a11y)
- gridRoute.hint.axis, gridRoute.hint.offByOne, gridRoute.hint.direction, gridRoute.hint.start, gridRoute.hint.obstacle
- gridRoute.praise.correct, gridRoute.praise.fewest
- gridRoute.a11y.board, gridRoute.a11y.cell ("Column {col}, row {row}"), gridRoute.a11y.program ("Move {n}: {dir}")
- French is about 30% longer, so keep the strings short.

## Reduced motion and a11y
- With prefers-reduced-motion the token jumps to each cell in turn with a static highlight (no hop). The feedback replay becomes a step-by-step highlight with a Next button.
- Arrow tiles and cells have aria-labels. The board has a role and a label. The program strip is a list. The result is announced as text.
- Keyboard: Tab to the arrow tiles, Enter to add one, Backspace to undo.

## Acceptance
- The core task needs no typed answer and no reading beyond a few words. Both en and fr strings exist for every key.
- The token's end cell is computed from the moves, so no item has a wrong answer.
- At least 20 distinct seeded items. The G1 and G2 ranges are separated.
- Coverage tests in syllabus-content-g2 still pass for mathematics.G2.56.

## Repos touched
- subjects/mathematics (bank, generator, plugin)
- app (shared GridScene, i18n)
- specs (this brief)
