# Brief: syllabus-g2-metric-units-relationships (G2)

Decision: REDESIGN

## Current state
- createMultipleChoicePlugin, bank of 2 fixed items (G1: cm in 1 m; G2: g in 1 kg), options 10/100/1000.
- Text-only recall of a fact; no scene, no seeded variety, no teaching feedback. Option order fixed, 1000 is always the "big" answer.
- Competency has no frameworkSkillId and no reference-ID comment. The content is really G3.MEA.2 (convert adjacent units), one grade ahead of G2.
- G2.MEA.1 (cm and m, choose tool/unit) and G2.MEA.4 (kg, g, l, ml) are only touched by recall, never by choosing a unit or measuring.

## Objective
Child understands that a bigger unit holds many smaller units (1 m = 100 cm, 1 kg = 1000 g, 1 l = 1000 ml) by building and choosing, not by memorising. Keep G2-level: choose the sensible unit, then see the relationship. Pure conversions (1 m 25 cm = 125 cm) stay with G3.

## Target experience
- Template: reuse NumberLineScene (metre stick/ruler as number line, G2.MEA.6) for length; add a "fill-and-balance" variant via PickGroupScene for choosing the unit. If a new scene is needed (jug/scale), propose it as a scene type for the engine, reusing existing tokens.
- Interaction (touch once): 
  1. Unit pick: object shown (pencil, bus, bag of flour, jug); child taps the right unit card (cm/m, g/kg, ml/l).
  2. Build: drag/tap 10-unit chunks onto a 1 m stick until it is full; counter shows 10, 20 ... 100 cm. Same with 100 g weights filling a 1 kg scale (10 weights), 100 ml cups filling a 1 l jug (10 cups).
  3. Answer: choose how many small units make 1 big unit from a seeded set.
- Ladder: L1 pick the unit for an object (cm vs m); L2 add grams/ml units; L3 build to full and read the count; L4 "which is more: 1 kg or 500 g?" with the ruler/scale visible.
- Variants: seeded object x unit family x distractor order; at least 12 distinct items; do not always put 1000 last.

## Misconception feedback
- Choosing 10 for cm in m: the scene shows 10 cm covering a tenth of the stick, "keep going, the stick is not full".
- 1000 for cm in m (or 100 for g in kg): overfills the stick and spills; show the overflow.
- Confusing cm and m for tall objects: object next to a ruler shows scale mismatch.
- Mixing mass and capacity units: a gentle "that one measures ..." hint with the matching icon.

## Strings (en + fr, keys only, no baked text)
activity.metricUnits.title, .prompt.pickUnit, .prompt.fillStick, .prompt.fillScale, .prompt.fillJug, .prompt.howMany, .prompt.compare,
.unit.cm, .unit.m, .unit.g, .unit.kg, .unit.ml, .unit.l, .object.pencil, .object.bus, .object.flour, .object.jug,
.feedback.correct, .feedback.notFull, .feedback.overflow, .feedback.wrongUnitType, .aria.stick, .aria.scale, .aria.jug, .aria.counter.
French about 30% longer: keep prompts under 8 words, use icons plus the number.

## Reduced motion / a11y
- Fill animation replaced by an instant step with a counter change. Overflow shown as a static icon plus text, not a spill.
- All targets at least 44px; each unit card and chunk has aria-label from the keys; counter is an aria-live polite region.

## Acceptance
- Competency gets a frameworkSkillId or a mapping comment to G2.MEA.1/G2.MEA.4 (with G3.MEA.2 noted as stretch).
- Bank at least 12 seeded items across the four levels, en+fr for every key, tests for distinct seeds and distractor logic.
- Validate passes (scripts/validate.ps1 -Repo all).

## Repos touched
mathematics (syllabus-content-g2, competencies), app (activity-engine scenes, locale files), specs (this brief).
