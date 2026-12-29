# Brief: preschool-hidden-bag (grade P)

Decision: REDESIGN. Refs: K.NUM.2 (partial: counts on from a start <=10, not to 20; no spoken/tapped counting).

## Current state
- Plugin: createMultipleChoicePlugin, competency preschoolCountOnCompetency (mathematics.P.26 = K.NUM.2).
- Bank: subjects/mathematics/packages/syllabus-content-p/src/banks/countOn.ts (buildHiddenBagBank).
- Levels: L1 start always 2; L2 starts 4-6; L3 starts 1-10. Roughly 20 items before dedupe; L1 and L2 repeat starts, so dedupe leaves few distinct items (L1 only differs by emoji and distractor seed).
- The scene is baked as text ("emoji backpack (N inside)" plus "Start counting at N. What comes next?"). The child reads and picks one of several number buttons. The bag is a backpack emoji, not a hidden-items scene.
- Distractors: numbers 0-12 excluding the start, so the start itself is never offered. A common error, repeating the start, is never tested.
- Siblings: preschool-how-many-all-together (cardinality) and preschool-neighbour-houses (before/after) do not count on from a start. No sibling covers K.NUM.2.

## Objective
Child counts on by doing: N counters are visible, the bag opens and counters drop out one at a time, and the child taps the next number word in sequence.

## Target experience
- Reuse CountersScene or CountPathScene (app/apps/web/src/activity-engine/scenes/) for the visible counters, or NumberLineScene for the hop. Add a bag layer only if none fits.
- Interaction: the visible group is covered by a cloth with a number badge "N". The child taps the bag once per hidden item; each tap says the next number aloud (N+1, N+2). Keep the MC template for the "what comes next" check, with large numeral tiles.
- Ladder: L1 start 2, then 3; L2 starts 3-6, 1 to 2 hidden; L3 starts 5-10, up to 3 hidden. Add 10+ start values at L3 only if the range is widened to 20 (K.NUM.2). Give each level at least 6 distinct seeded items (vary start, hidden count and object).
- Keep prompts short: "Start at {n}. What comes next?" / "Commence à {n}. Et après ?"

## Misconception feedback
- Chose the start number (restarts or repeats it): "{n} is already here. Count on: {n}, then ...". Hop along the number line one step.
- Chose start-1 or 1 (counts from one): "You do not have to start at 1. The bag already has {n}." The covered group stays shown.
- Chose a number two or more above: replay the hop, one step only.
- Include the start and start-1 in the distractors, not only the non-contiguous numbers.
- Correct: the next item pops out of the bag and the spoken count plays once.

## String keys (en + fr, no baked text)
- countOn.prompt
- countOn.bagLabel (aria: bag with {n} hidden items)
- countOn.optionLabel (aria: "{n}, choice")
- countOn.hintStart
- countOn.hintNotFromOne
- countOn.hintTooFar
- countOn.correct
- Object names for aria (object.apple, object.ball, object.star and so on) in en + fr. French runs about 30% longer, so allow wrapping.

## Reduced motion / a11y
- Under prefers-reduced-motion, no pop or hop animation. The items appear in place and the number badge updates.
- Screen reader reads "{n} in the bag. What comes next?" and each choice. The tap path needs no drag.
- Targets at least 44px (aim 64px). Do not rely on colour alone.

## Acceptance
- No emoji or "(N inside)" text in the question string. The scene is rendered, not read.
- The distractors include the start and start-1. The answer is never in the distractor list.
- At least 6 distinct items per level after dedupe; bank tests updated.
- en and fr keys complete and the i18n check passes. Target size and reduced-motion checks pass.

## Repos touched
- subjects/mathematics (countOn.ts, content.ts, tests, string files)
- app (bag layer and feedback, only if no existing scene fits)
- specs (this brief)
