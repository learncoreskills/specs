# Brief: syllabus-g2-uses-part-whole-and-comparison-bar-models

Decision: REDESIGN. Refs: G2.PSR.3 (competency mathematics.G2.64). Verdict PARTIAL, UX flat.

## Current state
- createMultipleChoicePlugin, 6 static items (3 G1, 3 G2), 3 options each, text only, no seeding, no scene.
- Child reads "bar model" prose and picks an equation; never sees or builds a bar.
- Ref row says "draws" a part-whole or comparison model: drawing/building is uncovered. Comparison is 2 items.
- Siblings (two-step problems, inverse checks) do not cover bar models.

## Objective
Child builds and reads a bar model: split a whole bar into parts, or line two bars up and find the gap, then pick or type the number sentence.

## Target experience
- New scene type `bar-model` in activity-engine/scenes (extend existing scene registry; reuse CountersScene tile styling). Seeded generator, numbers 10-100 (G2 range, no regrouping limit at top rungs).
- Rung 1 part-whole, find whole: two part blocks drag/tap onto a top bar; child taps `+`/`-` then sees total.
- Rung 2 part-whole, find missing part: whole 20-100 and one part shown; child drags a block to size the missing part (snap in tens/ones), or types it.
- Rung 3 comparison: two stacked bars (a story picture: Tom's vs Jo's cards); child slides the gap marker to show "how many more", then chooses the sentence.
- Rung 4 story to model: short story with icons; child picks which of 3 drawn bar models matches (whole vs. compare).
- 8 distinct seeded items per session; story contexts rotate (cards, apples, books).
- Max 8 words of story text per item; speak it via TTS.

## Misconception feedback
- Adds when should subtract (whole given): bar shows the whole already filled, hint "the long bar is the whole".
- Subtracts small minus big (9 - 15): animate the shorter bar failing to cover the longer one.
- Comparison treated as total (15 + 9): highlight gap, not combined length.
- Wrong model chosen in rung 4: overlay the correct bar on the child's pick.

## String keys (en + fr, no baked text; fr ~30% longer)
bar.prompt.findWhole, bar.prompt.findPart, bar.prompt.compare, bar.prompt.pickModel, bar.label.whole, bar.label.part, bar.label.gap, bar.story.cards, bar.story.apples, bar.story.books, bar.hint.wholeIsLong, bar.hint.gapOnly, bar.hint.smallFromBig, bar.feedback.correct, bar.feedback.tryAgain, bar.aria.model (templated with numbers), bar.aria.block.

## A11y / reduced motion
- Targets >= 44px; blocks and gap marker also operable by buttons (+/- step, keyboard arrows).
- aria-label describes each bar ("Whole bar 50, part 28, missing part").
- prefers-reduced-motion: snap and overlay instantly, no sliding animation; color plus pattern, not color only.

## Acceptance
- Seeded generator unit tests: distinct items, ranges, correct answer, 3 misconception distractors.
- Component tests for drag and button fallback; en/fr key parity test passes.
- Old 6 items retired from bank; competency scoreInputs unchanged.
- validate.ps1 ALL PASS.

## Repos touched
- app (scene + engine registry), subjects/mathematics (g2 content.ts, plugin swap, strings), specs (this brief).
