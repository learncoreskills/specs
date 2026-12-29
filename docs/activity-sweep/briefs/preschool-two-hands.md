# Brief: preschool-two-hands (grade P, K.AS.3 via mathematics.P.43)

Decision: REDESIGN. No NEW rows.

## Current state
- Bank: `syllabus-content-p/src/banks/decomposeFive.ts` `buildTwoHandsBank`. Template: fill-in-the-blank.
- Range: splits of 5 only, 0-5 included (6 splits). L1 "a and ___ make 5"; L2 blank on either side; L3 emoji groups plus typed "a and b" string.
- About 24 entries, but only 6 distinct facts, so seeded variety is thin.
- Child reads "2 and ___ make 5" and types. This is text plus a keyboard, with no manipulation. Typed "3 and 2" in L3 is fragile.
- Sibling `preschool-another-way` is a text MC on the same competency. Nothing else covers it.
- Reference K.AS.3 asks for splitting numbers up to 10 in more than one way, and recording it. Only 5 is covered, so coverage is PARTIAL.

## Objective
The child splits 5 (later 6-10) into two hands/groups by moving counters. They see the two parts, and the app says them aloud.

## Target experience
- Reuse `CountersScene` (or `TenFrameScene` for 6-10). Five counters sit on a table with two "hands" (trays).
- L1: some counters are already in the left hand. The child drags or taps the rest into the right hand (a "touch once" action) and the total stays at 5.
- L2: a part is hidden under a cloth. The child shows how many are hidden by moving counters.
- L3: free split. The child makes any valid split, then the "Another way?" prompt asks for a different one. Accept any split that differs from the one before it.
- L4 (EXTEND, same skill): totals 6-10 with a ten-frame.
- Ladder: L1 total 5, one hand given. L2 hidden part. L3 free and another way. L4 total up to 10.
- Seeds vary the total, which hand is given, the object emoji and the starting split.

## Misconception feedback
- Counters left in neither hand: "Put every counter in a hand." Highlight the loose ones.
- Total changed (4 or 6 shown): replay the count-all and say "That makes 4. We need 5."
- Answering with the mirror split (2+3 then 3+2) as "another way": say "Same hands, swapped! Find a new pair."
- Zero splits (0 and 5): accept them, with a gentle "all in one hand".

## Strings (en + fr, keys only; French about 30% longer)
twoHands.prompt.fillRight, .hiddenPart, .freeSplit, .anotherWay, .leftHand, .rightHand, .total,
.fb.loose, .fb.wrongTotal, .fb.mirror, .fb.zeroSplit, .fb.correct, .a11y.scene, .a11y.counterMoved.
Spoken: "{a} and {b} make {total}". No numbers baked into images.

## Reduced motion and a11y
- With reduced motion, counters snap with no flight animation.
- Tap-to-select then tap-a-hand is an alternative to drag.
- Targets are at least 44px.
- Each hand has an aria-label with its count. Announce "3 in left hand, 2 in right hand".
- TTS for the prompts.

## Acceptance
- The child completes every level without typing.
- At least 12 distinct seeded items across the ladder.
- en and fr keys are complete.
- Mirror and loose-counter feedback is tested.
- Existing `two-hands.test.ts` is updated.
- Validate script reports ALL PASS.

## Repos touched
- `subjects/mathematics` (syllabus-content-p bank and plugin, tests)
- `app` (a split-in-two-hands mode in `CountersScene`, if one is missing)
- `specs` (the sweep table)
