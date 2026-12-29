# Brief: preschool-is-it-a-rectangle (grade P)

Decision: REDESIGN. Refs: K.GEO.1 (partial), PK.GEO.1 (sibling shape-hunt). Rating now: flat.

## Current state
- Plugin: createTrueFalsePlugin, bank buildIsRectangleBank in syllabus-content-p/src/banks/shapes.ts.
- 24 items (3 levels x 8 true + 8 false = 48 raw, deduped; glyph repeats across levels). Fixed, not seeded.
- Prompt is an emoji glyph plus "Is this a rectangle?" then True/False buttons: read-and-pick.
- Child never sees a real drawn shape; glyphs are emoji (door, phone, card), so size/orientation is not varied.
- False items are easy (circles, stars, triangles); no square-vs-rectangle contrast, so the key misconception is untested.
- No teaching feedback beyond right/wrong.

## Objective
Child decides which shapes are rectangles by sorting/tapping drawn shapes in varied size and orientation (K.GEO.1: name rectangle whatever size/orientation). Square is a near-miss (not a rectangle at PK-K level, per sibling banks: never a square in RECT_TRUE).

## Target experience
- Reuse PickGroupScene (tap every rectangle among 4-6 SVG shapes drawn by the scene, not emoji). Fallback: keep T/F but render one large SVG shape.
- Ladder: L1 rectangle vs circle/triangle (3 shapes, 1 target, wide/tall); L2 add square, 4-5 shapes, tilted and different sizes, 1-2 targets; L3 near-misses (square, trapezoid, rhombus-like, long thin rectangle) 6 shapes, 2-3 targets.
- Seeded generation: shape type, aspect ratio (1.5-3), rotation (0/90 at L1-L2, small tilt at L3), colour (never correlated with answer). Target >=40 distinct seeded items per level.
- Reuse prompt "Tap the rectangles"; audio reads the prompt; no other text.
- Do NOT touch preschool-shape-hunt (single-target naming).

## Misconception feedback
- Tapped square: show a square and rectangle side by side, highlight "4 corners, but all sides the same: a square" (key: feedback.squareNotRect).
- Tapped triangle/circle: count corners (3 / none) animating a dot per corner.
- Missed a tilted/tall rectangle: wiggle it, "still a rectangle, turned around".

## String keys (en + fr, both mandatory; fr ~30% longer)
prompt.tapRectangles, prompt.isRectangle, feedback.correct, feedback.squareNotRect, feedback.triangleCorners, feedback.circleNoCorners, feedback.turnedStillRect, feedback.missedOne, aria.shapeRectangle, aria.shapeSquare, aria.shapeTriangle, aria.shapeCircle, aria.shapeOther, shapes.rectangle, shapes.square (reuse NAMES from shapes.ts).

## Reduced motion / a11y
- Wiggle and corner-dot animations replaced by static highlight plus outline when prefers-reduced-motion.
- Each shape tile >=44px (aim 72px+), aria-label with shape name and "selected" state; keyboard focusable.
- Colour never carries the answer; high-contrast outline.

## Acceptance
- Seeded items vary shape, ratio, rotation; no emoji glyph in prompts.
- Square distractor appears from L2; feedback keys present in en and fr; tests cover bank/generator balance.
- Existing T/F banks test in syllabus-content-p/tests/banks.test.ts updated.

## Repos touched
subjects/mathematics (syllabus-content-p, possibly new shape generator), app (PickGroupScene shape rendering, i18n), specs (this sweep row).
