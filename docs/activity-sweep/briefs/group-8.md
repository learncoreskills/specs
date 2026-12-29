# Group 8 (G3) briefs
All six are text-only quizzes (no visual); all REDESIGN except none KEEP. Reuse existing engine scenes in app/apps/web/src/activity-engine/scenes/ first. Repos: mathematics (plugins/banks, en+fr), app (scene only if no fit).

## syllabus-g3-identifies-parallel-perpendicular-lines (G3.GEO.3)
Objective: see and sort line pairs, not recall definitions. Scene: draw 4-6 line pairs (SVG) on a street/ladder scene; child taps each pair into Parallel / Perpendicular / Neither bins (sort scene or tap-to-label). Ladder: L1 clear horizontal/vertical pairs; L2 rotated pairs, shapes' sides, real objects. Seeded angles vary per item. Misconception: parallel = same direction only; "crossing" lines at a non-right angle are not perpendicular; show a right-angle square marker on feedback.
Keys: geo.lines.prompt.sort, geo.lines.bin.parallel/perpendicular/neither, geo.lines.hint.rightAngle, geo.lines.hint.neverMeet, geo.lines.sr.pair. A11y: bins >=44px, SR label describes angle, reduced-motion = no slide animation.

## syllabus-g3-splits-shapes-into-equal-parts-unit-fractions (G3.GEO.4)
Objective: judge equal parts and name the unit fraction on a drawn shape. Scene: fraction-bar/shape partition scene (reuse fraction visual if present): shape drawn with cuts; child taps "equal?" then picks 1/n; L2 unequal-looking-but-equal-area and truly unequal cuts. Seeded n in 2,3,4,6,8; shapes circle/rect/square. Misconception: "any n parts = 1/n"; 1/3 vs 1/4 denominators; feedback overlays pieces to compare area.
Keys: geo.partition.prompt.equal, geo.partition.prompt.name, geo.partition.opt.yes/no, geo.partition.fb.unequal, geo.partition.fb.overlay. A11y: SR describes number and equality of parts; reduced-motion = static overlay.

## syllabus-g3-recognizes-3d-shapes-from-views (G3.GEO.5)
Objective: match a solid to its top/front/side silhouette. Scene: draw the solid (isometric SVG) with 3 view cards; child taps/drags the matching view; reverse at L2 (given view, pick solid). Solids: cube, cylinder, cone, sphere, square pyramid. Misconception: cone side = circle; pyramid top has no inner lines; feedback rotates solid to the requested viewpoint.
Keys: geo.solid.prompt.view.top/front/side, geo.solid.name.* (5), geo.solid.fb.rotate. A11y: SR names solid and view; reduced-motion = show view cards without rotation.

## syllabus-g3-relates-turns-to-right-angles (G3.POS.2)
Objective: turn something and count right angles. Scene: clock hand or robot that child turns by tapping a quarter-turn button; counter shows right-angle marks; target "turn to the flag". Ladder: L1 quarter/half/full; L2 3 quarters, hand 12 to 9/6, two-step (half + quarter). Keep NumericAnswer to answer count. Misconception: confusing half turn=1 or full turn=2; feedback animates ticks 1..n.
Keys: geo.turn.prompt.count, geo.turn.btn.quarter, geo.turn.fb.ticks, geo.turn.sr.angle. A11y: buttons >=44px; reduced-motion = jump rotation with tick overlay, no spin.

## syllabus-g3-uses-grid-references-and-routes (G3.POS.3)
Objective: read a drawn map grid; tap the cell. Scene: labelled lettered/numbered grid map with icons (tree, house); child taps the cell for a reference, or taps arrow moves to build a route (reuse grid/coordinate scene if present). Ladder: L1 read reference; L2 follow 2-step route, build route. Misconception: row-first (4D) and counting the start square; feedback traces path with footprints.
Keys: map.grid.prompt.find, map.grid.prompt.route, map.grid.btn.up/down/left/right, map.grid.fb.trace, map.grid.sr.cell. A11y: cells >=44px, SR "column D, row 4"; reduced-motion = instant path.

## syllabus-g3-answers-how-many-more-fewer-and-total-questions (G3.DAT.3)
Objective: read a shown table or bar chart, not a sentence. Scene: render pictogram/bar chart/table from seeded data; question chips (more/fewer/total) with 1-2 steps; NumericAnswer kept. Ladder: L1 two bars, one step; L2 3-4 bars, scaled, two-step (add/remove then compare). Misconception: adding instead of subtracting for "more than"; feedback highlights the two bars and draws the gap bracket.
Keys: data.q.more, data.q.fewer, data.q.total, data.q.twoStep, data.chart.sr.summary, data.fb.gap. A11y: SR reads values; table fallback; reduced-motion = static bracket.
