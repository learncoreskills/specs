# Brief: syllabus-g1-shape-orientation-invariance (G1)

Decision: REDESIGN. Reference rows: G1.GEO.3 (primary), G1.GEO.1 (orientation part). Coverage PARTIAL.

## Current state
- createMultipleChoicePlugin, content.ts:688. Hand-written bank: 3 G1 items (triangle, square, circle) + G2 items. Static, no seed.
- Child reads a long sentence ("A shape with 4 equal straight sides, tilted so it looks like a diamond") and picks a text button. No shape is ever drawn.
- The orientation lesson is told in words, so the child never sees a rotated shape. Only 3 shapes. No rectangle, pentagon or hexagon. Size and colour are not varied.
- Text is far too long for G1, and the bank has no feedback beyond right/wrong.
- Nothing is lost on coverage: siblings (names-2d-3d-shapes, matches-3d) do not cover "what doesn't matter".

## Objective
The child sorts drawn shapes by a defining property and ignores orientation, size and colour. This covers GEO.3 and the orientation half of GEO.1.

## Target experience
- Reuse the PickGroupScene pattern: a target card ("Find all the triangles") and a tray of 4-6 drawn SVG shapes. The shapes are rotated, resized and recoloured by seed. Tap each shape that matches. Tapped shapes lift and the check button appears.
- If no scene fits shapes, add one scene type, ShapePickScene, with SVG polygon primitives. Check CountersScene and PickGroupScene before building it.
- Ladder:
  1. Triangle vs circle, 0 or 90 degree rotations, one colour.
  2. Triangle, square and circle at any rotation. Include the diamond square.
  3. Rectangle, pentagon and hexagon added. Sizes vary widely.
  4. Near-miss distractors: open shape, 4-sided kite, long thin triangle.
- Variants (seeded): "tap all the X", "which one is the odd one out?", "turn it: is it still a X?" (a slider or button rotates the shape live and the label stays).
- Seeded generator, 3 shapes x rotation x size x colour, so 12+ distinct items per level.

## Misconception feedback
- Diamond is not a square: show the shape rotating back upright, "Same shape, just turned".
- Triangle only counts if it points up: rotate the triangle to a few angles with "still 3 sides".
- Bigger or smaller is a different shape: shrink or grow it, "Size doesn't change it".
- Colour is a cue: the same shape appears in a different colour.
- Hint: count the corners or sides with a trace-along highlight.

## String keys (en + fr, all keys, no baked text)
- activity.shapeOrientation.prompt.tapAll ({shape})
- activity.shapeOrientation.prompt.oddOne
- activity.shapeOrientation.prompt.stillSame ({shape})
- activity.shapeOrientation.shape.{triangle,square,rectangle,circle,pentagon,hexagon}
- activity.shapeOrientation.feedback.{correct,turnedSame,sizeSame,colourSame,countSides}
- activity.shapeOrientation.a11y.shapeLabel ({shape}, {rotation}, {size}) and a11y.trayLabel
- Keep prompts to 6 words or fewer. FR runs about 30% longer, so test the layout.

## Reduced motion and a11y
- Rotation and size animations become an instant before/after swap under prefers-reduced-motion.
- Targets are at least 44px, with 48px preferred and 8px gaps.
- Each shape has an aria-label, e.g. "triangle, turned". Selected state is shown by outline plus a check, not by colour alone.
- Prompts are spoken aloud via TTS. Keyboard: arrow keys move focus and Space toggles.

## Acceptance
- No prompt contains a shape-property sentence. The child never reads more than the target word.
- Each level yields 10+ distinct seeded items. Rotation, size and colour vary, and the correct answer does not depend on them.
- Every misconception above has a dedicated feedback key. en and fr parity is tested.
- The competency id, score inputs and plugin id are unchanged.
- Tests for the generator and the scene; coverage gate passes.

## Repos touched
- subjects/mathematics (syllabus-content-g1 content.ts, i18n)
- app (activity-engine scenes, only if a new scene is needed)
- specs (briefs only)
