# syllabus-g1-reads-simple-pictogram (G1) - REDESIGN

Decision: REDESIGN. Ref rows: G1.DAT.2 (primary). G1.DAT.1 is covered by sibling sorts-objects-by-criterion.

## Current state
- createNumericAnswerPlugin, bank of 3 G1 items (+1 G2) in syllabus-content-g1/src/content.ts:939. No generator, ~4 fixed prompts.
- Pure text: "A pictogram shows 3 apple pictures... each picture = 2 apples". No pictogram is drawn; child reads a sentence and types a number.
- Scale is 2 or 3 per picture, which is G2/G3 (G2.DAT.2, G3.DAT.1), not the G1 1:1 pictogram. Single category only: no "how many more/less", no comparing, no building.
- No distractors (numeric input), no teaching feedback, no scene.

## Objective
Child reads a 1:1 pictogram of up to 3 categories (count symbols, find most/fewest, how many more/less) and builds one by tapping symbols into rows.

## Target experience
- New scene type PictogramScene in app/apps/web/src/activity-engine/scenes/ (reuse CountersScene symbol rendering and PickGroupScene tap targets).
- Ladder: L1 one row, count symbols (1-6), tap the number. L2 two rows, tap the row with more. L3 three rows, "how many more?" (answer 1-4) by tapping extra symbols that stick out/pairing them with lines. L4 build: data given as a short tally of objects, child taps symbols to fill each row, then answers one question. L5 (optional stretch) 1 symbol = 2, only after 1:1 mastered.
- Variants: seeded themes (fruit, pets, toys, weather), 3 categories from a pool, counts 1-6, distinct seeds; no duplicate adjacent items.
- Interaction: tap a symbol to count it (highlight + number pops in); answer chosen from 3-4 big number buttons or tapped row.
- Question text <= 8 words, spoken by TTS; picture carries the meaning.

## Misconception feedback
- Counts row labels/category instead of symbols: replay symbols highlighting one by one.
- "More" confused with "longer-looking" when symbols spaced unevenly: pairing lines animate, leftover symbols glow.
- Answers the total of all rows: dim other rows, repeat question.
- More/less swapped: show bracketed difference with the word in both languages.
- Distractors: total of all rows, count+1/-1, the other row's count.

## String keys (en + fr, no baked text)
math.pictogram.q.count, .q.mostRow, .q.fewestRow, .q.howManyMore, .q.howManyLess, .q.build, .hint.countOneByOne, .hint.pairUp, .hint.lookAtRow, .feedback.correct, .feedback.tryAgain, .theme.fruit/pets/toys/weather (label names for categories), .row.aria (e.g. "{category}: {n} pictures"), .symbol.aria. French about 30% longer: keep to 2 lines.

## Reduced motion / a11y
- Count highlight and pairing animation become static numbered badges and instant outlines when prefers-reduced-motion.
- Symbols and buttons >= 44px; rows are labelled role="img" with aria-label giving category and count; TTS reads question; do not rely on colour alone to tell rows apart (use icon + label).

## Acceptance
- No prompt that describes a pictogram in words; the graph is always drawn.
- 1:1 scale for levels 1-4; max 3 categories; counts <= 6 (<= 10 at stretch).
- >= 20 distinct seeded items per level; en and fr key parity test; Maestro/unit tests for scene, a11y labels, reduced motion.
- Mastery signal still emits for math.data-graphs.reads-simple-pictogram; existing G2 item moves to the G2 package or the 2:1 stretch level.

## Repos touched
app (PictogramScene, engine registration), mathematics (syllabus-content-g1 content/generator, tests, i18n), specs (spec entry).
