# Group 21 (g4) briefs - all REDESIGN
Common: existing scenes (Counters, NumberLine, TenFrame, PickGroup, CountPath) do not fit; each needs one new scene type. All text en+fr keys, no baked text, FR ~30% longer. Targets >=44px, prefers-reduced-motion = no animation (instant state change), aria-label on every tappable cell/bar.

## syllabus-g4-describes-prisms-and-pyramids-by-faces-edges-vertices (G4.GEO.9)
Now: 6 typed-number text questions, no picture, only cube/tri-prism/pyramids. Objective: count faces/edges/vertices of a drawn solid.
Scene: new SolidScene (SVG wireframe, tap each face/edge/vertex to mark+count, counter badge). Ladder: cube -> rect prism -> tri prism -> square/tri pyramid -> hex prism (seeded solid x feature, 12+ items).
Feedback: confusing edges with vertices (8 vs 12), forgetting hidden back edges -> flash hidden ones dashed. Keys: solid.prompt.{faces,edges,vertices}, solid.name.*, solid.hint.hidden, solid.counted. a11y: list of marks announced, live region count.

## syllabus-g4-reflects-point-in-mirror-line-on-grid (G4.POS.3)
Now: text coordinates + 3 options (answer always first option in bank; distractors: line itself, wrong axis). Objective: tap the mirror image on a grid.
Scene: new MirrorGridScene (grid, dashed mirror line, point/shape; child taps the destination, ghost fold animation after). Ladder: point + vertical line, horizontal, 3-4 vertex shape, line not adjacent. Variety seeded, shuffle option order.
Feedback: point placed on mirror line or translated instead of flipped -> show equal distances as arrows. Keys: mirror.prompt.tap, mirror.hint.distance, mirror.hint.sameSide. a11y: grid cells labelled "column x, row y", keyboard arrow nav.

## syllabus-g4-uses-compass-points-and-turns (G4.POS.4)
Now: text turn questions, 3 options, answer fixed at index 0, only up to 270 clockwise. Objective: turn a pointer around a compass rose.
Scene: new CompassRoseScene (8 points, drag/tap arrow, rotate-by buttons 90/45). Ladder: 90 cw -> 180 -> anticlockwise -> NE/SE 90 -> 270, 45 turns. Add degrees mapping.
Feedback: cw/anticlockwise swapped -> replay turn direction with curved arrow. Keys: compass.prompt.face, compass.turn.cw/acw, compass.dir.{n,ne,e,se,s,sw,w,nw}, compass.hint.direction. Reduced motion: snap rotation.

## syllabus-g4-reads-bar-charts-and-double-bar-charts (G4.DAT.1)
Now: chart only described in words; no chart shown. Objective: read a drawn chart (scales of 2/5/10, double bars) and answer.
Scene: new BarChartScene (SVG bars, axis labels, legend; answer by typing or by dragging bar to height). Ladder: unit scale single -> scale 2/5 -> double bars -> missing-bar drawing. Seeded data.
Feedback: reading the gridline above the bar, ignoring scale -> highlight scale step. Keys: chart.prompt.{difference,total,read}, chart.legend.*, chart.scale.each, chart.hint.scale. a11y: data table fallback for screen readers; patterns plus colour for double bars.

## syllabus-g4-reads-two-way-tables-and-timetables (G4.DAT.3)
Now: table given as sentence; three prompts repeat the same data (low variety); no timetable at all. Objective: read a rendered table, tap row/column totals.
Scene: new TableScene (real table, tap cells to add to a running sum, highlight row/column); include timetable variant (departure, duration). Ladder: one cell -> row/column total -> difference -> timetable elapsed time. Seed random tables.
Feedback: adding wrong row/column -> highlight chosen vs asked. Keys: table.prompt.{cell,rowTotal,colTotal,diff,nextBus,duration}, table.row/col labels. a11y: proper th/td semantics, 44px cells.

## syllabus-g4-draws-line-plots-with-fractions-of-a-unit (G4.DAT.4)
Now: sentence problems, nothing drawn; asks totals, never plots. Objective: place X marks on a fractional number line then total/compare.
Scene: reuse NumberLineScene extended with stackable X marks and 1/4,1/2,3/4 ticks (ref NumberLine). Ladder: halves -> quarters -> plot from data list -> total length -> difference. Avoid decimal-answer wording; accept fraction/mixed.
Feedback: placing at 1/3 spacing, counting marks not values -> show tick fractions. Keys: lineplot.prompt.{plot,total,diff}, lineplot.unit.{cm,m}, lineplot.hint.ticks. a11y: marks announced as "2 at 1/2".
