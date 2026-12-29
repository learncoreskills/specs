# Brief: preschool-count-the-sides (grade p, K.GEO.3 / mathematics.P.61)

Decision: REDESIGN (no NEW rows; corners are covered by sibling preschool-sides-or-corners).

## Current state
- createNumericAnswerPlugin, bank `syllabus-content-p/src/banks/sidesCorners.ts` (`buildCountTheSidesBank`).
- 6 shapes x 2 interchangeable prompts, L1 triangle/square/rectangle, L2 +pentagon/hexagon, L3 +circle (0).
- Prompt is an emoji glyph plus a sentence ("How many sides does this shape have"), then a keypad. Sides are never
  actually marked despite the bank doc comment. Glyphs (hexagon, pentagon, rectangle) render inconsistently.
- Effectively only ~6 distinct items; the two ask phrasings are the same item. No teaching feedback.

## Objective
Child counts sides by touching each straight side of a drawn shape (touch-once counting), then confirms the total.
Also distinguishes straight from curved (circle, oval) per K.GEO.3.

## Target experience
- Scene: new `ShapeSidesScene` in `app/apps/web/src/activity-engine/scenes/` (SVG polygon; reuse CountersScene
  tap-to-count / CountPathScene pattern for the running tally). Each side is a >=44px hit stroke; tapped side turns
  colour, a bead/number pops up 1,2,3 and is spoken. Finish by tapping a number card (TenFrame-style) for the total.
- Ladder: L1 triangle/square/rectangle upright; L2 add pentagon/hexagon and rotated/irregular (non-regular, long vs short
  sides); L3 circle/oval/heart (curved: 0 straight sides) mixed with polygons, plus a "which has 5?" reverse pick.
- Variants: seeded rotation, scale, colour, irregular vertex jitter, so >=30 distinct items.
- Misconception feedback: counting a side twice (side flashes, "this one is already counted"); counting corners
  instead of sides (corner dots pulse then merge into sides: "sides are the straight lines between"); circle answered 1
  ("a circle has no straight sides, trace it: it curves").
- Wrong total: replay the guided one-by-one tally, then retry.

## Strings (en + fr, keys only, no baked text; fr ~30% longer)
shapeSides.prompt.tap, shapeSides.prompt.total, shapeSides.prompt.reverse, shapeSides.fb.alreadyCounted,
shapeSides.fb.corners, shapeSides.fb.curved, shapeSides.fb.retry, shapeSides.fb.correct, shapeSides.aria.shape,
shapeSides.aria.side, shapeSides.aria.counted, shapeSides.shape.{triangle,square,rectangle,pentagon,hexagon,circle,oval}.
Prompt <= 5 words, audio read-aloud.

## Reduced motion / a11y
- No pulse or pop animation under prefers-reduced-motion: use static colour fill plus the number label.
- Each side is a focusable button with aria-label ("side 2 of 5, not counted"); live region announces running count.
- Colour is not the only cue (number badge on counted sides).

## Acceptance
- Child can finish L1 with taps only, no reading; sides tapped in any order, each counts once.
- Seeded generator yields >=30 distinct items across levels; circle appears only in L3.
- Tests for generator, double-tap guard, en/fr key parity; keep existing plugin id and competency id.

## Repos touched
- app (scene + engine registration + i18n), subjects/mathematics (syllabus-content-p bank/plugin, tests),
  specs (spec note).
