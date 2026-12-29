# Brief: syllabus-g2-describes-turns-quarter-half-three-quarter

Decision: REDESIGN (reading-and-picking text quiz -> turn-the-character manipulation). Grade G2. Ref: G2.POS.1 (G1.POS.2 as warm-up rung).

## Current state
- `createMultipleChoicePlugin` with a static 6-item bank (subjects/mathematics/packages/syllabus-content-g2/src/content.ts:2838), 3 items G1, 3 items G2. No seeded generation, no scene.
- Covers quarter / half / full / three-quarter and clockwise/anticlockwise only via 3 compass-text questions. Anticlockwise x1, three-quarter x1, no "turn back to start", no "which turn from A to B".
- Text-only prompts (long, French ~30% longer than the PK-G1 limit), correct option often at the same index, compass words used before the child sees a compass.
- No sibling activity covers G2.POS.1 (G3 compass/right-angle siblings are later grades). Coverage: PARTIAL (thin: 6 items, three-quarter and anticlockwise barely covered). Kid rating: flat.

## Objective
Child describes and performs a turn of 1/4, 1/2, 3/4 (and full) in a stated direction, clockwise or anticlockwise, and names a turn seen between two facings.

## Target experience
- Scene: a character (or arrow) in the centre of a 4-direction picture (house, tree, pond, slide at N/E/S/W). No rotation scene exists in `activity-engine/scenes/`; add one small `TurnScene` (character + drag/tap-to-rotate in 90 degree snaps, curved arrow showing direction) and keep the existing choice/feedback shell.
- Ladder (seeded, shuffled, >=24 distinct items):
  1. Rung 1: "Turn a half turn" - child taps the turn button; character spins; lands facing the pond. Quarter/half/full only.
  2. Rung 2: quarter turn clockwise / anticlockwise from any start, child rotates the character to match.
  3. Rung 3: three-quarter turns (both directions); a three-quarter turn clockwise equals a quarter anticlockwise.
  4. Rung 4 (reverse): character shown before/after; child picks the turn (quarter/half/three-quarter + direction) with icon buttons.
- Large icon buttons >=48px, clock-hand icons for clockwise/anticlockwise (plus a clock-face hint).

## Misconception feedback (teach, do not just mark wrong)
- Clockwise/anticlockwise swapped: replay the spin with a clock-hand overlay "same way as the clock hands".
- Three-quarter taken as one quarter: show 3 steps of 90 degrees counting 1-2-3 on screen.
- Half turn taken as quarter or full: ghost the starting direction and show "back to the opposite side".
- Counting stops at wrong position: after a wrong answer animate the correct turn once.

## String keys (en + fr both required)
turn.prompt.quarter, turn.prompt.half, turn.prompt.threeQuarter, turn.prompt.full, turn.dir.clockwise, turn.dir.anticlockwise, turn.btn.turn, turn.btn.reset, turn.ask.whichTurn, turn.landmark.house/tree/pond/slide, turn.feedback.correct, turn.feedback.cwSwap, turn.feedback.threeQuarter, turn.feedback.half, turn.hint.clock, turn.aria.scene (state facing + landmarks), turn.aria.turnButton.

## Reduced motion / a11y
- prefers-reduced-motion: no spin animation; show start and end facings side by side with a static curved arrow and step markers.
- Screen reader: scene label states facing direction and landmark; button labels include fraction and direction; result announced via live region.
- Keyboard: arrow/enter to rotate in 90 degree steps.

## Acceptance
- Seeded generator, >=24 distinct items across 4 rungs; both directions and all fractions appear.
- Child performs a turn (not only reads) in rungs 1-3.
- en + fr keys complete, no baked text in the scene; French text fits.
- Targets >=44px, reduced-motion fallback, aria labels; unit tests + coverage gate pass (scripts/validate.ps1).

## Repos touched
- subjects/mathematics (syllabus-content-g2 plugin/bank, strings), app (TurnScene + registry), specs (this brief), blog (write-up when shipped).
