# syllabus-g2-tally-chart-bar-chart (G2, refs G2.DAT.1 + G2.DAT.3 partial)

Decision: REDESIGN. Source: subjects/mathematics/packages/syllabus-content-g2/src/content.ts:515

## Current state
- template-numeric-answer, bank of 2 hand-written items (G1 tally "|||| |" = 6, G2 bar reaches 9). No seeded generation, so every session repeats the same 2 questions.
- Child reads a text sentence and types a number. The tally and bar are described in words, never drawn. Presentation is kind "equation" with the English prompt only.
- No distractor logic, no feedback, no ladder. The tally text "|||| |" does not show the grouped-in-fives gate. Coverage: G2.DAT.1 partial (reads a tally but never collects or groups in fives), bar chart reading only at one value.
- Draw/build pictograms (G2.DAT.2) and graph questions (G2.DAT.3) are sibling competencies G2.58/G2.59. Not re-covered here.

## Objective
Child tallies and reads real data: counts a drawn tally grouped in fives, then reads a drawn bar against a scale.

## Target experience
- Scene: new data scene, reusing PickGroupScene or CountersScene tap mechanics where possible. Fall back to a new TallyBarScene if neither fits.
- Level 1 (touch to tally): objects appear one at a time (e.g. 7 to 20 pets). Child taps each to add a stroke. Every fifth stroke crosses the four, so a gate of 5 forms.
- Level 2 (read tally): drawn tally of 1 to 30. Child taps the number (3 choices) or drags a counter to the matching number.
- Level 3 (read bar): drawn bar chart with 3 or 4 categories, scale steps of 1 or 2, bars on or between gridlines. Child taps the bar that matches a number, or sets the bar height by tapping the scale.
- Level 4 (compare): "how many more?" is left to the sibling G2.59 activity.
- Seeded: category theme (pets, fruit, vehicles) and counts vary per seed. At least 20 distinct items per level.

## Misconception feedback
- Counting every gate stroke as 1 instead of 5: highlight each gate and count "5, 10, 15" aloud.
- Counting the diagonal stroke as a separate 1.
- Reading the bar's top as the neighbouring gridline, or off-by-one on a scale of 2: draw a line from the bar top across to the scale.
- Confusing category and value: highlight the label, then the number.

## Strings (en and fr, keys only)
activity.tally.prompt.count, .prompt.read, .prompt.readBar, .prompt.buildBar
activity.tally.feedback.groupOfFive, .feedback.scaleStep, .feedback.correct
activity.tally.category.pets, .fruit, .vehicles (item names)
activity.tally.a11y.tallySummary (with count), .a11y.barSummary (with label and value)
French about 30% longer, so no fixed width in the layout.

## Reduced motion and a11y
- Strokes appear with no animation under prefers-reduced-motion. Use a colour change instead of a draw-in.
- All targets are 44px or more. Each tally or bar has an aria-label from the a11y.* keys. Audio reads the prompt in the active language.

## Acceptance
- Different seeds give different data. All three levels are reachable.
- Distractors map to the misconceptions above. Tests cover generator and validator.
- en and fr keys exist for every visible and spoken string.

## Repos touched
- subjects/mathematics (new plugin or template, replaces the bank, tests)
- app (new scene under activity-engine/scenes, i18n keys)
- specs (spec entry)
