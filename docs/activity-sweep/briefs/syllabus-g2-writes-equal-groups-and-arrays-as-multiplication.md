# Brief: syllabus-g2-writes-equal-groups-and-arrays-as-multiplication

Decision: REDESIGN. Ref: G2.MD.1 (also G1.MD.1 for repeated addition, bank items grade 1). Framework skill mathematics.G2.16.

## Current state
- createMultipleChoicePlugin, 6 hand-written text items (3 g1, 3 g2) in syllabus-content-g2/src/content.ts:1130. No seeded generation, so repeats quickly.
- Arrays and groups appear only as words ("An array has 6 rows of 2 dots"); the child never sees groups or dots. 3 text options.
- Factors only up to 10 x 4, 6 x 2. Repeated addition covered only one way (sum to product); "x" to repeated addition and array to product missing.
- Distractors are mostly meaningful (swap/square/add: 4+10, 5x5) but no feedback explains them.

## Objective
Child sees equal groups or a rows-x-columns array, then builds the matching number sentence (a x b and a + a + ...), seeing that rows x per-row is the order.

## Target experience
- Reuse CountersScene / PickGroupScene to draw groups (plates, bags) and an array of dots; add a small ArrayScene only if CountersScene cannot lay out a grid (check first, architect review).
- Interaction: touch-once. Tap a row or group to highlight it and count it, then drag/tap number tiles into "[ ] x [ ]" slots. Second step: tap tiles to complete "[ ] + [ ] + [ ]".
- Ladder (seeded generator, not a fixed bank): L1 2 to 4 groups of 2/5/10 shown as pictures, choose the sentence; L2 arrays up to 5x5 build a x b; L3 arrays/groups up to 10 x 5 with sums up to 100, both factors from 2/3/4/5/10; L4 given "a x b" pick/build the matching picture or array and repeated addition. Mix of group-first and array-first.
- Items vary by seeded a, b, object theme (apples, stars, eggs).

## Misconception feedback
- Swapped factors (3 x 4 vs 4 x 3): animate rows highlighting, say "3 rows, 4 in each row".
- Added instead of multiplied (4 + 10): show repeated addition of 10 four times.
- Squared (5 x 5) or counted only groups: highlight the missing count and recount.
- Wrong repeated addition (3 + 3 + 3 + 3 for 3 rows of 5): pulse the row size.

## String keys (en + fr, no baked text; French ~30% longer)
activity.g2.mulGroups.prompt.groups, .prompt.array, .prompt.fromSentence, .slot.groups, .slot.each, .slot.total, .feedback.correct, .feedback.swapped, .feedback.added, .feedback.squared, .feedback.repeatedAdd, .hint.rowCount, .hint.eachRow, .a11y.groupsScene, .a11y.arrayScene, .a11y.tile, .theme.apples/.stars/.eggs

## Reduced motion / a11y
- Replace highlight animation by static outlines plus an outline-colour change; no slide of tiles (snap).
- Targets >= 44px; tiles and rows are buttons with aria-labels ("Row 2 of 3, 4 dots"). Scene has a text alternative: "3 rows of 4 dots".
- Short text (<= 8 words per prompt), optional audio read-aloud.

## Acceptance
- Seeded generation: at least 30 distinct items per level; unit tests for generator, distractors and feedback mapping.
- Both languages complete; no text baked into scene.
- Level ladder as above, grade 1 items kept as L1.
- Validation script passes (ALL PASS).

## Repos touched
- mathematics (syllabus-content-g2 content.ts, index.ts), app (activity-engine scene, i18n strings), specs (spec note).
