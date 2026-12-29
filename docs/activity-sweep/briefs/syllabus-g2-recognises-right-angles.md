# Brief: syllabus-g2-recognises-right-angles (G2, ref G2.GEO.7)

Decision: REDESIGN

## Current state
- createTrueFalsePlugin, 6 static text statements (3 G1, 3 G2) in syllabus-content-g2/src/content.ts:2716.
- Child reads a sentence and taps True/False. No shape, no angle, no manipulation. Not seeded/generated.
- Reference row G2.GEO.7 (recognise right angles with a set square / paper template) is only verbally touched.
- Sibling G3 identifies-right-angles / relates-turns are different grade, not covering this.
- Misconception "smaller than a square corner" is a text trick, not a visual one.

## Objective
Child recognises right angles ("square corners") in drawn shapes and objects by testing with a paper-corner template.

## Target experience
- New scene type `AngleCornerScene` (no existing scene fits; reuse the engine scene contract, as with CountersScene/PickGroupScene).
- Interaction A (ladder 1): drag a "paper corner" template onto a highlighted corner of a shape; it snaps and glows green if it fits (right), shows a gap/overlap if not. Child then taps Square corner / Not square.
- Interaction B (ladder 2): PickGroup-style, tap all corners that are right angles in a shape (rectangle, triangle, L-shape, door, book, clock hands).
- Interaction C (ladder 3): sort 6 shapes/objects into "has a right angle" / "no right angle", angles slightly off (80 and 100 degrees, obtuse and acute).
- Ladder: L1 square/rectangle vs clearly acute triangle; L2 mixed polygons, tilted orientation; L3 near-90 angles, count right angles in a shape (0-4), everyday objects.
- Seeded generator: shape, rotation, angle in {60,75,90,105,120}, 3-4 corners per item; at least 30 distinct items.

## Misconception feedback
- Tilted rectangle is not right: after wrong answer, rotate shape upright with template shown.
- Acute/obtuse: show template with visible gap or overlap, short line "Too narrow" / "Too wide".
- "All triangles": show right triangle and other triangle side by side.

## Strings (en + fr, keys only, short)
act.rightAngles.prompt.test, .prompt.tapAll, .prompt.sort, .btn.square, .btn.notSquare, .bin.has, .bin.hasNot, .fb.fits, .fb.tooNarrow, .fb.tooWide, .fb.tiltStillRight, .a11y.template, .a11y.corner, .a11y.shape (with params for corner count and orientation). French ~30% longer: allow wrapping, no baked text in SVG.

## Reduced motion / a11y
- Snap and glow become instant state change plus icon (check / gap marker); no rotation animation, show end state.
- Targets >=44px; corners have large hit circles; keyboard: arrow to move template, Enter to place; aria-labels describe corner and result.
- Do not rely on colour alone: use check mark and gap hatch.

## Acceptance
- No text-only statement items remain; each item shows a shape.
- >=30 distinct seeded items across 3 levels; both locales tested.
- Wrong answers show a visual explanation.
- Unit tests for generator and scene; coverage gate passes.

## Repos touched
- app (scene + engine registration), subjects/mathematics (plugin, generator, locale keys), specs (spec note).
