# Brief: preschool-neighbour-houses (grade P)

Decision: REDESIGN. Refs: PK.NUM.8 (covered, "after" only at L1; "before" is extra, at L2-L3).

## Current state
- Plugin: createFillInBlankPlugin, competency preschoolBeforeAfterCompetency (mathematics.P.7).
- Bank: subjects/mathematics/packages/syllabus-content-p/src/banks/beforeAfter.ts (buildNeighbourHousesBank).
- Levels: L1 after, houses 1-5 (5 items). L2 before/after alternating by parity, 1-9 (9). L3 before/after by %3, up to 10 (10). About 24 items, answers 2-10. No seeded randomness.
- The prompt is baked emoji text ("🏠3 ➡️ ___" plus a sentence) and the child types a number into a blank. Reading and typing, not doing.
- No distractors (free typing), so no misconception feedback. The en and fr strings are baked into the bank.
- Siblings: preschool-what-comes-next is patterns, not number order. Nothing else covers before/after on a number line.

## Objective
Child places the missing number on a street of numbered houses by tapping or dragging a number tile, and sees why it belongs there.

## Target experience
- Reuse an existing scene in app/apps/web/src/activity-engine/scenes/ (sequence or number-line type) before adding any. Draw a row of 3 houses with doors, with one dashed empty house.
- Child picks the number tile from 3-4 large tiles (>=64px) and drops it on the empty house, or taps the tile then the house. Typing is removed.
- Ladder: L1 empty house after, 1-5, 3 tiles. L2 empty house before or after, 1-9. L3 gap in the middle of three houses (n-1, ?, n+1) and a start at 0 to 10. Seed each item and generate it from the range, so there are no duplicates.
- Question text is one short line: "Which house is missing?" / "Quelle maison manque ?". Read it aloud with TTS.

## Misconception feedback
- Chose the shown number (repeat): "That house is already here." Highlight the existing house.
- Chose number +/-2 (skipped one): count along the street, one house at a time, with a hop on each house.
- Chose the opposite neighbour (before/after confused): arrow animates in the correct direction, "Before is back, after is ahead."
- Correct: the house lights up and the street is counted aloud once.

## String keys (en + fr, no baked text)
- neighbour.prompt.missing
- neighbour.prompt.before
- neighbour.prompt.after
- neighbour.slotLabel (aria: empty house, number missing)
- neighbour.houseLabel (aria: "house {n}")
- neighbour.tileLabel (aria: "number {n}, choice")
- neighbour.hintAlreadyHere
- neighbour.hintCountAlong
- neighbour.hintDirection
- neighbour.correct
- French runs about 30% longer; allow wrapping.

## Reduced motion / a11y
- Under prefers-reduced-motion, no hop or drag arc. The tile appears in the house and the count highlights each house in turn without motion.
- Screen reader reads the street ("house 3, house 4, empty house, ...").
- Tap path required and there must be no drag-only step. Do not rely on colour alone, and house numbers are always shown.

## Acceptance
- No emoji row or sentence inside the prompt string. The street renders as a scene.
- Every wrong answer gives a specific hint.
- L1-L3 ranges are kept, the seeded variety is greater than 24, and bank tests pass (answer is not in the distractor list, no duplicates).
- en and fr keys are complete and the i18n check passes.
- Target size (>=44px) and reduced-motion checks pass.

## Repos touched
- subjects/mathematics (beforeAfter.ts, content.ts, template swap to scene or multiple choice, string files)
- app (scene rendering and feedback, only if no existing scene fits)
- specs (this brief)
