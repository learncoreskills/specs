# Brief: syllabus-g2-mass-and-capacity (G2.MEA.4)

Decision: REDESIGN. Coverage THIN, ux flat.

## Current state
- Plugin `syllabus-g2-mass-and-capacity` (content.ts:333, `createNumericAnswerPlugin`), competency `math.measurement.mass-and-capacity` (mathematics.G2.37).
- Bank is 2 fixed items (g1: 300 g, g2: 450 ml). The prompt states the answer ("pointer on 300 g ... what is the mass?"), so it is reading and typing a number already in the text. No visual, no scale reading, no distractors, no seeded variety.
- Covers G2.MEA.4 only nominally: no kg or l, no reading to the nearest labelled division, no choice of unit. Siblings (metric-units-relationships, thermometer) do not cover scale reading.

## Objective
Child reads a kitchen scale (kg/g) and a measuring jug (l/ml) to the nearest labelled division, and picks the right unit.

## Target experience
- Reuse NumberLineScene first (vertical orientation for the jug, or a horizontal ruler bar). If it cannot be styled as a jug/scale, add one small `GaugeScene` (jug fill or dial pointer) in `app/apps/web/src/activity-engine/scenes/`.
- Interaction: touch once. Child drags the water level or pointer to the value, or taps the value on the marked scale. No typed numbers in the main path.
- Ladder (seeded, 12+ distinct items): L1 jug 0-10 with every line labelled (ml and l). L2 labels every 100 ml, 1 l or 500 g, 1 kg. L3 labelled divisions of 50, 100, 250 ml, 500 g. L4 nearest labelled division when the level is between lines. L5 choose the unit (g vs kg, ml vs l) for a pictured object, then read.
- Variants: mass scale, capacity jug, unit-choice card.

## Misconception feedback
- Reading the unit gap as 1 (counts lines rather than the labelled step): show the step highlighted ("each line is 50").
- Picking the next label instead of the nearest: animate a snap to the nearest line.
- g vs kg and ml vs l confusion: show an apple next to the scale ("an apple is about 150 g").
- Wrong answer: show the correct level pulsing once, no text wall.

## String keys (en + fr, no baked text)
activity.massCapacity.prompt.readJug, .readScale, .chooseUnit, .stepHint, .nearestHint, .unit.g, .unit.kg, .unit.ml, .unit.l, .feedback.correct, .feedback.step, .feedback.nearest, .feedback.unit, .aria.jug, .aria.scale, .aria.level. French about 30% longer; keep prompts under 8 words.

## Reduced motion and a11y
- Snap and pulse become an instant highlight when prefers-reduced-motion.
- Targets at least 44px; pointer is keyboard operable (arrow keys step one division).
- aria-label on the scene states the object and the unit, and aria-valuenow reports the current reading.

## Acceptance
- At least 12 distinct seeded items across 5 levels, each ladder step reachable.
- Distractors or snap targets map to the misconceptions above.
- en and fr keys present and tested. Existing numeric plugin tests updated, coverage gate passes.
- Both grades 1 and 2 bank rows replaced (g1 lacks a real G1 row, G1.MEA.3/4 stay with other activities).

## Repos touched
- subjects/mathematics (syllabus-content-g2, banks and strings), app (scene, if NumberLineScene is not enough), specs.
