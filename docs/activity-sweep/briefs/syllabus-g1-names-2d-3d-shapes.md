# Brief: syllabus-g1-names-2d-3d-shapes (G1.GEO.1, G1.GEO.2) - REDESIGN

Decision: REDESIGN. A two-item text quiz that should become a picture-based shape-naming activity.

## Current state
- `names2dAnd3dShapes` in `subjects/mathematics/packages/syllabus-content-g1/src/content.ts:648` uses `createMultipleChoicePlugin` with an inline bank of 2 items. There is no generator and no levels.
- Item 1 (grade 1): "Which shape has 3 straight sides?" (Triangle, Circle, Square). Item 2 (grade 2): "Which 3D shape looks like a ball?" (Cube, Sphere, Cylinder).
- The child reads a sentence and picks a word. No shape is drawn, there is no feedback and no variety.
- Covers only triangle, circle, square and sphere. Missing: rectangle, pentagon, hexagon, cube, cuboid, cone, pyramid, and matching shapes to everyday objects.
- Sibling `syllabus-g1-shape-orientation-invariance` covers G1.GEO.3 only, and does not cover naming.
- Competency has frameworkSkillId mathematics.G1.40 and gradeCount 2. Coverage: THIN.

## Objective
Child names common 2D shapes (circle, triangle, square, rectangle, pentagon, hexagon) in any size or orientation. Child names 3D shapes (cube, cuboid, sphere, cylinder, cone, pyramid) and matches them to everyday objects.

## Target experience
- Reuse the shape-tile component and choice template from `preschool-name-shapes`. Use no emoji. Draw 2D shapes as inline SVG and 3D shapes as simple shaded SVG.
- L1: 2D. Hear "Find the triangle" and tap 1 of 3 big shape tiles (circle, triangle, square). Varied rotation and size.
- L2: 2D, with rectangle, pentagon and hexagon added. A shape is shown with 3 picture-plus-word buttons. Audio reads each name on tap.
- L3: 3D. Name the solid (cube, cuboid, sphere, cylinder, cone, pyramid).
- L4: Match the object to its solid (a ball is a sphere, a can is a cylinder, a dice is a cube, a party hat is a cone). Use SVG object pictures.
- The same seeded generator picks shape, rotation, size and colour. Target at least 40 distinct items. Drop the "3 straight sides" reading item, or keep it as a clue at L2.
- No new scene type. Choose from tiles using the existing choice flow. A shape-sort scene is optional later.

## Misconception feedback
- Square picked for a rectangle (or the reverse): "Rectangle: 2 long sides, 2 short sides." Show the sides tracing.
- Cube picked for a cuboid: "A cuboid is a long box." Show a side-by-side comparison.
- Sphere picked for a circle (or the reverse): "A circle is flat. A sphere is a solid ball."
- Pentagon picked for a hexagon: count the sides 1-5 or 1-6.
- Correct answer: say the property ("3 corners", "no flat faces").

## String keys (en and fr, both mandatory; fr about 30% longer)
- `math.geo.names2d3d.prompt.find.{circle|triangle|square|rectangle|pentagon|hexagon|cube|cuboid|sphere|cylinder|cone|pyramid}`
- `math.geo.names2d3d.prompt.whatShape`, `.prompt.whichSolid`, `.prompt.objectIs`
- `math.geo.names2d3d.name.{shape}` (12 shapes)
- `math.geo.names2d3d.object.{ball|can|dice|hat|box|tent}`
- `math.geo.names2d3d.fb.correct.{shape}` and `.fb.squareRect`, `.fb.cubeCuboid`, `.fb.circleSphere`, `.fb.pentHex`
- `math.geo.names2d3d.a11y.tile.{shape}` (screen-reader label, includes colour and size)

## Reduced motion / a11y
- Side-tracing and counting animations fall back to a static outline with side numbers.
- Tiles are at least 64px, with 44px+ targets. Each tile has an aria-label.
- Prompts of 6 words or fewer, with EN and FR audio and a replay button.
- Do not rely on colour alone to tell shapes apart.

## Acceptance
- The bank has at least 40 distinct seeded items across 4 levels, and no text-only choices at L1-L2.
- Every distractor is a plausible misconception. Unit tests check each item has a correct answer and distinct options.
- en and fr keys are complete and fr strings fit at 360px width.
- The coverage test in `syllabus-content-g1` passes. Existing grade-2 gating is kept, or the bank is limited to what G1 covers.

## Repos touched
- subjects/mathematics (bank, generator, i18n keys)
- app (shape and solid SVG tiles only if not already shared)
- specs (tracker row)
