# Brief: syllabus-g2-counts-faces-edges-vertices-of-3d-shapes (G2.GEO.2) - REDESIGN

Decision: REDESIGN. An 8-item text quiz with a typed number. It should become tap-to-count on a drawn solid.

## Current state
- `countsFacesEdgesVerticesOf3dShapes` in `subjects/mathematics/packages/syllabus-content-g2/src/content.ts:2539` uses `createNumericAnswerPlugin` with 8 inline items. There is no generator and no levels.
- Solids are cuboid, cube, square pyramid and triangular prism. Answers: faces 6 and 5, vertices 8, edges 12 and 9, triangular faces 4, rectangular faces 3.
- The child reads "How many edges does a cube have?" and types a number. No solid is drawn, and there is no feedback.
- Items tagged grade 1 sit in a G2 plugin. There are no cylinder, cone or sphere items, and no "name the 2D faces" items.
- Competency mathematics.G2.47. No sibling activity covers face, edge or vertex counting. G1 naming and G4 prisms/pyramids are different rows.
- Coverage: THIN (G2.GEO.2 partial: counts for 4 solids only, the 2D-face naming row is half covered, and the answers are memorised).

## Objective
Child counts the faces, edges and vertices of cube, cuboid, prisms and pyramids, and names the 2D shapes on the faces. The child does this by touching the parts of a drawn solid.

## Target experience
- Template: a new "tap-the-parts" scene on a drawn solid. It reuses the `CountersScene` and `CountPathScene` counting idiom, so each tap marks a part and the count goes up. If the engine cannot host it, build it as a new scene type under `app/apps/web/src/activity-engine/scenes/`.
- Solids are drawn as SVG with shaded faces (no emoji). Child taps each face, edge or vertex. Each tap highlights the part and says the running count. Then the child confirms the total with a number pad of 3 to 4 big buttons.
- L1: faces of a cube or cuboid (6), with the faces lit as they are tapped. L2: vertices (corners) of cube, cuboid and pyramid. L3: edges of cube, cuboid, pyramid and prism. L4: "Which 2D shape is this face?" (square, rectangle, triangle) and cylinder, cone and sphere ("0 vertices, 1 curved face").
- A seeded generator picks the solid, the part (face, edge or vertex) and its colour. Target at least 24 distinct items. Range stays within 4 to 12, plus 0 to 2 for curved solids.

## Misconception feedback
- Edges counted as faces or corners: "An edge is where 2 faces meet." Flash the edge, and the faces beside it.
- Hidden back faces and edges missed: rotate the solid slowly, or show a see-through view.
- Cube taken for 6 edges: count the top 4, the bottom 4 and the 4 upright edges.
- Pyramid answered as 4 faces: "The base is a face too."
- Correct answer: say "6 square faces".

## String keys (en and fr, both mandatory; fr about 30% longer)
- `math.geo.parts.prompt.{faces|edges|vertices}`, `.prompt.tapAll`, `.prompt.howMany`, `.prompt.whichFace`
- `math.geo.parts.solid.{cube|cuboid|squarePyramid|triPrism|cylinder|cone|sphere}`
- `math.geo.parts.part.{face|edge|vertex}`
- `math.geo.parts.fb.correct`, `.fb.edgeIsFace`, `.fb.baseIsFace`, `.fb.hiddenParts`, `.fb.curved`
- `math.geo.parts.a11y.solid.{solid}` and `.a11y.part` (screen-reader labels such as "face 3 of 6")

## Reduced motion / a11y
- Rotation and flash animations fall back to a static see-through drawing with numbered parts.
- Touch targets for parts are at least 44px (add invisible hit areas). The number pad buttons are 64px.
- Prompts of 6 words or fewer, with EN and FR audio and a replay button.
- Highlights must not rely on colour alone (add numbers and a thicker outline).

## Acceptance
- At least 24 distinct seeded items across 4 levels. No bare text-and-type items at L1 to L3.
- Unit tests check every answer against the solid's real counts, and that the generator is deterministic for a seed.
- en and fr keys are complete and fr fits at 360px.
- The coverage test in `syllabus-content-g2` passes.

## Repos touched
- subjects/mathematics (generator, bank, i18n keys)
- app (new scene or SVG solids in `activity-engine/scenes`)
- specs (tracker row)
