# Brief: syllabus-g2-records-measurements-on-line-plot (G2, ref G2.DAT.4)

Decision: REDESIGN

## Current state
- createNumericAnswerPlugin, 5 hard-coded text items (3 tagged grade 1, 2 grade 2) in
  syllabus-content-g2/src/content.ts:3106. Every prompt is a sentence describing a plot ("3 dots above 5 cm");
  no plot is ever shown. Child types a number; skill exercised is arithmetic on a sentence.
- Reference row G2.DAT.4 "Records measurements as a line plot in whole units": the RECORD/plot action is
  uncovered; only total / compare reading is touched. Sibling (answers-total-and-comparison-from-graph, G2.59) already owns reading totals.
- Only 5 items, no seeded variation, no distractor logic, no feedback. Rating: flat.

## Objective
Child measures/reads a list of object lengths (whole cm) and builds the line plot by placing dots on a number line,
then answers one question about it.

## Target experience
- Reuse NumberLineScene (cm ruler, ticks 0-12) plus CountersScene style dots stacked above ticks; add a "LinePlotScene"
  only if stacking cannot be done by config.
- Round: 4-8 pencils/ribbons shown with their length labels (or on a ruler). Child taps a tick to drop a dot
  for each object; each object is greyed/checked when plotted. Tap a dot to remove it. Then "Done".
- Final step (optional, ladder 3): one tap question "How many are 5 cm?" with 3 big number buttons.
- Ladder: L1 4 objects, 3 distinct lengths, ticks 0-8; L2 6 objects, repeated lengths, ticks 0-10;
  L3 8 objects, one length absent (gap), ticks 0-12, plus question; L4 child reads a given plot with an error and fixes it.
- Seeded generator: lengths drawn from a seeded multiset, >=30 distinct items per level; en/fr identical numerics.
- Always label axis with unit "cm"; every tick has numeral (>=44px tap zone, ticks spaced for 360px width).

## Misconception feedback
- Dot placed one tick off (measured from 1 not 0): show ruler overlay, "Start at 0".
- Dot placed for each distinct length only (one dot per length): "Each object gets its own dot; stack them."
- Dots spread side by side rather than stacked: snap to column above the tick.
- Counts total as number of ticks: highlight dots per column while counting aloud.

## Strings (en + fr, keys only; fr ~30% longer)
linePlot.prompt.plot, linePlot.prompt.question, linePlot.unit.cm, linePlot.hint.startAtZero,
linePlot.hint.stackDots, linePlot.hint.oneDotEach, linePlot.feedback.correct, linePlot.feedback.tryAgain,
linePlot.button.done, linePlot.button.remove, linePlot.sr.tick ("{n} centimetres, {count} dots"), linePlot.sr.object

## Reduced motion / a11y
- Dot drop animation replaced by instant appearance when prefers-reduced-motion.
- Each tick is a button with aria-label from linePlot.sr.tick; announcements via live region on place/remove.
- Colour not sole cue (dots numbered by object on hover/focus, check marks on objects).
- Short text: one sentence max, icons for objects.

## Acceptance
- Child can complete a round without reading more than 8 words.
- Generator yields >=30 distinct seeded items per level, ranges 0-12 cm.
- Wrong placement triggers named misconception hint; en/fr both present, no baked text.
- Unit tests for generator + scoring; reduced-motion test; a11y labels test.

## Repos touched
app (activity-engine scene/template), subjects/mathematics (syllabus-content-g2 content.ts + i18n), specs (spec note).
