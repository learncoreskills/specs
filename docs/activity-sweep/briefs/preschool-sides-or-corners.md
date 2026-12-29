# preschool-sides-or-corners (grade P, K.GEO.3 via mathematics.P.61)

Decision: REDESIGN

## Current state
- createMultipleChoicePlugin, bank `syllabus-content-p/src/banks/sidesCorners.ts` (`buildSidesOrCornersBank`).
- Prompt text: "<glyph> has N. Is that its sides or its corners?" with 2 text options (Sides / Corners).
- L1 triangle/square/rectangle, L2 + pentagon/hexagon, L3 + circle. About 28 raw items, fewer after dedupe.
- Real defect: for every polygon sides == corners, so the question has no single correct answer. The square prompt "has 4" is built twice with opposite answers. The circle (0/0) is the same. Answer is a coin flip.
- Reading-and-picking quiz, emoji glyph as the only visual, no teaching feedback. Preschoolers cannot read "sides" or "corners".
- Sibling `preschool-count-the-sides` only counts sides (numeric). Corners and straight-vs-curved are covered by nothing.

## Objective
Child tells a side (straight edge) from a corner (point) by touching them, and tells straight edges from curved ones (K.GEO.3).

## Target experience
- New scene `shape-trace` (reuse the PickGroupScene tap pattern; 44px+ targets). A big shape is drawn in SVG.
- Ask is spoken and icon-led: "Tap every corner" (round dots appear on tap) or "Tap every side" (the edge lights up).
- Each correct tap marks the part and counts aloud; a "Done" star appears once all parts are found.
- Ladder:
  - L1 triangle and square: tap corners only.
  - L2 also rectangle, pentagon, hexagon: alternate sides and corners.
  - L3 circle and half-circle: "Is there a corner? Is the edge straight or curved?" Child taps straight or curved edges, and the circle has no corners.
- Seeded variants: shape, orientation (rotated), colour, side-or-corner ask. At least 24 distinct items.

## Misconception feedback
- Tapping the middle of a shape for a corner: the nearest corner pulses and "Corners are the pointy bits."
- Tapping a corner for a side: the edge between two corners glows, "A side is the straight line between corners."
- Circle: "No corners, it is all curved" with a slow trace animation.
- Wrong taps never lose points. After two misses, a hint highlights the target part.

## Strings (en + fr, keys only, short)
- sidesCorners.tapCorners, sidesCorners.tapSides, sidesCorners.tapStraight, sidesCorners.tapCurved
- sidesCorners.done, sidesCorners.cornerHint, sidesCorners.sideHint, sidesCorners.circleNoCorners
- sidesCorners.shape.{triangle,square,rectangle,pentagon,hexagon,circle,halfCircle}
- sidesCorners.aria.shape (shape name and "N sides, N corners"), sidesCorners.aria.partTapped
- French runs about 30% longer, so wrap and test the layout.

## Reduced motion and a11y
- Pulse and glow become a static thick outline and a count badge when prefers-reduced-motion is set.
- Each part is a focusable button with an aria-label ("corner 2 of 3"). Spoken prompt through TTS in both languages.
- Do not rely on colour alone: use dots for corners and thick lines for sides.

## Acceptance
- Every item has exactly one correct answer set. A test asserts no prompt maps to contradictory answers.
- All three levels are reachable and seeded variants are distinct. All strings exist in en and fr.
- The tap targets are at least 44px. The reduced-motion test passes. Plugin id and competency unchanged.

## Repos touched
- app (scene and engine registration), subjects/mathematics (bank, plugin, tests, i18n), specs (spec note).
