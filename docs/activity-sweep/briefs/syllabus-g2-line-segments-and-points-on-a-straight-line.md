# Brief: syllabus-g2-line-segments-and-points-on-a-straight-line (G2, G2.GEO.8)

Decision: REDESIGN (plus NEW:draw-segment-ruler for the "draws" half of the row).

## Current state
- createMultipleChoicePlugin, static bank of 5 text items (content.ts:2753): ruler tool, 2 endpoints, length 0-9 cm,
  length 3-11 cm, two "are these 3 points on one line?" word-coordinate prompts.
- No seeded generation, no visual; points given as prose ("1 across and 1 up"). Grade-1 items mixed in.
- Distractors: 14 (sum), 11 (end value) are real misconceptions but never explained. Yes/No only 2 options.
- Reference G2.GEO.8: draws and measures segments; checks points on a line. Measure = partial (text only),
  draw = uncovered, alignment = partial (2 items, diagonal only).

## Objective
Child measures a segment against a ruler (non-zero start too) and checks collinearity by laying a ruler/edge over
dots on a grid, instead of reading coordinates.

## Target experience
- Reuse NumberLineScene as a ruler (draggable segment endpoints, tick labels) for "measure": a segment is drawn at
  seeded start s (0..8) and length L (2..12 cm); child taps/drags a marker to the end tick, answer = end - start.
- Collinearity: new small GridDotsScene (or extend CountersScene grid) with 3 dots; child drags a straight "edge"
  bar to rest on the dots; if all 3 touch, tap "Yes, a line", otherwise tap a dot that sticks out.
- Ladder: L1 start at 0, whole cm <=10; L2 start non-zero, <=15; L3 collinear horizontal/vertical dots; L4 diagonal
  and slope-2 lines, near-miss off by 1.
- Seeded variants: >=40 distinct items from start/length/point sets; no fixed bank.

## Misconception feedback
- Reads end value (11) not difference: animate the ruler counting hops from start to end, "count the jumps".
- Adds the numbers (14): same hops animation.
- Off-by-one tick counting: highlight tick vs gap.
- Near-miss non-collinear: show the edge missing the dot with a gap, name the dot.

## String keys (en + fr; French ~30% longer)
activity.g2.segments.prompt.measure, .prompt.collinear, .prompt.tapOff, .hint.countHops, .hint.startNotZero,
.hint.edgeMissesDot, .feedback.correct, .feedback.tryAgain, .label.segment, .label.endpoint, .label.ruler,
.label.dot, .label.edge, .btn.yesLine, .btn.noLine, .unit.cm. No baked text in scene art; numbers via ICU params.

## Reduced motion / a11y
- Hop animation replaced by static numbered arcs under prefers-reduced-motion.
- Targets >=44px, keyboard arrows move endpoint/edge, aria-live announces "from 3 to 11, 8 cm"; labels per key above.

## Acceptance
- No text-only coordinate prompts remain; every item has a visual scene and misconception hint.
- Seeded determinism test; range tests for L1-L4; en/fr key parity test; reduced-motion test.
- Competency id math.geometry.line-segments-and-points-on-a-straight-line unchanged; scoreInputs unchanged.

## Repos touched
mathematics (syllabus-content-g2 content.ts/index.ts, locales), app (activity-engine scenes, locales), specs (status).

## NEW: draw-segment-ruler (G2.GEO.8)
Child places the start of a ruler at a dot and drags to draw a segment of a given length (e.g. 7 cm), snapping to
cm ticks; errors: starting at the ruler's edge vs 0 mark, reading the wrong scale. Different action (construct, not read).
