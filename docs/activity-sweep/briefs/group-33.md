# Group 33 (g5) briefs
All six are text-only quizzes with no visual; the shape/graph/grid is described in words. Reuse existing engine scenes first. All strings en+fr keys, no baked text. Reduced motion: no animation, instant snap, state shown by outline/label. Targets >=44px, aria-label on each draggable/cell.

## syllabus-g5-classifies-2d-shapes-in-hierarchy (G5.GEO.1)
Objective: sort shapes into nested sets (square in rectangle in parallelogram; add rhombus, trapezium, kite). Scene: drag shapes (drawn) into nested Venn zones (sorting/categorise scene). Ladder: L1 square/rectangle/rhombus; L2 adds parallelogram, trapezium, "is it always?" with a shape-morph slider. Misconception: "a square is not a rectangle" -> overlay shows 4 right angles; "every rectangle is a square" -> stretch demo. Keys: hier.prompt, hier.zone.{square,rectangle,rhombus,parallelogram,trapezium}, hier.hint.rightAngles, hier.hint.stretch, hier.aria.shape. A11y: zones announced; tap-to-place fallback.

## syllabus-g5-finds-unknown-angles-angle-sums (G5.GEO.2)
Objective: see the figure with the marked angles. Scene: drawn triangle/quadrilateral/crossing lines with "?" on one angle; numeric keypad. Ladder: L1 triangle and vertical angles; L2 quadrilateral, right-angle marks, add straight-line (180) angles. Misconception: 90 vs 180 vs 360 total -> feedback shows sum bar "60+70+?=180"; vertically opposite not supplementary. Keys: angle.prompt.{triangle,quad,cross}, angle.hint.sum180, angle.hint.sum360, angle.hint.opposite, angle.aria.figure. A11y: aria-label lists angle values.

## syllabus-g5-uses-first-quadrant-coordinates-real-world (G5.POS.1)
Objective: tap/place points on a labelled map grid and count distance. Scene: coordinate-grid scene with town icons; tap the cell, then count steps. Ladder: L1 same row/column distance; L2 path length, rectangle area, mixed. Misconception: (x,y) swapped -> animate "along the corridor then up the stairs"; counting grid lines vs gaps. Keys: coord.prompt.{distance,treasure,path,area}, coord.hint.xFirst, coord.hint.subtract, coord.aria.grid. A11y: cell labels "x 2, y 3".

## syllabus-g5-translates-reflects-shapes-on-grid (G5.POS.3)
Objective: do the move, not pick text. Scene: coordinate-grid; drag the point/shape to its image, mirror line drawn. Ladder: L1 translate point; L2 shape, reflect in x= / y= lines, describe move as arrows. Wide to stay first quadrant. Misconception: reflect as translate/swap x,y; distance to mirror counted wrong -> show equal-distance dashed lines. Keys: transform.prompt.{translate,reflect,describe}, transform.hint.mirrorDistance, transform.hint.xy, transform.aria.point. A11y: keyboard arrow-moves with spoken coordinates.

## syllabus-g5-finds-median-mode-range (G5.DAT.2)
Objective: order cards then pick. Scene: number cards drag into sorted line (existing ordering scene); median highlighted by crossing off ends; mode via stacked tally. Ladder: L1 range and mode; L2 median odd then even count (average the middle two), add repeated values. Misconception: median of unsorted list middle value -> prompt "sort first"; range as max only. Keys: stats.prompt.{range,mode,median}, stats.hint.sortFirst, stats.hint.twoMiddle, stats.aria.card. Mean is covered by sibling G5.DAT.1.

## syllabus-g5-reads-line-graphs-with-two-series (G5.DAT.4)
Objective: read a drawn two-line graph, compare and interpolate. Scene: chart scene with two coloured lines (also different markers for colour-blind), tap a point to read. Ladder: L1 read a value and difference; L2 interpolate between points; L3 pick which graph type fits (bar vs line) to cover the "picks the graph type" part. Misconception: reading wrong series; interpolating nearest point instead of midpoint -> show the straight segment midpoint. Keys: graph.prompt.{diff,change,interpolate,chooseType}, graph.series.{a,b}, graph.hint.midpoint, graph.aria.chart (data table alt).
