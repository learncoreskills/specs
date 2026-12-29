# Brief: syllabus-g2-counts-in-halves-and-quarters

**Decision: REDESIGN** (grade 2, refs G2.FR.5; touches G2.FR.2 notation, G2.FR.4 equivalence)

## Current state
- `createMultipleChoicePlugin` in syllabus-content-g2/src/content.ts:1642. Bank is 6 fixed items (3 G1, 3 G2), text prompt "Count in halves: 0, 1/2, 1 ...?" plus 3 text buttons.
- Range only 0 to 3. Never goes past 3, never counts backward, never starts mid-sequence. No picture, no teaching feedback. Fractions are typed as "1 1/2" text (hard to read for age 7).
- Only 6 items, so a child sees repeats within a session. Distractors are partly random ("1 2/3", "2 1/4") rather than misconception-based.
- No sibling covers G2.FR.5. G2.FR.1-4 are covered by other activities.

## Objective
Child counts in halves and quarters by hopping along a number line, sees that 2 quarters = 1 half and 4 quarters = 1 whole, and can continue, fill gaps and go back, from 0 to 5.

## Target experience
- Scene: reuse `NumberLineScene` (also `CountPathScene` for the hop animation). Tick marks at the step size, fractions drawn stacked (numerator over denominator), not "1/2" text.
- Interaction: child taps the next tick (or drags a frog/token to it) to hop. Fill-the-gap variant: 1 to 2 blanks on a ladder of labelled ticks; tap or drop a tile.
- Ladder (seeded generator, not a fixed bank):
  1. Halves 0 to 2, line shows all ticks, hop the next one.
  2. Quarters 0 to 1 with pie quarters shown beside the ticks.
  3. Halves to 5, labels hidden except the first two.
  4. Quarters to 2, mixed whole numbers (1 1/4 style, stacked).
  5. Start mid-sequence, one blank in the middle, and counting back by halves/quarters.
- Variants: >=40 distinct seeded items (step, start, direction, blank position). Hide the "1/2 = 2/4" bridge in a bonus: tap a half tick and it lights the two quarter ticks.
- Targets >=44px; tick hit areas wider than the drawn tick.

## Misconception feedback
- Chose "1 3/4" after halves (added 1/4): hop back and show the half-step gap, "Halves jump by 2 quarters."
- Chose next whole number after 3/4 (skipped a quarter): show the empty tick between.
- Chose 1/3-style or 1 2/3 (wrong denominator): show the pie divided in 4, "Quarters: 4 equal parts."
- Counting down confused with up: arrow direction shown on the line on retry.
- Feedback is visual first (animated hop and highlighted gap), one short line of text.

## String keys (en + fr, no baked text)
`math.g2.countFrac.promptHalves`, `.promptQuarters`, `.promptBack`, `.promptGap`, `.hintHalfStep`, `.hintQuarterStep`, `.hintSkippedTick`, `.hintWrongParts`, `.hintDirection`, `.successHalves`, `.successQuarters`, `.bridgeHalfEqualsTwoQuarters`, `.a11yTick` (with fraction speech, e.g. "three quarters"), `.a11yToken`. French about 30% longer, so keep lines to <=8 words. Fractions are spoken via locale-aware helper (demi, quart, trois quarts).

## Reduced motion / a11y
- Reduced motion: token jumps to the tick with a highlight ring, no hop arc.
- Each tick is a labelled button ("three quarters, tick 3 of 8"); the sequence is read aloud as a list; focus order left to right; colour is not the only cue (shape plus label).
- TTS reads the prompt; fractions never rely on stacked glyphs alone.

## Acceptance
- Seeded generator covers 0 to 5, halves and quarters, forward and back; no repeat within 10 items.
- Every wrong answer maps to a named misconception above.
- en/fr keys complete and linted; fraction speech tested in both locales.
- Reduced-motion test and a11y label test present; coverage gate passes.
- Competency id and pluginId unchanged so progress is preserved.

## Repos touched
- subjects/mathematics (syllabus-content-g2: content.ts, strings en/fr)
- app (activity-engine NumberLineScene fractions-label option, tests)
- specs (this brief, sweep table)
