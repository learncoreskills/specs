# syllabus-g2-places-numbers-on-number-line-0-1000 (G2) - REDESIGN

Refs: G2.NUM.5 (frameworkSkillId mathematics.G2.4). Siblings: G2.MEA.6 lengths-and-differences-on-number-line (numeric, ruler), G2.NUM.4 orders-numbers-to-1000.

## Decision
REDESIGN. A word-problem multiple choice about a number line the child never sees.

## Current state
- createMultipleChoicePlugin, hand-written bank of 6 items (3 tagged G1, 3 G2), 3 options each, no picture, no scene.
- The line is described in a sentence ("An arrow points at the 4th mark..."); text is long for G2 readers and French is longer still.
- Fixed items: a seeded session repeats the same 6 prompts; "halfway" items only cover 200-300 and 500-1000.
- Distractors are loose (444, 310), not tied to misconceptions such as treating a 10-step as a 100-step, or picking the nearest mark.
- Coverage PARTIAL: whole-hundred marks and midpoints covered; partially labelled lines, tens/fives scales and estimating at arbitrary positions barely touched. Kid-friendliness flat.

## Objective
Child places and reads numbers 0-1000 on a partially labelled number line, using the scale and the end labels, and estimates a position.

## Target experience
- Reuse the engine NumberLineScene (app/apps/web/src/activity-engine/scenes/NumberLineScene.tsx) for "read" mode: a drawn line with two or three labelled ticks, a "?" bubble at the arrow, child picks or types the number (numeric-answer or 3 big choice buttons).
- "Place" mode (new interaction on the same scene type if the scene supports it, otherwise a small scene extension): child drags or taps along the line to drop a flag at a target number (tap tolerance by level); frog hops to the spot on success.
- Seeded generator replaces the fixed bank. Ladder:
  - L1 0-1000 marks every 100, label 0 and 1000, read at a mark.
  - L2 window 0-100-type sub-lines (e.g. 300-400, marks every 10), read the number.
  - L3 only the ends labelled (0 and 1000, or 400 and 500), midpoint and quarter points.
  - L4 estimate: place 380 or read an unlabelled arrow, accept within a tolerance, show "closer to 400".
- Text limited to one short prompt; numbers and the picture carry the question.

## Misconception feedback
- Reads a step of 10 as 100 (or the reverse): count the tick gaps aloud, highlight the gap size, "Each step is 10."
- Picks the nearest labelled end instead of counting: animate hops from the left label.
- Midpoint as average of wrong ends (e.g. 750 from 500-1000 treated as 800): show the halves folded.
- Reversed direction (smaller to the right): flash "bigger numbers are to the right".

## Strings (en + fr, keys only)
activity.numberLine1000.prompt.read / .place / .estimate
activity.numberLine1000.hint.countSteps / .stepSize / .halfway / .biggerRight
activity.numberLine1000.feedback.correct / .close / .tryAgain
activity.numberLine1000.aria.line (aria "number line from {min} to {max}, marks every {step}")
activity.numberLine1000.aria.flag / .unknown (aria "your flag at {n}" / "unknown number")
French is about 30% longer: no baked text in the scene; prompt is one line.

## Reduced motion / a11y
- Hop arcs and frog hop replaced by an immediate marker plus colour outline under prefers-reduced-motion (scene already has the non-animated class).
- Scene is aria-hidden; the exercise region needs a text label with the min, max, step and what is asked; place mode needs a keyboard/slider alternative (arrow keys move by step).
- Targets at least 44px (tick tap zones expanded); choice buttons 64px.

## Acceptance
- At least 50 distinct seeded items per level, no repeated item in a 10-question session, answers are on the labelled scale.
- Determinism test per seed; fr/en keys parity; distractors map to the misconceptions above.
- G1 and G2 grade bank retained; competency id unchanged; coverage gate passes.

## Repos touched
subjects/mathematics (template for number-line plugin or numeric generator, syllabus-content-g2, i18n), app (NumberLineScene place-mode extension and wiring), specs (spec note).
