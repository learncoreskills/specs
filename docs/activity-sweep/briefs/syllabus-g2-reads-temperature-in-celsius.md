# Brief: syllabus-g2-reads-temperature-in-celsius (G2, ref G2.MEA.5)

Decision: REDESIGN

## Current state
- createNumericAnswerPlugin, fixed bank of 6 text prompts (content.ts:2123): 3 "G1" items (red line at 10/20/35) and 3 G2 items ("N small marks above M, each K degrees").
- No thermometer is drawn. The child reads a sentence that already gives the answer arithmetic and types a number. Only 6 items, no seeded variety, no misconception feedback.
- Range 10-35 only. No below-zero (that is G4.NUM.2, out of scope), no 5-degree/10-degree scales, no reading between labelled ticks.
- No sibling activity covers the thermometer. G2.MEA.5 is covered only in name (partial).

## Objective
Child reads a drawn thermometer scale in whole degrees C (0-40) with 1, 2, 5 and 10 degree steps. Child also sets a temperature by dragging the red column to a stated value (e.g. "Set it to 23 degrees").

## Target experience
- New scene `ThermometerScene` (vertical tube, red liquid, labelled ticks), built on the NumberLineScene tick and snap logic (reuse it, make it vertical). Add the scene type to the engine and have the plugin emit scene data.
- Mode A, read: red column is drawn, child taps the matching numeral from a number pad or 3 choices (>=44px). Mode B, set: child drags or taps the tube to the target, snapping to ticks.
- Ladder: L1 labelled every 10, read a labelled tick. L2 step 5, one tick between labels. L3 step 2. L4 step 1 with labels every 5. L5 mixed, plus "which is warmer" with two thermometers (optional).
- Seeded generator: temp 0-40 by level, scale step by level, no repeats within a session (>=30 distinct items per level).
- Context scene art: a weather icon (coat, sun, snow) beside the tube, set by temperature band.

## Misconception feedback
- Answer equals the nearest labelled tick (ignoring small ticks): "Count the small marks from 20." Highlight the ticks one by one.
- Answer counts ticks as 1 on a 2 or 5 step scale: animate the step labels (2, 4, 6...).
- Reading the top of the tube or the label above instead of the liquid level: pulse the liquid's top edge.
- Teaching feedback on a correct answer: "22 degrees. A jacket day!"

## String keys (en + fr, no baked text)
- activity.tempRead.prompt ("What is the temperature?")
- activity.tempSet.prompt ("Set the thermometer to {n} degrees")
- activity.temp.unit ("degrees Celsius")
- activity.temp.hint.countFromLabel
- activity.temp.hint.stepSize ("Each mark is {step}")
- activity.temp.hint.liquidTop
- activity.temp.feedback.correct.{cold,mild,warm,hot}
- activity.temp.a11y.thermometer ("Thermometer showing {n} degrees Celsius", needed for the screen reader; do not announce the answer in read mode)
- French strings run ~30% longer; keep each under 40 characters.

## Reduced motion / a11y
- Liquid rise animation falls back to an instant jump under prefers-reduced-motion. Highlight pulses become a static outline.
- Tube has a role="img" label, with a keyboard-operable slider (arrow keys change by one step) in set mode. Targets >=44px.
- Do not rely on red alone to show the level (use the tick outline).

## Acceptance
- Prompts are no longer sentences that describe the scale. Both modes work in en and fr.
- Unit tests for the generator ranges per level, step logic and distractor logic. 100% coverage gate holds.
- Scene snapshot and a11y tests. validate.ps1 ALL PASS.

## Repos touched
- app (scene, engine wiring, i18n), subjects/mathematics (plugin and bank in syllabus-content-g2), specs (spec entry).
