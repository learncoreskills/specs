# Brief: syllabus-g1-locates-objects-on-a-plan

Decision: REDESIGN. Reference row: G1.POS.3 (locate objects on a simple map or plan of a familiar room). Competency math.position.locates-objects-on-a-plan, framework mathematics.G1.48.

## Current state
- createMultipleChoicePlugin, content.ts:4609. Bank of 7 hand-written items (4 at G1, 3 at G2). No generator, no seed variety.
- Pure text: "On a plan, the bed is in the top-left corner" and the child picks a button. No plan is ever drawn, so the child reads the answer inside the question (the prompt gives the answer away: "top-left corner" -> "Top left").
- Distractors are arbitrary opposites, with no misconception logic. Some items are not about plans at all (middle, next to). The G2 items (above, between, corner) are beyond G1.POS.3 and overlap K.POS.1.
- No visual, no teaching feedback. Sibling activities left-and-right and describes-route do not cover plan reading.

## Objective
The child reads a drawn room plan and either taps the spot where an object belongs, or names where a shown object sits. Both directions, with the picture as the only source of the answer.

## Target experience
- New engine scene `RoomPlanScene` (no existing scene fits; reuse the CountPathScene grid rendering and tile sizing). A top-down room drawn on a 3x3 grid with big emoji/SVG furniture (bed, table, door, window, sofa).
- Mode A "Place it": a spoken/short line says "Put the bed in the top-left corner." Child drags (or taps then taps a cell) the object to the cell. Touch-once: a tap on a cell places it.
- Mode B "Where is it?": a plan highlights one object with a pulse. Child taps the matching spot word on a mini 3x3 compass picker (not a text list).
- Ladder: L1 2x2 plan, corners only. L2 3x3 with corners and middle. L3 3x3 with edges (top, bottom, left, right). L4 "next to" the named object. L5 two-step ("beside the bed, near the door").
- Variants: seeded room (bedroom, classroom, kitchen), seeded object and target cell, at least 20 distinct items per level. Range is 2x2 to 3x3 only.
- Remove the G2 items, or move them to the G2 grid-reference activity (G2.POS.2).

## Misconception feedback
- Mirror error (left/right swapped): show the plan with the chosen cell and the correct cell, and say "That is the other side. Left is the side of your writing hand."
- Top/bottom swapped: animate the object sliding to the right cell with the row highlighted.
- Corner vs edge confusion: highlight the 4 corners in turn when the child picks an edge cell.
- On any miss the object returns, the target row and column light up, and the child retries once before the answer is revealed.

## String keys (en + fr; French ~30% longer, must fit 44px buttons and wrap)
activity.locatesPlan.place.prompt ({object}, {spot}); activity.locatesPlan.where.prompt; spot.topLeft / topRight / bottomLeft / bottomRight / top / bottom / left / right / middle; object.bed / table / door / window / sofa / lamp / cupboard; room.bedroom / classroom / kitchen; feedback.correct; feedback.mirror; feedback.topBottom; feedback.cornerEdge; feedback.tryAgain; a11y.cell ({row},{col},{contents}); a11y.plan ({room}); a11y.placed.

## Reduced motion / a11y
- prefers-reduced-motion: no slide or pulse; use a static outline and a colour fill on the target cell.
- Every cell is at least 44px and is a button with an aria-label naming its row, column and contents. The plan has a text alternative. Instructions are read aloud through TTS from the keys, not baked into the image.
- Never rely on colour alone: use a thick border and an icon on the correct cell.

## Acceptance
- No prompt contains the answer word for the cell it asks about when the plan is visible.
- At least 20 distinct seeded items per level, with the ladder, and en/fr parity tests pass.
- Misconception feedback tests cover mirror, top/bottom and corner/edge.
- Reduced-motion and 44px targets verified. The bank keeps no G2 items.
- Validate with scripts/validate.ps1 (-Repo all).

## Repos touched
app (RoomPlanScene, engine registration, i18n), subjects/mathematics (syllabus-content-g1 plugin and bank replacement, locales), specs (spec note, update the sweep table).
