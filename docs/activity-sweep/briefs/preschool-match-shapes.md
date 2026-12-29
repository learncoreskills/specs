# Brief: preschool-match-shapes (PK.GEO.2, mathematics.P.17)

Decision: REDESIGN (reading-and-picking text quiz -> drag/drop matching + inset puzzle scene)

## Current state
- Plugin built by createMultipleChoicePlugin; bank buildMatchShapesBank in
  subjects/mathematics/packages/syllabus-content-p/src/banks/geometryMore.ts:70.
- About 18 items: L1 six "find the identical emoji" (target + 2 distractors), L2 six "same shape,
  other colour" (circle target vs square/triangle), L3 six "puzzle holes" shown as emoji strings
  (3-5 pieces) with swapped-piece distractors.
- Only circle/square/triangle, only colour varies. No size or orientation variation, no rectangle.
- Child reads a sentence ("Puzzle holes: ...") and taps a button holding an emoji string. L3 is not
  a puzzle at all. No scene, no teaching feedback, no real fit check.

## Objective
Child matches a shape to an identical one regardless of colour, size and orientation, and completes
3-5-piece inset puzzles by dragging/tapping pieces into matching outlines (PK.GEO.2 fully).

## Target experience
- New scene type "shape-match" in app/apps/web/src/activity-engine/scenes/ (reuse the drag/tap-once
  pattern from spec 050; tap-piece then tap-slot as the no-drag fallback). SVG shapes, not emoji.
- L1: one target shape on a shelf, 2 choices, identical colour and size; drag the twin onto it.
- L2: same shape, different colour and/or size; distractors are other shapes in the target colour
  (colour-trap).
- L3: inset puzzle, 3 then 4 then 5 silhouettes (include rectangle at 5); drag each piece into its
  hole; pieces snap when right, wobble back when wrong. Orientation rotated at 5.
- Ladder L1 identical -> L2 colour/size varies -> L3 3-piece puzzle -> L4 4-5 pieces, rotated.
- Seeded variants: shape set, colour palette, size, rotation, piece order. At least 24 distinct seeds.
- Max 1 short spoken/written prompt ("Find the twin").

## Misconception feedback
- Matches by colour: "Same colour, different shape. Look at the corners."
- Matches by size: "Big or small, a circle is still a circle."
- Rotated shape rejected: "Turn it around, it is still the same shape." (piece rotates to show).
- Puzzle wrong hole: piece slides back, correct hole outline pulses once.

## i18n keys (en + fr, no baked text)
geo.match.prompt.twin, geo.match.prompt.sameShape, geo.match.prompt.puzzle,
geo.match.shape.circle|square|triangle|rectangle, geo.match.fb.correct, geo.match.fb.colourTrap,
geo.match.fb.sizeTrap, geo.match.fb.turned, geo.match.fb.wrongHole, geo.match.aria.piece,
geo.match.aria.slot, geo.match.aria.done. French about 30% longer; keep to under 6 words.

## Reduced motion / a11y
- prefers-reduced-motion: snap and wobble replaced by instant placement plus colour/outline flash.
- Targets >= 44px (pieces >= 64px); tap-select then tap-slot alternative to dragging.
- aria-label per piece and slot (shape name, colour); live region announces fit/no-fit.

## Acceptance
- Plugin renders the scene, no emoji-string answers; L1-L4 reachable; all strings in en+fr.
- Reference coverage test P.17 still passes; unit tests for generator (distinct seeds, distractor logic).
- Scene tested with keyboard and reduced motion; validate.ps1 ALL PASS.

## Repos touched
- subjects/mathematics (syllabus-content-p bank/plugin + i18n), app (activity-engine scene), specs (docs).
