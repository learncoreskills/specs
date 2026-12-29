# Brief: syllabus-g1-half-and-quarter-of-a-set (G1, ref G1.FR.2)

Decision: REDESIGN. Reading-and-picking text quiz -> share-the-counters manipulation.

## Current state
- content.ts:2669, createMultipleChoicePlugin, fixed bank of 10 hand-written items, 3 text options, no seeded generation.
- Halves of 4, 6, 8, 10 (G1) at grade 1. All 5 quarter items (8, 12, 16) and half of 16/20 are tagged grade 2, so a G1 child meets almost no quarters.
- Prompt is a sentence ("Which is half of 8 apples?"); no picture, no objects, no feedback beyond right/wrong.
- Distractors are loose (the number, a smaller number); "half of 8 = 2" (divide-by-4 slip) and "quarter = half" are not named.
- Coverage: G1.FR.2 PARTIAL (halves yes, quarters effectively G2). G1.FR.1 is covered by sibling syllabus-g1-half-and-quarter (shapes).

## Objective
Child shares a set of objects into 2 (or 4) equal groups and reports how many are in one group.

## Target experience
- Scene: reuse CountersScene (N counters shown as fruit/stickers) + PickGroupScene-style group bins. No new scene type.
- Interaction: drag/tap each counter into 2 bins (half) or 4 bins (quarter), one by one, until none left; then tap "How many in one bin?" numeral choices (large buttons). Fair-share check: bins must be equal before answer unlocks.
- Ladder: L1 half of 2-10 even (counters visible, bins pre-drawn); L2 half of 12-20 and quarter of 4, 8; L3 quarter of 12, 16, and mixed half/quarter with fewer counters shown (grouped in tens/ten-frame).
- Seeded variants: set size, object theme (apples, cars, stickers, grapes), half vs quarter; no repeat within session.
- Keep G2 items (quarter of 12/16, half of 16/20) only as L3 stretch, so quarters are reachable at G1.

## Misconception feedback
- Unequal bins: "Do both groups have the same? Move one over." (visual highlight of the bigger bin).
- Answers N/2 for quarter: show the 2 bins merged back into 4 and re-share.
- Answers N (the whole): show whole set then the single bin.
- Answers 2 for half of 8 (divide by 4): animate re-sharing into 2 bins.

## Strings (en + fr, keys only, short)
activity.halfSet.prompt.half, .prompt.quarter, .bin.label, .hint.unequal, .hint.reshareHalf, .hint.reshareQuarter, .ask.howManyInOne, .feedback.correctHalf, .feedback.correctQuarter, .feedback.tryAgain, .theme.apples, .theme.cars, .theme.stickers, .theme.grapes, .a11y.counter, .a11y.bin, .a11y.answerButton (French about 30% longer; numbers and object name via params, no baked text).

## Reduced motion / a11y
- Counters snap to bins with no flight animation under prefers-reduced-motion; tap-to-place alternative to drag.
- Targets >=44px; bins and counters labelled for screen readers ("bin 1 has 3 counters"); spoken prompt via TTS key.

## Acceptance
- Child places counters physically before answering; plugin generates seeded items across L1-L3 with half and quarter at G1.
- Wrong-answer feedback is misconception specific; en and fr keys complete; reduced-motion test; coverage gate passes.

## Repos touched
- mathematics (syllabus-content-g1 content.ts/index.ts, i18n strings, activity bank)
- app (activity-engine scene config/reuse, possibly small bin-group option on PickGroupScene)
- specs (this brief)
