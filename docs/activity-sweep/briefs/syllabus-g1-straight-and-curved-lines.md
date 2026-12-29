# syllabus-g1-straight-and-curved-lines — brief

Decision: REDESIGN. Ref G1.GEO.6 (frameworkSkillId mathematics.G1.45). Coverage PARTIAL.

## Current state
- createMultipleChoicePlugin, static text bank in syllabus-content-g1/src/content.ts:4361 (about 10 items, 4 G1 and 6 G2). No seeded generation.
- Child reads a sentence and picks one of 3 text buttons. No visual, no drawing.
- Covered: telling straight from curved (by words only). Uncovered: seeing lines, and drawing a straight line between two points with a ruler.
- Distractors are weak ("Neither", "Both", "A sponge"). The G2 items are off-grade ("How many straight sides does a circle have").

## Objective
Child sorts and traces real lines in a picture, and joins two dots with a straight ruler line.

## Target experience
- Mode A, sort: 4-6 drawn paths (SVG, e.g. road, rope, rainbow, ruler edge, wave) appear. Child taps or drags each onto a "straight" or "curved" bin. Ladder: obvious (1 straight vs 1 curved), then mixed 4 items, then near-straight gentle curves and zigzags (a zigzag is straight segments).
- Mode B, ruler: two dots on a grid. Child drags a ruler from dot to dot. It snaps if both ends are within tolerance, otherwise the line wobbles and invites a retry. Ladder: horizontal, vertical, diagonal, longer distance.
- Reuse the existing scene types first (PickGroupScene for the sort, CountPathScene or a new small LineDrawScene if the ruler needs one). Seed the path shapes and dot positions so items are distinct.
- Show 1-2 short prompts only, with a speaker button to read them aloud.

## Misconception feedback
- Zigzag called curved: "Look, every part is straight, it only turns at corners."
- Wavy line called straight: animate a finger tracing the bends.
- Ruler line that bends or misses a dot: show the dot-to-dot target.

## String keys (en + fr, no baked text in SVG)
lines.prompt.sortStraightCurved, lines.bin.straight, lines.bin.curved, lines.prompt.joinDots, lines.feedback.correct, lines.feedback.zigzag, lines.feedback.wavy, lines.feedback.missedDot, lines.hint.traceFinger, lines.object.road, lines.object.rope, lines.object.rainbow, lines.object.rulerEdge, lines.object.wave, lines.object.zigzag (alt labels). French runs about 30% longer, so bins need wrapping room.

## Reduced motion and a11y
- Under prefers-reduced-motion, replace the wobble and finger-trace with a static highlight.
- All targets are at least 44px. Each path has an aria-label from the object keys. Sorting also works by tap, not only drag. Keyboard: arrow keys move the ruler end, Enter confirms.

## Acceptance
- Seeded generator gives at least 20 distinct items across 3 levels. Both modes appear.
- G2 text items are removed or moved to a G2 plugin.
- en/fr parity test passes. Unit tests cover the snap tolerance and the zigzag classification.
- Validate passes (scripts/validate.ps1).

## Repos touched
subjects/mathematics (syllabus-content-g1 content and index), app (activity-engine scene and locale files).
