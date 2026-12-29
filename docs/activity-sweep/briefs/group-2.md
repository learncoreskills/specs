# Group 2 (G3) briefs. All banks have 2 items (one per level): no variety, text-only. Add seeded generators, en+fr keys, no baked text.

## syllabus-g3-identifies-right-angles (REDESIGN)
Objective: sort real drawn angles as smaller/equal/larger than a right angle (GEO.2). Scene: reuse an angle/shape-sort scene; draw angle with set-square corner overlay the child drags onto it. Ladder: L1 clear 45/90/135 drawn in varied rotations; L2 near-90 (80/100) and everyday corners. Feedback: overlay shows gap/overhang ("too narrow: fits inside the square corner"). Keys: angle.sort.prompt, angle.smaller, angle.right, angle.larger, angle.feedback.{narrow,wide,exact}, angle.alt. A11y: 44px bins, tap-to-place alt for drag, SR label with degrees, no-motion overlay snaps instantly.

## syllabus-g3-uses-compass-directions-quarter-half-turns (REDESIGN)
Objective: turn a character on a compass rose by quarter/half turns, cw and ccw (POS.1 + turns). Scene: reuse grid/turn scene with a rotatable arrow and N/E/S/W labels; child taps turn buttons (1/4 cw, 1/4 ccw, 1/2) then taps the direction faced. Ladder: L1 N start, one cw quarter; L2 any start, half or ccw, two-turn chains. Feedback: animate the turn, name the wrong compass point reached ("that is a quarter turn the other way"). Distractors: ccw/cw swap, half-vs-quarter. Keys: compass.prompt, compass.dir.{n,e,s,w}, compass.turn.{quarterCw,quarterCcw,half}, compass.feedback.*. A11y: rotation animation replaced by instant state + text; SR announces facing; 44px buttons.

## syllabus-g3-reads-bar-chart-pictogram-scale (REDESIGN)
Objective: read bars and scaled pictograms (1 symbol = 2/5/10, half symbols) (DAT.1). Scene: reuse chart scene; actual bar/pictogram drawn from seed, child taps bar top or types value. Ladder: L1 unit-scale bars to 20; L2 scale 2/5/10, half symbol, scale labels skip. Feedback: highlight gridline and counting by scale ("3 symbols x 5"). Distractor: counting symbols, ignoring scale. Keys: chart.read.prompt, chart.scale.legend, chart.feedback.{ignoredScale,halfSymbol}, chart.alt (data table for SR). A11y: pattern fills not colour only; instant bar growth in reduced motion.

## syllabus-g3-answers-comparison-questions-from-table (REDESIGN)
Objective: read a visible table to find most/least/how many more (DAT.2/3). Scene: render seeded table with tappable rows; question types vary (most, fewest, difference, total). Ladder: L1 3 rows most/least; L2 4-5 rows difference and two-way table. Feedback: highlight both rows and show subtraction (20-9). Distractors: larger value read, sum instead of difference, the row value. Keys: table.q.{most,least,diff,total}, table.header.*, table.feedback.*; names from key lists in en+fr. A11y: real table semantics, 44px rows.

## syllabus-g3-continues-number-sequence-states-rule (TWEAK)
Objective: continue sequence and pick/state the rule (ALG.4). Keep FillInBlank; add seeded bank (+n, -n, 2 and 3 digits, crossing 100) and second step choosing rule chips ("add 7"). Ladder: L1 +2/+5/+10 up; L2 -n, 2-digit steps, rule step. Feedback: show jump arcs between terms, highlight uneven gap. Keys: seq.prompt, seq.rule.prompt, seq.rule.{add,sub} with {n}, seq.feedback.*. A11y: reduced motion shows arcs static; SR reads sequence.

## syllabus-g3-solves-two-step-word-problem (TWEAK)
Objective: two-step problems with all four operations (PSR.1), not only +/-. Keep NumericAnswer; add seeded templates (x then -, / then +, change) with short text and illustrated items; add step-1 intermediate prompt on first miss. Ladder: L1 add/sub; L2 x or / plus one more step, numbers to 100. Feedback: show intermediate value as bar-model/step card (sibling draws-bar-model covers drawing). Distractor: only first step, wrong order. Keys: wp2.template.{shop,tickets,...}, wp2.hint.step1, wp2.feedback.*. A11y: step cards 44px, SR reads text.

Acceptance (all): >=12 distinct seeds per level, en+fr keys, 44px, reduced-motion, SR label. Repos: subjects/mathematics (content+banks), app (scene only if new).
