# Group 22 (g4) briefs

## syllabus-g4-poses-questions-collects-data-picks-graph (G4.DAT.5) REDESIGN
- Objective: child collects a small tally from a picture scene, then drags the data to the graph type that fits (bar / line / double bar / pictogram). Today: 6 text MC items, only 3 graph facts, "best question" items are opinion-reading.
- Reuse: existing sort/drag-to-bin scene (data as chips) plus a bar-chart scene; tally taps build the chart live.
- Ladder: L1 single category counts -> bar; L2 change over time -> line, two groups -> double bar. Seeded scenarios (pets, weather, transport), 8+ variants.
- Misconception feedback: line graph for categories (animate points joining across unrelated bars, "no in-between"); bar for time trend (show trend lost).
- Keys: dataPick.prompt.{tally,choose}, dataPick.scenario.{pets,weather,sport,travel}, dataPick.graph.{bar,line,doubleBar,pictogram}, dataPick.hint.{categories,overTime,twoGroups}, dataPick.ok (en + fr each).
- A11y: drag has tap-to-place alternative, 44px chips, aria-label on chart, reduced-motion = instant draw.

## syllabus-g4-lists-outcomes-and-judges-equally-likely (G4.PRB.1) REDESIGN
- Objective: child lists outcomes by tapping/dragging them into an outcome tray from a visible spinner, bag, coin or dice, then judges fair or not.
- Reuse: spinner/bag scene (draw picture), outcome-tray drag; two-coin items use tree chips.
- Ladder: L1 coin, die, equal spinner; L2 unequal spinner, bag 1/1/5, two coins (4 outcomes, HT vs TH).
- Misconception feedback: "3 outcomes for two coins" (show HT and TH separate); more outcomes = equal; "bigger slice = more likely" animated spin tally.
- Keys: outcomes.prompt.{list,fair}, outcomes.object.{coin,die,spinner,bag}, outcomes.btn.{fair,notFair}, outcomes.hint.{unequalSlices,orderMatters}, outcomes.ok (en + fr).
- A11y: spinner described via aria-label with slice fractions, reduced-motion = no spin, show result instantly.

## syllabus-g4-uses-bar-models-for-multiplicative-comparison-and-fractions (G4.PSR.2) REDESIGN
- Objective: child builds the bar model (tap to split, shade, label), then types the answer. Today: word problems in text only; the "bar" is never drawn.
- Reuse: fraction-bar scene; NumericAnswer for final value. Generate seeded values rather than fixed 6 items.
- Ladder: L1 k-times and unit value; L2 fraction-of-whole, total/parts, unknown whole (3/8 = 24).
- Misconception feedback: dividing by wrong part count (show bar with 4 vs 5 parts); adding instead of multiplying.
- Keys: barModel.prompt.{times,unit,fractionOf,wholeFrom}, barModel.btn.{split,shade}, barModel.label.{part,whole}, barModel.hint.{equalParts,countParts}, barModel.ok (en + fr).
- A11y: 44px segments, aria-live part count, reduced-motion = no slide.

## syllabus-g4-makes-conjectures-and-finds-counterexamples (G4.PSR.5) TWEAK
- Objective: keep MC, make it about trying examples; child taps a number line/shape card to test the claim.
- Fix: all 6 correctIndex = 0 (check the factory shuffles; if not, shuffle). Add distractors that confirm the claim (not just obviously wrong). Show a worked "claim fails here" line in feedback. Add 3 more claims (e.g. "sum of two evens is even" = true, no counterexample option).
- Ladder: L1 numeric claims, L2 shape/ operation claims.
- Feedback: examples that agree with the claim do not prove it; one counterexample disproves it.
- Keys: conjecture.prompt.counter, conjecture.claim.* (en + fr), conjecture.hint.{oneBreaks,manyDontProve}.
- A11y: short text, 44px options, icon plus text for shapes.
