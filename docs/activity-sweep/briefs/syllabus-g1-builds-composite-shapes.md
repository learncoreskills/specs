# Brief: syllabus-g1-builds-composite-shapes (G1.GEO.4) - REDESIGN

Decision: REDESIGN. A text quiz about building shapes where the child never builds anything. It should become a drag-and-snap tangram/pattern-block builder.

## Current state
- `buildsCompositeShapes` in `subjects/mathematics/packages/syllabus-content-g1/src/content.ts:4126` uses `createMultipleChoicePlugin` with an inline bank of 9 text items. There is no generator and no levels.
- 4 items are grade 1 (2 squares -> rectangle; 2 triangles -> square; 2 half-circles -> circle; 2 rectangles -> bigger rectangle). 5 items are grade 2 (6 triangles in a hexagon, 2 cubes -> cuboid, house = 2 shapes, rocket = 4 shapes, 2x2 squares).
- Every item has `correctIndex: 0`, so the correct answer is first unless the factory shuffles. Verify the shuffle.
- Competency `math.geometry.builds-composite-shapes` has frameworkSkillId mathematics.G1.43 and gradeCount 2.
- Reference G1.GEO.4 ("builds composite shapes and new shapes from existing ones, tangrams, block models"): partial. Only the wording is touched. Nothing is composed, and there are no tangrams or block models.
- Siblings (`syllabus-g1-names-2d-3d-shapes`, `shape-orientation-invariance`) do not compose shapes. Coverage: THIN.

## Objective
Child puts shapes together to make a target shape or picture, and says which shapes make a bigger one. 2D first, then simple 3D block models.

## Target experience
- New scene `shape-builder` in `app/apps/web/src/activity-engine/scenes/`. It reuses the touch-once drag and snap flow from spec 050. No existing scene fits.
- L1: Fill a dotted outline (a rectangle or a square) with 2 big pieces. Piece tray at the bottom. Pieces snap on drop, and a tap-to-place fallback is available.
- L2: Fill an outline with 3 to 4 pieces (a house, a boat, a hexagon from triangles). Pieces can rotate with a tap.
- L3: Free build. "Make a rectangle with 2 triangles." Check by the silhouette.
- L4: 3D blocks. Stack cubes to match a picture of a cuboid, counting how many.
- Seeded generator picks the target and the piece set. At least 30 distinct items. Grade-2 items stay gated (house/rocket counting at L4).
- Do not keep the quiz as the main flow. Keep the "how many shapes" items as a follow-up tap-a-number step after a build.

## Misconception feedback
- Gap left between pieces: highlight the gap, "Fill the empty space."
- Overlap: the piece bounces back, "Pieces can touch, not cover."
- Wrong piece for the outline: the piece slides back and the matching edge pulses.
- Triangle pair joined on the short side: show the shape that makes. "Try the long side."
- Correct: "2 squares make 1 rectangle!" with a short pulse.

## String keys (en and fr, both mandatory; fr about 30% longer)
- `math.geo.compose.prompt.fill`, `.prompt.make.{rectangle|square|hexagon|house|boat|rocket}`, `.prompt.howMany`, `.prompt.stack`
- `math.geo.compose.piece.{square|triangle|rectangle|halfCircle|hexagon|cube}`
- `math.geo.compose.fb.correct`, `.fb.gap`, `.fb.overlap`, `.fb.wrongPiece`, `.fb.longSide`
- `math.geo.compose.a11y.piece`, `.a11y.slot`, `.a11y.placed`, `.a11y.rotate`

## Reduced motion / a11y
- Snap and bounce become an instant move with a static highlight.
- Pieces and the rotate button are at least 56px. Each has an aria-label. Offer tap-piece then tap-slot as an alternative to dragging, for keyboard and screen reader.
- Prompts of 6 words or fewer, with EN and FR audio. Do not rely on colour alone to tell pieces apart.

## Acceptance
- Seeded generator gives at least 30 distinct items across 4 levels. The solution is checked by geometry, not by text.
- Unit tests cover snap logic, solvability of each target, and distinct items. Scene component tests cover the tap fallback.
- en and fr keys are complete and fit at 360px.
- The coverage test in `syllabus-content-g1` passes.

## Repos touched
- app (new `shape-builder` scene, piece SVGs)
- subjects/mathematics (generator, bank, i18n keys, plugin change)
- specs (tracker row)
