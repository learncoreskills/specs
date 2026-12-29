# Brief: syllabus-g1-matches-3d-shapes-to-objects (G1.GEO.2) - REDESIGN

Decision: REDESIGN. A text quiz "A ball is shaped like which 3D shape?" that should become a picture-matching activity.

## Current state
- `matches3dShapesToObjects` in `subjects/mathematics/packages/syllabus-content-g1/src/content.ts:4002` uses `createMultipleChoicePlugin` with a fixed inline bank of about 8 items. There is no generator and no levels.
- 4 items are grade 1 (ball, dice, tin, ice-cream cone). 4 are grade 2 (cereal box, pyramid tomb, party hat, orange).
- The child reads a sentence and picks a word. No object or solid is drawn, and there is no teaching feedback.
- Options are always 3 words and the correct index is always 0. Check that the engine shuffles them.
- The prompt "A dice" is grammatically wrong in en. Use "die" or "dice" correctly.
- Competency `math.geometry.matches-3d-shapes-to-objects` has frameworkSkillId mathematics.G1.41. It maps to G1.GEO.2 "Names cube, cuboid, sphere, cylinder, cone, pyramid and matches them to everyday objects."
- Coverage: sphere, cube, cylinder and cone are covered. Cuboid and pyramid are only in grade-2 items. Sibling `syllabus-g1-names-2d-3d-shapes` (also being redesigned) owns naming. Verdict: THIN.

## Objective
Child matches everyday objects to their solid (cube, cuboid, sphere, cylinder, cone, pyramid). Child also finds objects in a room that have a given shape.

## Target experience
- Reuse the shape-tile choice flow from `names-2d-3d-shapes`. Use the shared SVG solid and object tiles. Use no emoji. No new scene type. A shape-sort scene is optional later.
- L1: one SVG object is shown (ball, die, tin, ice-cream cone). Tap 1 of 3 solid pictures (sphere, cube, cylinder). Pictures only.
- L2: add cuboid (box, book) and pyramid (tent, roof). Each solid picture has a word, and audio reads it on tap.
- L3: reverse direction. Hear "Find a cylinder" and tap 1 of 3 objects.
- L4: "Which one is NOT a sphere?" or tap all objects with a given shape in a scene of 6. The cuboid vs cube and cone vs pyramid distractors appear here.
- The seeded generator picks object, distractor solids and position. Target at least 30 distinct items. Use at least 3 objects per solid.
- Ladder: pictures first, then words. Drop the grade-2 gating, or keep the bank to what G1 covers.

## Misconception feedback
- Cube picked for a cuboid (box, book): "A cuboid is a long box. A cube has all sides the same." Show a side-by-side comparison.
- Cone picked for a pyramid: "A pyramid has a flat square bottom and triangle sides."
- Cylinder picked for a cone: "A cone has a point on top."
- Correct answer: say the property ("It rolls, no flat faces", "2 flat circles").

## String keys (en and fr, both mandatory; fr about 30% longer)
- `math.geo.match3d.prompt.whichSolid`, `.prompt.findObject.{sphere|cube|cuboid|cylinder|cone|pyramid}`, `.prompt.notShape`
- `math.geo.match3d.object.{ball|die|tin|iceCreamCone|box|book|tent|partyHat|orange|tomb}`
- `math.geo.match3d.solid.{sphere|cube|cuboid|cylinder|cone|pyramid}`
- `math.geo.match3d.fb.correct.{solid}`, `.fb.cubeCuboid`, `.fb.conePyramid`, `.fb.cylinderCone`
- `math.geo.match3d.a11y.object.{id}` and `.a11y.solid.{id}` (screen-reader labels)

## Reduced motion / a11y
- The comparison animation and any rolling hint fall back to a static side-by-side picture with a caption.
- Tiles are at least 64px, with 44px+ targets. Each tile has an aria-label.
- Prompts of 6 words or fewer, with EN and FR audio and a replay button.
- Do not rely on colour alone to tell solids apart. Use shading and a word label.

## Acceptance
- The bank has at least 30 distinct seeded items across 4 levels, and no text-only choices at L1.
- Every distractor is a plausible misconception. Unit tests check each item has a correct answer and distinct options.
- en and fr keys are complete and fr strings fit at 360px width.
- The coverage test in `syllabus-content-g1` passes.

## Repos touched
- subjects/mathematics (bank, generator, i18n keys)
- app (object and solid SVG tiles, shared with names-2d-3d-shapes)
- specs (tracker row)
