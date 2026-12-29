# Brief: preschool-robot-says (grade P, PK.POS.2)

Decision: REDESIGN (+ NEW:robot-grid-moves for towards/away and multi-step)

## Current state
- Plugin: createMultipleChoicePlugin, bank `subjects/mathematics/packages/syllabus-content-p/src/banks/movement.ts`.
- 5 items L1 (forward/back, gap 1-5), 5 L2 (up/down), 8 L3 (two-step "Forward then Up"). Direction is fixed by gap parity, so items are barely distinct.
- Scene is emoji text in the prompt (robot, white squares, target) plus a sentence "Which instruction moves the robot...". L1-L2 have 2 options (50% guess). Every item has the same wording.
- L3 scene (arrows between robot and target) already contains the answer; wrong2 distractor reverses only the horizontal word. Distractors are not tied to a real misconception.
- No manipulation, no teaching feedback, no a11y label beyond the text. The child reads and taps a word.
- Not covered: "towards/away" and the body-movement side of PK.POS.2. Sibling preschool-where-is-the-ball covers PK.POS.1 only.

## Objective
Child follows spoken movement words by moving a robot token on a small grid to the target, and sees why a wrong move fails.

## Target experience
- Reuse the engine scene type closest to CountPathScene (path/steps on a track). If a 2D grid scene does not exist, add a small `MoveGridScene` (3x3 max at P) to `activity-engine/scenes/`.
- Touch once: audio says "Robot, go up!" (word is also shown with an arrow icon). The child taps a big arrow pad (Up/Down/Forward/Back) and the robot hops one cell. Reaching the target gives a cheer.
- Ladder: L1 one move, horizontal only; L2 one move, vertical only; L3 two moves in a sequence the voice says; L4 optional "towards/away from the star".
- Variants: seed the robot start, target cell, and direction so each item is distinct (at least 12 per level). Vary the prop (robot, bee, car).
- Keep MC as a fallback: when the arrow pad is not usable, show 3 big arrow-only options (no words).

## Misconception feedback
- Mirror error (back for forward, down for up): robot walks away and the target gets farther; the narrator says "Oops, the star is that way." Show a hint arrow.
- Order swapped in two steps: replay both orders as a ghost path and show which one lands on the star.
- Count error (moves too far or short): highlight the cell count left.

## String keys (en + fr, no baked text)
activity.robotSays.prompt.up|down|forward|back|towards|away|twoStep
activity.robotSays.move.up|down|forward|back (Monte / Descend / Avance / Recule)
activity.robotSays.feedback.right|wrongDirection|wrongOrder|tooFar|tooShort
activity.robotSays.aria.robot|target|arrowPad|cell (French is about 30% longer; allow wrapping)
Remove all emoji-in-prompt scenes and English-only joined strings like "Forward then Up".

## Reduced motion / a11y
- Hop replaced by an instant move with a highlight ring. Arrow buttons at least 56px, aria-labels from the keys above, a live region announces the robot position ("Robot is next to the star").
- Direction is carried by icon and word, not colour alone.

## Acceptance
- Child moves the robot by touch. Seeded items give at least 12 distinct cases per level. en and fr keys are complete and tests assert it.
- Each wrong-answer type shows its own feedback. Reduced-motion path is tested. Coverage gate passes.
- Bank tests (`tests/robot-says.test.ts`) updated.

## Repos touched
subjects/mathematics (syllabus-content-p bank and tests, locale strings), app (scene and engine registration), specs (this brief).

## NEW: robot-grid-moves
Grade P, PK.POS.2. Cognitive action: tap a sequence of arrows to program the robot (2-3 steps, towards/away from a landmark). Extends beyond one-move play; share MoveGridScene.
