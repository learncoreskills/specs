# Group 14 (g4) briefs
Common: all banks are 2 fixed text items; need seeded generator (>=12 distinct items/level), en+fr keys, 44px targets, reduced-motion = no animation, aria-label on every scene.

## syllabus-g4-plots-reads-coordinates-first-quadrant (REDESIGN, G4.POS.1)
Objective: tap/drag a point onto a first-quadrant grid; also read a plotted dot. Reuse grid scene in activity-engine/scenes (touch-once placement); fallback new "coordinate-grid" scene.
Ladder: L1 grid 0-6 read a labelled dot; L2 plot (x,y) to 10; L3 plot polygon vertices, join them.
Misconceptions: swapped (y,x) -> animate dot run across then up ("across first, then up"); x+y sum.
Keys: coord.prompt.read, coord.prompt.plot, coord.hint.acrossThenUp, coord.feedback.swapped, coord.aria.grid, coord.aria.point.

## syllabus-g4-translates-reflects-shape-on-grid (REDESIGN, G4.POS.2/POS.3)
Objective: drag a shape on a grid by a stated move; second level reflect across a drawn horizontal/vertical mirror. Reuse grid scene + drag.
Ladder: L1 translate 1-3 steps one axis; L2 two axes, describe move; L3 reflect across mirror line (shape distance counted).
Misconception: reflected shape not same distance / moved instead of flipped -> ghost image with dashed distance marks; left/right swap.
Keys: shape.prompt.translate, shape.prompt.reflect, shape.hint.countSquares, shape.feedback.wrongMirror, shape.aria.grid, shape.aria.mirror.

## syllabus-g4-draws-reads-line-graph-trend (REDESIGN, G4.DAT.2)
Objective: draw a line graph by tapping points (or read a drawn one) then name the trend with icon buttons (up/down/flat/levels off). Reuse chart scene.
Ladder: L1 read steady rise/fall; L2 plateau/fastest change segment; L3 plot given table, choose scale.
Misconception: reading steepness as value; flat = shrink -> highlight the flat segment, "same height = no change".
Keys: line.prompt.read, line.prompt.plot, line.trend.up/down/flat/levelOff, line.feedback.flatMeansNoChange, line.aria.chart.

## syllabus-g4-finds-mode-range-data-set (TWEAK, no clear ref row; nearest G4.DAT)
Keep NumericAnswer; add a dot-plot/stacked-token visual of the data so mode = tallest stack, range = max-min bar. Generate sets 5-9 values, values to 30; L2 range, L3 mode+range, no-mode/ two-mode distractor-free.
Feedback: range answered as max or sum -> show highest minus lowest ends; mode answered as largest -> highlight tallest stack.
Keys: stats.prompt.mode, stats.prompt.range, stats.feedback.rangeIsGap, stats.feedback.modeMostOften, stats.aria.dotPlot.

## syllabus-g4-uses-symbol-box-for-unknown (TWEAK, G4.ALG.2)
Numeric entry OK; add balance/bar-model scene showing box; generate seeded +,-,x,/ with 3-digit and multi-step (☐ x 4 + 3 = 27) on L2; letter symbol on L3.
Feedback: wrong -> show inverse operation, e.g. 42-17; common error adding 42+17.
Keys: box.prompt.add, box.prompt.mul, box.prompt.twoStep, box.prompt.letter, box.hint.inverse, box.feedback.wrongOp, box.aria.balance.

## syllabus-g4-describes-relationship-between-columns (REDESIGN, G4.ALG.3)
Objective: function-machine scene: child drags input tokens through the machine, picks/builds the rule (op + number), then predicts a missing output. Reuse function-machine/table scene if present, else MultipleChoice with table visual.
Ladder: L1 one-step x/+; L2 two-step (x2 +1); L3 missing row predict.
Misconception: first-row-only (2->5 as x2.5 or +5) -> test with second row, highlight constant difference.
Keys: rel.prompt.rule, rel.prompt.predict, rel.hint.checkNextRow, rel.feedback.firstRowOnly, rel.op.add/mul, rel.aria.machine, rel.aria.table.
Repos: subjects/mathematics (syllabus-content-g4, banks), app (scenes), specs.
