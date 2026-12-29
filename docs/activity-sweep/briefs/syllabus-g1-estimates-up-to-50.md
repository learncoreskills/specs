# syllabus-g1-estimates-up-to-50 (G1, G1.NUM.9)

Decision: REDESIGN. Coverage PARTIAL, kid-friendliness flat.

## Current state
- Plugin in syllabus-content-g1/src/content.ts:1649 via createMultipleChoicePlugin; inline fixed bank (~10 items, mixed grade 1 and 2), 3 text options.
- Child reads a word problem ("2 full rows of 10 counters") and taps a number. No picture, no pile.
- Most items are not estimation: "3 groups of ten = ?", "4 tens and 3 = 43" are place-value facts; the answer is given in the text.
- Real range seen: 10-50 but only as stated numbers. "Check by grouping in tens" (the second half of G1.NUM.9) is only told, never done.
- Distractors: digit swap (34/43), tens vs count (3/13), but "50 vs 5 vs 100" is trivially implausible. Fixed arrays, no seeding.
- French is keyed in-bank, but "About 40" style options are baked per item.
- Sibling check: no other G1 activity covers G1.NUM.9. preschool-estimate is up to 10 only.

## Objective
See a scattered pile of 11-50 items, commit to a guess against a ten-group benchmark, then group the items into tens by tapping and see how close the guess was.

## Target experience
- Scene: reuse PickGroupScene for the guess (cards "about 10/20/30/40/50" as ten-block stacks, no text); then CountersScene (drag/tap items into ring-of-ten groups, ten-frame row beside) to check; reveal guess vs real total on NumberLineScene (0-50).
- Ladder: L1 pile next to one reference group of 10, "more or fewer than 10 / 20"; L2 pick nearest ten among 10/20/30/40/50 with a 10-item benchmark beside the pile; L3 guess, group by tens (tens + leftover), compare; "close" if within 5.
- Seeded: counts 11-50 per seed, vary emoji and scatter layout (not rows), no repeat in a session; at least 30 distinct items per level.
- Reading: voice-over prompt, on-screen text <= 5 words.

## Misconception feedback
- Guess by rows-of-five count confusion (about 5 vs 50): overlay the 10-benchmark on the pile, "Does this fit 5 times?"
- Place-value swap (34 vs 43) on the check step: show the tens ring count then leftover loose ones.
- Far guess: positive framing, "Now you know what 30 looks like."
- Always same anchor: after reveal, prompt a different benchmark.

## String keys (en + fr, no baked text)
estimate50.prompt.guess, estimate50.prompt.groupTens, estimate50.prompt.moreFewer, estimate50.anchor.about (param n), estimate50.anchor.benchmark, estimate50.feedback.close, estimate50.feedback.notClose, estimate50.feedback.tensAndOnes (params t,o), estimate50.feedback.fitsTimes (param k), estimate50.feedback.tryAnotherAnchor, estimate50.a11y.pile (count hidden before guess), estimate50.a11y.guessCard, estimate50.a11y.tenGroup. French ~30% longer: test card wrapping.

## Reduced motion / a11y
- Grouping animation and gap reveal become instant state changes with static ring outlines and numerals.
- Targets >= 44px (cards and items >= 64px); tap-to-group alternative to drag; pile label does not reveal count.
- Close/not close shown by icon + word, not colour alone.

## Acceptance
- Every L3 item: child guesses, groups in tens by tapping, sees comparison.
- Range 11-50 across levels; no baked English; en/fr key parity test passes.
- Hints fire on the misconceptions above.

## Repos touched
- subjects/mathematics (syllabus-content-g1 bank/strings), app (scene config in activity-engine; new tens-ring overlay only if CountersScene lacks it), specs (spec note).
