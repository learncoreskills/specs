# syllabus-g1-orders-numbers-to-100 (G1) - REDESIGN

Decision: REDESIGN. Refs: G1.NUM.7 (order + number line / 100-square, main). NUM.6 is a sibling (compares-two-digit-numbers).
Source: subjects/mathematics/packages/syllabus-content-g1/src/content.ts:1474 (competency mathematics.G1.6 -> G1.NUM.7).

## Current state
- createMultipleChoicePlugin with a static bank: 6 grade-1 items (smallest, biggest, middle of 3, "between" x2, number-line "third mark") and ~7 grade-2 items.
- G1 range is only 6..30, never reaches 100. The 100-square is never used; the number line is only described in text ("arrow points to the third mark"), no picture.
- Distractors are fixed options lists, no misconception logic. No scene, no teaching feedback. Child reads a sentence and picks a button.
- Coverage: NUM.7 PARTIAL (ordering of 3 small numbers only; no placing on a line, no 100-square, no range to 100). Verdict THIN-to-PARTIAL; rated flat.

## Objective
Child orders numbers up to 100 and places them on a number line / 100-square by doing it (drag/tap), not by reading.

## Target experience
- Reuse NumberLineScene (window of marks with "?" and frog) and a counters/tens scene; no new scene type unless a 100-square grid is needed (then EXTEND NumberLineScene siblings with a grid variant).
- Mode A "Order the cards": 3 (later 4-5) numeral cards, child taps cards into slots smallest to largest; frog line shows order. Tiles >=44px.
- Mode B "Where does it go?": number line with a "?" mark; child picks/taps the numeral card that fits; window of ticks of 1 or 10.
- Mode C "Missing on the 100-square": grid row with a gap, child taps the missing number.
- Ladder: 1) 3 numbers within 1-20 2) 21-50 3) to 100, tens apart 4) close numbers (47/74 reversals, same tens) 5) 4-5 cards, "between", neighbours on 100-square.
- Seeded generator, not a bank; no repeats in a 10-item session; correct position not always the same slot.
- Remove spoken-word prompts: short text ("Smallest first") plus TTS en+fr.

## Misconception feedback
- Reversed digits (e.g. 37 vs 73): show tens bars next to each numeral, "3 tens < 7 tens".
- Comparing ones digit first (28 vs 31): highlight tens digits first on the card.
- Ordering by digit sum or by first-seen: frog hops along the line to show the real position.
- "Between" off by one (picking 11 vs 13 for 12..14 gap): mark both neighbours on the line.

## String keys (en + fr each; French ~30% longer)
g1.ord100.prompt.order, .prompt.place, .prompt.missing, .slot.smallest, .slot.biggest, .slot.middle, .feedback.correct, .feedback.reversed, .feedback.tensFirst, .feedback.between, .hint.tensFirst, .aria.scene ("number line from {min} to {max}"), .aria.card ("card {n}"), .aria.slot ("position {i} of {total}"), .tts.prompt.

## Reduced-motion / a11y
- Frog hop and card slide replaced by static highlight when prefers-reduced-motion.
- Scene aria-label summarises the line range and known marks (the SVG is aria-hidden today, so add a label on the wrapper); cards are labelled buttons; keyboard order via tap-to-place.

## Acceptance
- >=40 distinct seeded items in grade 1 spanning 1-100 across the ladder; grade 2 keeps 100-range and wider spacing.
- No item requires reading more than ~6 words; en+fr keys complete.
- Existing plugin id, competency id and mastery signal stay stable; tests updated.

## Repos touched
subjects/mathematics (syllabus-content-g1, template-multiple-choice or ordering template), app (scene wiring/i18n, optional 100-square variant), specs (this brief).
