# syllabus-g2-pictograms-block-graphs-bar-graphs (G2, G2.DAT.2)

Decision: REDESIGN. NEW: build-graph-from-data (draw/build graph).

## Current state
- createNumericAnswerPlugin, fixed bank of 8 text items (3 G1 + 5 G2) in content.ts:3009. No seeded generation.
- Child reads "1 symbol = 5 children, row has 3 symbols" and types a number. No graph is shown.
- Only scale x symbols multiplication (scales 2, 5, 10) plus one reverse item. No bar graph, no block graph, no tables, no drawing.
- Reference row G2.DAT.2 says "Draws" pictograms, block graphs, bar graphs, up to 4 categories, simple tables. Drawing is uncovered. Sibling G2.DAT.3 (answers-total...) is also text-only, so no sibling covers it.
- Verdict THIN. Kid-friendliness flat: no scene, no feedback, no reduced-motion or a11y label.

## Objective
Child reads AND builds a graph: taps to place symbols/blocks/bars from a small data set; reads scaled symbols.

## Target experience
- New scene type GraphScene (existing scenes: Counters, PickGroup, TenFrame, NumberLine, CountPath; none fits).
  Reuse CountersScene tap-to-place idiom.
- Mode A (read): drawn pictogram with legend "1 symbol = N"; tap the row answer on a number choice strip.
- Mode B (build): given a tally/table of up to 4 categories, tap + on each row to add symbols (or blocks / bar height); half-symbol only for scale 2.
- Mode C (bar graph): drag/tap bar tops on a gridded axis; scale labelled.
- Ladder: L1 1:1, 2 categories, <=6. L2 1:1 pictogram to block graph, 3 categories, <=10. L3 scale 2, 3 cats. L4 scale 5 or 10, 4 cats, bar graph. L5 fill a simple table from a graph.
- Seeded generator: categories drawn from a themed pool (pets, fruit, sports), counts seeded, distinct per seed. Replace the fixed bank.

## Misconception feedback
- Counting symbols and ignoring the scale (3 symbols at 5 -> says 3): animate legend, show 3 groups of 5 hop-counting.
- Using the scale in the wrong direction on build (places 20 symbols for 20 at scale 5).
- Bar drawn between gridlines or off by one: snap to grid and show highlighted gridline.
- Counting rows rather than category values.

## Strings (en + fr, keys only; fr ~30% longer)
graph.legend.oneSymbolEquals, graph.prompt.read, graph.prompt.build, graph.prompt.bar, graph.prompt.table, graph.category.{cats,dogs,fish,apples,pears,football,swimming}, graph.btn.add, graph.btn.remove, graph.btn.check, graph.feedback.correct, graph.feedback.scaleHint, graph.feedback.gridHint, graph.aria.row, graph.aria.bar, graph.aria.symbolAdd. No baked text in SVG.

## Reduced-motion / a11y
- Hop-count animation replaced by static numbered symbols under prefers-reduced-motion.
- Targets >=44px; each row/bar has aria-label "cats: 3 symbols = 15"; keyboard +/- controls as alternative to drag.

## Acceptance
- Seeded items distinct across >=20 seeds; no fixed bank text in prompt; answers verified by the generator.
- All 5 levels reachable; scale 1, 2, 5, 10 covered; 4 categories max.
- en and fr keys complete; coverage gates pass.

## Repos touched
- app (GraphScene, engine registration), subjects/mathematics (plugin, generator, strings), specs (spec entry).
