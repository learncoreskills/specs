# Brief: syllabus-g2-counts-in-steps-of-2-3-5-10

Decision: REDESIGN. Grade g2. Refs: G2.NUM.2 (main), G2.NUM.1 (skip-count from any number, partial), G2.ALG.2 (step rules, not covered here).

## Current state
- Source: subjects/mathematics/packages/syllabus-content-g2/src/content.ts:585, createNumericAnswerPlugin.
- Fixed bank of 7 text items (3 grade-1 items, 4 grade-2 items). Child reads "Count in 3s: 21, 24, 27, ?" and types a number.
- No scene, no seeded variety, no misconception feedback. Only the last term is ever asked.
- Gaps: no backwards 5s or 2s, no 3s from varied starts, no missing middle term, no rule-naming, nothing above 100.
- Sibling: package number-sense-skip-counting (src/plugin.ts) already emits a NumberLine scene (min/max/step/marked/unknown) and a seeded generator. Not wired to this syllabus plugin.

## Objective
Child hops along a number line and finds the next or missing number in steps of 2, 3, 5 and 10, forwards and backwards, from any start.

## Target experience
- Reuse the NumberLine scene (frog hops, "?" bubble). Reuse the skip-counting generator for seeded items. Do not add a new scene type.
- Interaction: tap the correct landing number from big buttons (3 choices, >=44px). A typed fallback is allowed at the top level only.
- Ladder (seeded, >=20 distinct items per grade):
  1. 10s and 5s forwards from a multiple, values <=100.
  2. 2s forwards and backwards from any start.
  3. 3s forwards and backwards, starts like 21 or 47.
  4. Missing middle term (unknown not last).
  5. Starts off the multiples (e.g. 83, 73, 63) and values up to 200.
- Prompt is short: "Hop by 3. What comes next?" with the scene carrying the numbers.
- Wrong answers play the hop to the wrong spot, then a correct hop with the step shown ("+3 each hop").

## Misconception distractors
- Off-by-one: answer plus or minus 1.
- Wrong step: next value using a different step (e.g. +2 when step is 3).
- Wrong direction: add when counting back, or the reverse.
- Tens-digit slip when crossing a decade (e.g. 59 -> 60 mistaken as 70).
Feedback keys name the misconception.

## Strings (en + fr, keys only, no baked text)
activity.countSteps.prompt.next, .prompt.missing, .prompt.back, .step.label ({step}), .feedback.correct,
.feedback.wrongStep, .feedback.wrongDirection, .feedback.offByOne, .feedback.decade, .scene.alt ({start},{step},{dir}).
French is about 30% longer, so the layout must wrap.

## Reduced-motion / a11y
- reducedMotion: draw all hops statically, frog placed on the answer, no animation.
- Scene is aria-hidden, so add a text equivalent via the .scene.alt key (screen-reader sentence listing the known numbers).
- Choice buttons are >=44px and keyboard focusable.

## Acceptance
- No fixed 7-item bank. Seeded generator, deterministic per (grade, seed), >=20 distinct items.
- Covers 2/3/5/10 forwards and backwards, and a missing middle term.
- Each distractor class has a feedback key. en/fr parity test passes. Presentation test as in number-sense-skip-counting.
- Competency id and pluginId unchanged.

## Repos touched
subjects/mathematics (syllabus-content-g2, possibly number-sense-skip-counting), app (only if a scene tweak is needed; none expected), specs (this brief).
