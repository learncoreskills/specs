# syllabus-g2-answers-total-and-comparison-questions-from-graph (G2.DAT.3)

Decision: REDESIGN (word problem about a graph that is never shown -> read a real graph scene). No NEW rows.

## Current state
- Plugin: createNumericAnswerPlugin (template-numeric-answer), bank inline in syllabus-content-g2/src/content.ts:3057.
- 8 fixed items (3 grade-1, 5 grade-2), no seeded generation, so a session of 10 repeats items. Numbers 2-18, totals up to 34.
- The prompt says "A graph shows 12 cats, 9 dogs..." and gives the numbers; no graph is drawn (presentation = equation text).
  The child only adds or subtracts the quoted numbers. The graph-reading skill is not exercised.
- Question types: total of 2-3 categories, "how many more". No "fewer/fewest/most", no pictogram scale, no table, no "difference between two named bars".
- No distractors (free numeric entry); wrong answers get no teaching feedback.
- Coverage: G2.DAT.3 = THIN. Siblings (pictograms-block-graphs-bar-graphs G2.DAT.2, tally G2.DAT.1) are about drawing/collecting, not interpreting.

## Objective
Child reads a drawn bar graph / pictogram (up to 4 categories, scale 1, 2, 5 or 10) and answers total, most/least, and "how many more" questions.

## Target experience
- Scene: reuse PickGroupScene/CountersScene (activity-engine/scenes) for column rendering; add a read-only graph layout (columns of aligned cells, axis ticks, scale legend) as a config of the existing scene before creating a new scene type.
- Interaction (touch once): the child taps bars/cells to answer: tap the tallest bar; tap cells to count the extra ones for "how many more" (matching lines pair the bars, leftover cells are tapped); total = tap each bar to drop its value into a sum tray, then pick the total from a number pad/3 choices.
- Ladder: L1 2 bars, scale 1, values <=10, "how many more"; L2 3 bars, total and most/fewest; L3 4 bars, scale 2/5/10 pictogram (half symbol excluded); L4 two-step ("how many more chose A and B than C").
- Variants: seeded values (unique max/min, no equal pair for comparisons), 6+ themes (pets, fruit, sports, weather), horizontal/vertical bars. Aim for >=40 distinct items.
- Keep the existing 8 prompts only as an optional "text-only" last step.

## Misconception feedback
- Answers the larger value instead of the difference: highlight matched pairs, count only the leftover cells.
- Adds all bars for a "how many more" question or subtracts for a total: show the sum tray vs gap view.
- Ignores the scale (symbol = 5): show the legend and count by 5 with a skip-count bubble.
- Reads the neighbouring tick: snap bar tops to the axis tick.

## String keys (en + fr; no baked text, FR ~30% longer)
graphread.total.prompt, graphread.howManyMore.prompt, graphread.most.prompt, graphread.fewest.prompt, graphread.scale.legend,
graphread.twoStep.prompt, graphread.feedback.paired, graphread.feedback.sum, graphread.feedback.scale, graphread.feedback.tick,
graphread.feedback.correct, graphread.aria.bar, graphread.aria.cell, graphread.aria.total, plus theme/category name keys.

## Reduced motion and a11y
- Reduced motion: cells and pairing lines appear instantly, outline highlight instead of flight/count animation.
- Targets >=44px (bars, cells, number pad); aria-label per bar "Cats: 12"; live region announces the running sum; prompts short, audio reads the key.

## Acceptance
- A graph is always visible; child acts on it; numbers never only inside prompt text; en+fr complete; >=40 distinct seeded items;
  every wrong path tied to a misconception; syllabus-coverage test for G2.DAT.3 updated; validate.ps1 ALL PASS.

## Repos touched
subjects/mathematics (syllabus-content-g2 bank/generator + tests), app (scene config, i18n en/fr), specs (this brief).
