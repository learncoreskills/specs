# Group 27 (g5) briefs

Common: all six have a 2-item bank (one per level), no seeded variety, text-only prompts, no feedback. Every string needs en+fr keys (FR ~30% longer). Reduced motion: no animation required; snap/instant state changes. Targets >=44px; every scene gets an aria-label key.

## syllabus-g5-names-parts-of-circle (G5.GEO.3) REDESIGN
- Objective: label centre, radius, diameter, circumference on a drawn circle; use d = 2r.
- Reuse: existing label/drag-to-target scene (check activity-engine/scenes) with an SVG circle; else MultipleChoice with a highlighted segment.
- Ladder: L1 tap the highlighted part and pick its name; L2 drag 4 labels onto circle; L3 given r or d (seeded 2-30), tap/enter the other.
- Feedback: radius picked for diameter -> show the diameter line split in two radii; "d = 2 x r".
- Keys: circle.part.centre/radius/diameter/circumference, circle.hint.dEqualsTwoR, circle.aria.scene, circle.prompt.tapPart.
- a11y: parts reachable by keyboard; names read by label.

## syllabus-g5-identifies-net-of-cube-solids (G5.GEO.5) REDESIGN
- Objective: decide which flat nets fold into a cube/prism/pyramid.
- Reuse: image-choice scene showing 3 SVG nets; add a fold preview on tap.
- Ladder: L1 cube vs not (cross, T, line of 6); L2 prisms/pyramids from face counts; L3 cuboid/net matching.
- Feedback: for a wrong net show two faces overlapping when folded; "6 squares is not enough, the layout matters".
- Keys: net.prompt.foldsInto, net.solid.cube/triPrism/squarePyramid, net.hint.overlap, net.aria.net.
- a11y: each net gets a text description key.

## syllabus-g5-plots-coordinates-all-four-quadrants (G5.POS.2) REDESIGN
- Objective: plot and read points on a four-quadrant grid (not just name the quadrant).
- Reuse: coordinate-grid scene with tap-to-place point; pick-the-quadrant is L1 only.
- Ladder: L1 quadrant of a seeded point; L2 tap point (x,y); L3 read coordinates of a shown dot; L4 points on axes. Range -10..10.
- Feedback: sign swap (x,y reversed) -> animate x first then y; negative-sign hints per quadrant.
- Keys: coord.prompt.plot, coord.prompt.read, coord.quadrant.tl/tr/bl/br, coord.hint.xThenY, coord.aria.grid.
- a11y: arrow-key cursor on grid, announce coordinates.

## syllabus-g5-rotates-shape-about-point (G5.POS.4) REDESIGN
- Objective: perform and recognise 90/180 rotations about a point.
- Reuse: grid scene with a shape and a turn-pivot; child taps a rotate button or chooses the image after rotation.
- Ladder: L1 180 turn on a grid; L2 90 clockwise/anticlockwise; L3 describe the turn from before/after.
- Feedback: reflection chosen -> show the shape's orientation vs a turn; clockwise/anticlockwise mixup -> show a clock arrow.
- Keys: rotate.prompt.turn, rotate.dir.cw/ccw, rotate.angle.90/180, rotate.hint.notReflect, rotate.aria.scene.
- a11y: instant swap under reduced motion, no tween.

## syllabus-g5-uses-scale-on-plan-or-map (G5.POS.5) TWEAK
- Right format (NumericAnswer), but only 2 fixed items, scale 1 cm:100 m only, text-only.
- Objective: seeded scales (1:50 m, 1:100 m, 1 cm:2 km), measured distances 1-20 cm, both directions; add a ruler/map picture where possible.
- Distractors/feedback: dividing instead of multiplying -> "each cm is 100 m, so 4 cm is 4 x 100".
- Keys: scale.prompt.mapToReal, scale.prompt.realToMap, scale.hint.eachCm, scale.aria.map.

## syllabus-g5-calculates-mean (G5.DAT.1) TWEAK
- Right format, but only 2 fixed data sets; the "when is it useful" half of the row is uncovered here.
- Objective: seeded sets of 3-8 values with whole-number means; L3 missing-value mean; show data as stacks that level out.
- Feedback: sum entered without dividing -> "share equally: sum / count"; median picked -> hint.
- Keys: mean.prompt.find, mean.prompt.missing, mean.hint.shareEqually, mean.aria.data.
