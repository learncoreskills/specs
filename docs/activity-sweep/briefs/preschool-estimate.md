# preschool-estimate (P, K.PSR.3 / mathematics.P.71) - Guess and Check

Decision: REDESIGN. Coverage PARTIAL, kid-friendliness flat.

## Current state
- Plugin in syllabus-content-p/src/content.ts:739, bank `buildEstimateBank` in src/banks/measureMore.ts:364 (createMultipleChoicePlugin).
- 22 fixed items: L1 (6) few/many of 1-10 emoji; L2 (8) closest of "about 2/5/10"; L3 (8) "Dan guessed about N, was it close?" (|guess-n|<=2).
- Child reads a sentence and taps a button. The count-to-check step (the actual reference skill) is never done by the child; L3 is a yes/no on a pre-made guess.
- L2 answers are baked English `about 5` (symMc) - not keyed, no French. Few/many has "None" distractor that is never plausible.
- Only 3 anchors (2,5,10); no real range above 10, no seeded variation (fixed arrays).

## Objective
Child commits to a guess, then counts to check, then sees how close they were (estimate then count, "about 10").

## Target experience
- Scene: reuse PickGroupScene for the guess (tap the card/jar showing "about 5 / about 10" as dot clusters, no text), then CountPathScene to count the same set by tapping each item; reveal a gap marker (guess vs real).
- Ladder: L1 pick the bigger/smaller pile (few/many by sight, 1-10); L2 guess among anchors 5 / 10 / 20 with a 5-anchor reference group shown beside the pile; L3 guess, count by tapping, then slide a marker on a NumberLineScene to compare guess and count ("close" if within 2).
- Seeded: generate counts 1-20 per seed, vary emoji, scatter layout (not always rows of five); no reuse within a session.
- Reduce reading: voice-over plays prompt; on-screen text <= 5 words.

## Misconception feedback
- Chose "about 10" for 4 items: show the 5-anchor group beside the pile and highlight that it fits twice; "Compare to a group you know."
- Tapped a guess without looking (always same anchor): after count, show the gap and ask to try again with a different anchor.
- Counted but guess far away: positive framing ("Now you know what 8 looks like").

## String keys (en + fr, no baked text)
estimate.prompt.fewMany, estimate.prompt.aboutHowMany, estimate.prompt.myGuess, estimate.prompt.countToCheck, estimate.anchor.about (param n, "about {n}" / "environ {n}"), estimate.feedback.close, estimate.feedback.notClose, estimate.feedback.anchorHint, estimate.feedback.tryAnotherAnchor, estimate.a11y.pile (param n hidden until revealed), estimate.a11y.guessCard. French is about 30% longer; test wrapping on the cards.

## Reduced motion / a11y
- Count highlight and gap reveal switch to instant state change, with a static check mark and numerals.
- Targets >= 44px (cards >= 64px for this age); each pile has a screen-reader label that does not reveal the count before the guess.
- Do not rely on colour alone to mark close/not close; use icon + word.

## Acceptance
- Child taps a guess, taps to count, sees the comparison in every L3 item.
- No baked English; en/fr key parity test passes.
- Range 1-20, at least 30 distinct seeded items per level without repeats in a session.
- Misconception hints trigger on the anchor mistakes above.

## Repos touched
- subjects/mathematics (syllabus-content-p bank + strings), app (scene config in activity-engine only if a gap-marker overlay is needed; reuse existing scenes first), specs (spec note).
