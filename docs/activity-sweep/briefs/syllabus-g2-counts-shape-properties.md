# syllabus-g2-counts-shape-properties — REDESIGN

Decision: REDESIGN (text numeric quiz -> tap-the-parts shape scene). Refs: G2.GEO.1, G2.GEO.2 (GEO.3 sort = sibling/NEW candidate, not here).

## Current state
- content.ts:437 createNumericAnswerPlugin, bank of 2 fixed items (G1 "sides of a hexagon"=6, G2 "faces of a cube"=6).
- No seeding, no variety, no visual, no distractor logic, no scene. Child reads text and types/picks a number.
- Covers: GEO.1 sides only (one shape); GEO.2 faces only (one shape). Vertices, edges, named 2D faces uncovered. Verdict THIN.

## Objective
Child counts sides/vertices of 2D shapes (triangle, quadrilateral, pentagon, hexagon, octagon) and faces/edges/vertices of 3D shapes (cube, prism, pyramid, cylinder, cone, sphere) by touching each part.

## Target experience
- Scene: reuse CountersScene / CountPathScene pattern (touch-once, mark each counted part) with a shape drawing; add a new "ShapePartsScene" only if tapping SVG edges/corners cannot be done with existing scenes.
- Interaction: shape shown; prompt icon says "sides", "corners" or "faces". Child taps each part, it lights up and a running count shows; then picks the total from a number row.
- Ladder: L1 2D sides (3,4,5,6); L2 2D vertices + octagon; L3 3D faces (cube, pyramid, prism, cylinder); L4 edges and vertices of 3D; L5 "which 2D shape is a face of this solid".
- Seeded variants: shape x property x orientation/colour; >= 30 distinct items, no immediate repeats.

## Misconception feedback
- Counts a corner twice or skips the start: highlight the start part, replay count with pulse.
- Confuses sides with corners (same number in 2D): show both marked in two colours.
- Counts only visible faces of a 3D shape: rotate shape / show hidden faces dashed.
- Curved solids: cylinder/cone "faces" are flat or curved; show flat face highlighted.
- Distractors: n-1, n+1, number of the other property (edges for faces).

## String keys (en + fr, short; fr ~30% longer)
shape.count.prompt.sides / .corners / .faces / .edges
shape.name.triangle|square|rectangle|pentagon|hexagon|octagon|cube|prism|pyramid|cylinder|cone|sphere
shape.count.hint.recount, shape.count.hint.cornersVsSides, shape.count.hint.hiddenFaces
shape.count.correct, shape.count.aria.part ("{n} counted"), shape.count.aria.scene

## Reduced motion / a11y
- Replace pulse/rotate with static colour + outline change and numbered badges; 3D shown as fixed views plus a "back view" toggle.
- Each part is a >=44px target (enlarged invisible hit area); aria-label per part with name and counted state; aria-live count; colour not the only cue (numbers on parts).

## Acceptance
- >=30 seeded items across 5 levels, en+fr keys complete, no baked text in SVG.
- Counting is by touch; total is chosen after counting; wrong answers trigger the matching hint.
- Tests for generator (distinct, in range, correct totals per shape table) and scene a11y.

## Repos touched
- mathematics (syllabus-content-g2 content.ts/index.ts, bank, i18n), app (activity-engine scene), specs (spec note).
