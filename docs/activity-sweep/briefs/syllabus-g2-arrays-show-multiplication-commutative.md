# Brief: syllabus-g2-arrays-show-multiplication-commutative (G2)

Decision: REDESIGN. Reference: G2.MD.4 (framework mathematics.G2.19). Coverage THIN. Kid-friendliness flat.

## Current state
- createTrueFalsePlugin, 6 hardcoded text statements (3 at grade 1, 3 at grade 2), en+fr.
- Numbers: 2x4, 3x5, 4x5, 10x2 only. Seeded variety is about 6 items, so repeats are quick.
- Child reads a sentence and taps True/False. No array is shown, so nothing is "shown with arrays" (the G2.MD.4 verb).
- Most statements are the same one-step fact. Two false items just negate it (a guessing pattern).
- No visual scene, no teaching feedback.

## Objective
The child builds or rotates a dot array and sees that r x c and c x r give the same total.

## Target experience
- Scene: a new `ArrayScene` in `app/apps/web/src/activity-engine/scenes/`. It reuses the CountersScene dot and counter rendering. No existing scene draws an r x c grid.
- Interaction A (rungs 1-2): the child sees a dot array of r rows by c columns. A "turn it" button (>=44px) rotates the array with animation. The child then taps the matching equation (r x c / c x r / r + c) or types the total.
- Interaction B (rungs 3-4): the child drags dots from a given array into a blank grid to build the turned array. The total shown is the same, then the child picks "same" or "different" for two equations.
- Ladder: r,c in 2..5 (total <=25), then 2..10 (total <=100). Last rung adds a missing factor (3 x __ = 7 x 3).
- Seeded generator: random r != c, mixed orientation. Around 40+ distinct items. No repeat within a session.
- Keep a few true/false items only as a closing check, placed after the child has turned an array.

## Misconception feedback
- "r + c instead of r x c": highlight the rows, with the hint "rows of columns, not row plus column".
- "Turning changes the total": count the dots aloud in both orientations. Both give the same total.
- "Square arrays (3 x 3) are not commutative": do not use r = c in the commutativity task.
- Wrong answer: re-draw the array in the other orientation with the equation under it. Do not just mark it wrong.

## String keys (en + fr, no baked text)
activity.g2.arrays.commutative.prompt.turn, .prompt.build, .prompt.same, .prompt.missing, .button.turn, .button.same, .button.different, .feedback.correct, .feedback.sameTotal, .feedback.rowsNotPlus, .feedback.tryTurn, .label.array (aria: "{rows} rows of {cols} dots"), .label.equation. French is about 30% longer, so keep prompts to one short line.

## Reduced motion / a11y
- With prefers-reduced-motion, the turn button swaps the two arrays instantly, with a cross-fade at most.
- The array has an aria-label "{rows} rows of {cols}, total {n}".
- Drag has a tap-to-place fallback. All targets >=44px.

## Acceptance
- No full-sentence reading is needed to answer (prompt <=8 words for G2).
- The array is visible in every item. The turn gesture works with keyboard and touch.
- >=30 distinct seeded items across 2 rungs, with en and fr parity tests.
- The mastery signal keeps the competency id. Coverage gate passes.

## Repos touched
- app (ArrayScene, scene registry, i18n en/fr)
- subjects/mathematics (syllabus-content-g2 content.ts bank/generator)
- specs (spec note)
