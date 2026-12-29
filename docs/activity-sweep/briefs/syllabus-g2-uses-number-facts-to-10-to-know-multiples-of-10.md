# Brief: syllabus-g2-uses-number-facts-to-10-to-know-multiples-of-10

Decision: REDESIGN (reference G2.MM.4; framework mathematics.G2.24)

## Current state
- createNumericAnswerPlugin (template-numeric-answer), fixed bank of 7 items in syllabus-content-g2/src/content.ts:1344.
- Items are text equations ("4 + 6 = 10, so 40 + 60 = ?"); child types a number. Grades 1 (3 items) and 2 (4 items).
- Presentation is a plain equation string; no scene, no teaching feedback, no distractor logic, English-only presentation text.
- Not seeded/generated: only 7 distinct items per 10-question session (repeats). Range only tens summing to 100.
- Siblings: adds-subtracts-multiples-of-10 (G2.MM.2) is a different skill (46 + 30); does not cover derived facts.

## Objective
Child sees that a known fact within 10 scales by ten (3 + 7 -> 30 + 70), including sums to 100, differences and missing addends, and facts with sums under 10 (2 + 5 -> 20 + 50).

## Target experience
- Template/scene: reuse TenFrameScene paired with CountersScene. A ten-frame shows the base fact (3 red, 7 blue). Child taps "x10": each counter becomes a bundle of ten (tens rod), then answers by tapping/typing the tens total.
- Interaction: child builds the fact first (drag counters to fill frame), then converts to tens; answer by number pad (large keys) or choice of 3 tiles.
- Ladder: L1 sum to 10 -> tens to 100 with scene support (fact visible); L2 fact hidden, only tens shown (30 + 70); L3 subtraction (100 - 70) and missing addend (60 + ? = 100); L4 facts not summing to 10 (4 + 3 -> 40 + 30), result up to 100 and 5 + 8 -> 50 + 80 (sum over 100 for G2 stretch).
- Variants: seeded generator over fact pairs a+b (a,b 1..9), 3 operation forms, at least 30 distinct items; no repeats within a session.

## Misconception feedback
- Answer 10 or 13 (not scaling): show the fact bundle, "That is the ones fact; each counter is now a ten."
- Answer 1000 or 700 (adds zeros to the sum): show tens rods count to 100.
- Answer with the wrong operation (subtraction answered as sum): highlight removed bundle.
Feedback is a visual replay of the bundling, one short sentence.

## String keys (en + fr; French ~30% longer)
activity.factsTo10Tens.prompt.sum, .prompt.diff, .prompt.missing, .hint.scale, .hint.onesFact, .hint.zeroAdded, .cta.times10, .a11y.scene, .a11y.tensRod, .feedback.correct, .feedback.tryAgain
No baked text in prompts; equation numbers formatted from params.

## Reduced motion / a11y
- Bundling animation replaced by instant swap with a cross-fade-free state change; same final view.
- Targets >= 44px; counters draggable with tap-to-place alternative; scene aria-label describes "3 tens and 7 tens"; announce result.
- Short text only (G2).

## Acceptance
- Seeded generator produces >= 30 distinct items; ladder works across levels; toPresentation returns scene kind with fr/en keys.
- Misconception answers map to specific feedback keys; en/fr key parity test passes.
- Reduced-motion test; validate.ps1 ALL PASS.

## Repos touched
subjects/mathematics (syllabus-content-g2, template-numeric-answer or new scene template), app (activity-engine scenes reuse, i18n en/fr), specs (this brief, spec note).
