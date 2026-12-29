# Brief: syllabus-g2-draws-shapes-with-given-attributes (G2, ref G2.GEO.4)

**Decision: REDESIGN** (text quiz, child never draws).

## Current state
- createMultipleChoicePlugin, 6 hand-written items (3 at G1, 3 at G2), 3 text options each, no scene, no seeds.
- Items are "name the shape from N sides" (triangle, pentagon, square, hexagon, octagon, rectangle). This is G2.GEO.1 naming, not drawing.
- Reference row G2.GEO.4 (draw a shape with given attributes on a grid) is UNCOVERED. Siblings (names shapes, counts faces) do not draw.
- Distractors are arbitrary names, no misconception logic. EN/FR prompts baked as text, long for G2.

## Objective
Child builds a shape on a dot grid by tapping dots to join them, meeting a given attribute (N sides, equal sides, square corners).

## Target experience
- New engine scene type `DotGridDrawScene` (no existing scene fits; closest reference is CountPathScene for tap-sequencing). Propose to the app repo.
- Interaction: tap dot to dot to draw segments, tap the first dot to close. Undo button. Check button, or auto-check on close.
- Ladder (seeded, parametric):
  1. Draw a triangle / 4-sided shape on a 5x5 grid (goal shown as icon plus number).
  2. Draw a shape with 5 sides, 6 sides.
  3. Draw a square / rectangle (4 square corners; equal or unequal sides).
  4. Draw a shape with 4 sides and 4 square corners but sides not all equal; 8 sides at top level.
- Variants: seeded grid size (5x5 to 7x7), target N sides, pre-placed start dot. Validator counts sides and checks corners and side lengths, accepts any valid shape (many solutions).
- Optional: ruler overlay at top level, snapping to cm marks.

## Misconception feedback
- Open shape not closed: "Join the last dot back to the start" and the open gap pulses.
- Wrong side count: show counted sides numbered 1..n on the drawing, then "You drew 4 sides, we need 5".
- Rectangle vs square: highlight the equal sides in colour.
- Corners that are not square: show a corner square marker on the right angles only.

## String keys (en + fr required, short)
activity.draws.goal.sides ("Draw a shape with {n} sides" / "Dessine une forme à {n} côtés"), activity.draws.goal.square, activity.draws.goal.rectangle, activity.draws.goal.squareCorners, activity.draws.hint.close, activity.draws.hint.sidesCount, activity.draws.hint.equalSides, activity.draws.hint.corners, activity.draws.undo, activity.draws.check, activity.draws.success, activity.draws.aria.dot, activity.draws.aria.grid, activity.draws.aria.sideCount. Shape-name keys reused from existing shape vocabulary.

## Reduced motion / a11y
- Dots at least 44px hit area (spacing at least 48px). Pulses and drawing animations replaced by static highlight when prefers-reduced-motion.
- Grid has aria label; each dot has aria label with row and column; live region announces "side 3 of 5". Keyboard: arrow keys move focus, Enter joins.

## Acceptance
- Seeded generator yields at least 12 distinct goals across levels; validator accepts any valid drawing.
- No baked text in the bank; en and fr present; passes the lint for missing keys.
- Unit tests for validator (sides, closure, right angles, equality), scene render and reduced-motion test.
- Retire the 6-item MC bank, or keep it as a fallback "name it" warm-up.

## Repos touched
- app (new scene, plugin factory, strings), subjects/mathematics (syllabus-content-g2 content.ts plugin rewrite, i18n), specs (tracking row).
