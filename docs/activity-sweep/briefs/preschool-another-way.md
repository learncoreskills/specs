# preschool-another-way (P, K.AS.3 / mathematics.P.43)

Decision: REDESIGN (text quiz -> counters manipulation). Coverage PARTIAL, ux flat.

## Current state
- Plugin in syllabus-content-p/src/content.ts:366, multiple-choice, bank buildAnotherWayBank in src/banks/decomposeFive.ts.
- Prompt is text "a + b = 5. Which is a DIFFERENT way to make 5?" with equation-string options. No picture, no manipulation.
- Range fixed at 5. Levels 1-3 are the same items repeated (only 2 distinct correct answers: 1+4 or 2+3).
- Distractors "1 + 5" and "2 + 2" are fine misconceptions, but the shown split is also an option, which is a trick not a skill.
- Sibling preschool-two-hands covers the same competency (fill-in text, 0-5). Neither one has the child split objects.

## Objective
Child splits 5 (L3: up to 10) objects into two groups in more than one way and sees both ways recorded (K.AS.3).

## Target experience
- Scene: reuse CountersScene (or TenFrameScene for L3). 5 counters sit in a tray with a movable divider or two mats (left hand / right hand).
- Child drags counters between the two mats. A live "a and b" label shows under each mat.
- Task: a first split is shown and already "saved" as a card. Child makes a different split, taps "Done". Card list grows (goal: 2 new ways).
- Ladder: L1 total 5, one other way, mirror counts as the same way (gentle hint). L2 total 5, find 2 other ways. L3 total 6-10, find 2 ways, optionally a given part.
- Variants: seeded start split, seeded object emoji (apples, stars...), seeded totals at L3.
- Keep the MC bank only as a fallback for the non-scene path.

## Misconception feedback
- Same split again: "That is the same as before, try moving one more." Mirror (2+3 vs 3+2): "Same pair, swapped. Find a new pair."
- Total is not 5 (counter lost or extra): "Count all: do you still have 5?"
- Zero split (0+5): accept as valid with a note at L1 hint only.
- On success: highlight both cards and show "4+1 and 3+2 both make 5".

## String keys (en + fr, no baked text; FR about 30% longer)
- anotherWay.prompt (Split {n} in a new way)
- anotherWay.leftMat, anotherWay.rightMat
- anotherWay.pairLabel ({a} and {b})
- anotherWay.done
- anotherWay.hint.same, anotherWay.hint.mirror, anotherWay.hint.total
- anotherWay.success ({a} and {b} make {n})
- anotherWay.sr.counter, anotherWay.sr.mat (aria labels with counts)

## Reduced motion / a11y
- Drag has tap-to-move alternative (tap counter moves it to the other mat); no animation needed for state change.
- Reduced motion: counters jump, no fly or bounce. Targets >= 44px. Mat counts announced via aria-live. Audio reads prompt for pre-readers.

## Acceptance
- No reading needed beyond the audio prompt. At least 12 distinct seeded items across levels. Validity checked on set equality (unordered). en+fr complete. Unit tests for the validator and the bank.
- Coordinate with preschool-two-hands so the two activities do not duplicate the same action.

## Repos touched
- subjects/mathematics (syllabus-content-p bank and tests, any template change)
- app (activity-engine scene config, i18n en/fr)
