# Brief: syllabus-g2-describes-polygons-by-sides-and-vertices (G2, ref G2.GEO.1 / mathematics.G2.46)

## Decision
REDESIGN. Text quiz ("How many sides does an octagon have?") with no picture; child reads and types a number.

## Current state
- Plugin built by `createNumericAnswerPlugin` (template-numeric-answer), bank inline at
  subjects/mathematics/packages/syllabus-content-g2/src/content.ts:2490.
- 7 fixed items (G1: triangle, quadrilateral, pentagon sides; G2: octagon sides, hexagon/pentagon/rectangle vertices).
- No seeded variation (picks one of 7 entries), no distractors, presentation `kind: "equation"` holding the English prompt.
- Gaps vs G2.GEO.1: hexagon sides, triangle/quad vertices, octagon vertices, naming a shape from its count, and
  the sides = vertices link are missing or rare. No sibling activity covers this row (G2.GEO.2-8 are other rows).
- Coverage: PARTIAL (counts only, narrow, no visual). Kid rating: flat.

## Objective
Child looks at a drawn polygon (regular and irregular, rotated) and counts its sides or corners by tapping
each one, then names it or answers the count. Understands sides = vertices.

## Target experience
- Scene: reuse the CountPathScene / CountersScene family in app/apps/web/src/activity-engine/scenes/. Add a
  polygon-outline variant (SVG shape, tappable edges and vertex dots) rather than a new scene type if possible.
- Interaction: tap each side (it lights and a running count shows) or tap each corner dot; then pick the
  number tile or the shape name. Tap targets >=44px (vertex dots with larger hit areas).
- Ladder: L1 triangle/square/rectangle, count sides; L2 add pentagon/hexagon, count vertices; L3 octagon,
  irregular and rotated shapes, "which shape has 6 sides and 6 corners?"; L4 name from count.
- Variants: seeded shape type, rotation, regular/irregular, ask sides vs vertices vs name. At least 24 distinct items.
- Distractors: off-by-one (count a side twice or skip the start), sides vs vertices confusion, round shapes
  not polygons.

## Misconception feedback
- Off-by-one: replay the tap-count with a "start here" marker, each side numbered.
- Sides vs corners confusion: highlight corners and sides together, "same number every time".
- Wrong name: show the shape's name label beside its count.

## String keys (en + fr, no baked text)
polygon.prompt.sides, polygon.prompt.vertices, polygon.prompt.name, polygon.shape.triangle,
polygon.shape.quadrilateral, polygon.shape.pentagon, polygon.shape.hexagon, polygon.shape.octagon,
polygon.hint.startHere, polygon.hint.sidesEqualVertices, polygon.feedback.correct, polygon.feedback.tryAgain,
polygon.aria.shape, polygon.aria.side, polygon.aria.vertex, polygon.aria.count.
French is about 30% longer (e.g. "quadrilatère", "sommets"); allow wrapping. Prompts max 6 words for G2.

## Reduced motion and accessibility
- Replace the highlight pulse and count animation with a static colour change and numeral.
- aria-label on the SVG shape ("hexagon, 6 sides") and on each side and vertex ("side 3 of 6").
- Keyboard focus order follows the outline; not colour-only (numbers shown).

## Acceptance
- Seeded determinism test; en and fr keys complete; each ladder level reachable; distractors map to the
  misconceptions; touch targets >=44px; reduced-motion snapshot; mastery signal stays on
  math.geometry.describes-polygons-by-sides-and-vertices.

## Repos touched
app (scene), subjects/mathematics (syllabus-content-g2 plugin and bank, i18n keys), specs (spec update).
