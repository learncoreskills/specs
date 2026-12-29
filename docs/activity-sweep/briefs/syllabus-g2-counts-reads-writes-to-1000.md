# syllabus-g2-counts-reads-writes-to-1000 (G2) - REDESIGN

Decision: REDESIGN. Refs: G2.NUM.3 (read/write to 1000, main), G2.NUM.1 (count within 1000, adjacent).
Source: subjects/mathematics/packages/syllabus-content-g2/src/content.ts:87 (competency mathematics.G2.0).

## Current state
- createNumericAnswerPlugin, bank of ONE item per grade: grade 1 = "four hundred and twenty-six" -> 426; grade 2 = "nine hundred and eight" -> 908.
- Every session repeats the same question. No ladder, no distractors, no scene, no teaching feedback.
- Child reads a long number-word sentence and types digits; reading-heavy. French "quatre cent vingt-six" / "neuf cent huit" only two examples.
- Coverage: NUM.3 PARTIAL/THIN (words->digits only, 2 numbers, no expanded form 352 = 300+50+2, no digits->words). NUM.1 uncovered here (skip-count by 5/10/100 is sibling skip-counting territory; do not duplicate). Siblings on partitioning 3-digit numbers cover place value, so expanded form can be a light rung only.

## Objective
Child connects a quantity / spoken number / expanded form to its numeral 100-999 and writes digits in the right order, including zero as placeholder (908).

## Target experience
- Reuse scenes: base-ten blocks (flats/rods/units) via existing CountersScene / place-value scene; NumberLineScene for NUM.1-style "what number is here".
- Mode A "Build the number": scene shows H hundreds, T tens, O ones; child fills three digit slots (hundreds, tens, ones), tiles >=44px.
- Mode B "Hear and write": TTS says the number (en+fr); short printed word allowed at G2 but audio first; same slots.
- Mode C "Which numeral?": 3 numeral cards for a shown or spoken quantity.
- Mode D "Expanded form": drag 300 / 50 / 2 cards to make 352 (light, last rung).
- Ladder: 1) full hundreds (200, 700) 2) hundreds+ones no tens (408, 905, zero placeholder) 3) hundreds+tens (360) 4) all digits nonzero 5) reversal pairs (427/742) and teen traps (413 vs 430) 6) 990-1000 boundary.
- Seeded generator over 100-1000, not a 2-item bank; no repeats in a 10-item session.

## Misconception feedback
- Concatenation (nine hundred and eight -> 9008 or 98): slots show 9 hundreds, 0 tens, 8 ones; empty tens slot flashes "0 tens".
- Reversed digits: slots re-highlight with block groups beside each digit.
- Teen/ty (413 vs 430): show tens rods count next to the digit.

## String keys (en + fr, each; French ~30% longer)
g2.rw1000.prompt.build, .prompt.hear, .prompt.pick, .prompt.expand, .slot.hundreds, .slot.tens, .slot.ones, .feedback.correct, .feedback.concat, .feedback.reversed, .feedback.teen, .feedback.zero, .hint.hto, .aria.scene (e.g. "{h} hundreds, {t} tens and {o} ones"), .aria.slot, .tts.number, .card.expanded.

## Reduced-motion / a11y
- Block morph / zero flash replaced by static highlight under prefers-reduced-motion.
- Scene aria-label states hundreds/tens/ones; slots and cards are labelled buttons; replay audio button >=44px.

## Acceptance
- >=60 distinct seeded N in the pool across rungs; no identical consecutive items.
- Child can complete the primary modes without reading long word sentences; en+fr keys complete; distractors are concat/reversal/teen/zero.
- Plugin id, competency id and mastery signal stay stable; existing tests updated.

## Repos touched
subjects/mathematics (syllabus-content-g2, template wiring), app (scene wiring/i18n), specs (this brief).
